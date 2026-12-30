# Package the Windows builds without copying server accounts or logs.
# Run tools/build_windows.ps1 first. The destination must be a new file.
param([string]$Name = "Wildlands-Windows.zip")
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root 'dist'
if ($Name -notmatch '^[A-Za-z0-9][A-Za-z0-9_.-]*\.zip$') { throw 'Supply a simple ZIP file name.' }
New-Item -ItemType Directory -Force -Path $dist | Out-Null
$output = Join-Path $dist $Name
if (Test-Path -LiteralPath $output) { throw "Choose a new -Name. File exists at $output" }

$client = Get-FileHash -LiteralPath (Join-Path $root 'Wildlands.exe')
if ($client.Hash -ne (Get-FileHash -LiteralPath (Join-Path $root 'client/client.exe')).Hash) {
    throw 'The root and client builds do not match. Run tools/build_windows.ps1.'
}
$files = @('Wildlands.exe', 'README.md', 'server/server.exe', 'server/data/motd.txt', 'server/data/changelog.txt')
$files += @(Get-ChildItem -LiteralPath (Join-Path $root 'client/sounds') -File -Recurse |
    Where-Object Extension -In '.ogg','.wav','.mp3','.md','.txt' |
    ForEach-Object { $_.FullName.Substring($root.Length + 1).Replace('\', '/') })
$files += @(Get-ChildItem -LiteralPath (Join-Path $root 'server/maps') -Filter '*.map' -File |
    ForEach-Object { 'server/maps/' + $_.Name })
$files += @(Get-ChildItem -LiteralPath (Join-Path $root 'docs') -Filter '*.md' -File |
    ForEach-Object { 'docs/' + $_.Name })
$files += @(0..32 | ForEach-Object { 'client/banks/sounds-{0:d2}.dat' -f $_ })
foreach ($file in $files) {
    if (!(Test-Path -LiteralPath (Join-Path $root $file) -PathType Leaf)) { throw "Missing $file" }
}

$package = [IO.Compression.ZipFile]::Open($output, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($file in $files) {
        $mode = if ($file -match '\.(dat|ogg|mp3)$') {
            [IO.Compression.CompressionLevel]::NoCompression
        } else {
            [IO.Compression.CompressionLevel]::Optimal
        }
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $package, (Join-Path $root $file), "Wildlands/$file", $mode) | Out-Null
    }
} finally {
    $package.Dispose()
}

# Compare each entry directly with the source without extracting another copy.
$archive = [IO.Compression.ZipFile]::OpenRead($output)
try {
    if ($archive.Entries.Count -ne $files.Count) { throw 'Unexpected file count in the package.' }
    foreach ($file in $files) {
        $entry = $archive.GetEntry("Wildlands/$file")
        if (!$entry) { throw "Missing $file in the package." }
        $stream = $entry.Open()
        try {
            $packed = (Get-FileHash -InputStream $stream).Hash
        } finally {
            $stream.Dispose()
        }
        $source = (Get-FileHash -LiteralPath (Join-Path $root $file)).Hash
        if ($source -ne $packed) { throw "Archive mismatch for $file" }
    }
} finally {
    $archive.Dispose()
}
Write-Output "Packaged $($files.Count) files in $output."
