# Compile the dedicated server and the standalone client with NVGT.
param([string]$Nvgt = 'C:\nvgt\nvgt.exe')

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Add-Type -AssemblyName System.IO.Compression.FileSystem

foreach ($name in @('server', 'client')) {
    $base = Join-Path $root "$name\$name"
    $start = [DateTime]::UtcNow
    & $Nvgt -c "$base.nvgt"
    if ($LASTEXITCODE -ne 0) { throw "Cannot compile $name." }

    # NVGT can emit a standalone EXE or a ZIP containing that EXE.
    if ((Test-Path -LiteralPath "$base.zip") -and (Get-Item -LiteralPath "$base.zip").LastWriteTimeUtc -ge $start) {
        $archive = [IO.Compression.ZipFile]::OpenRead("$base.zip")
        try {
            $entry = $archive.GetEntry("$name.exe")
            if (!$entry -or !$entry.Length) { throw "Missing $name.exe in the NVGT output." }
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, "$base.exe", $true)
        } finally {
            $archive.Dispose()
        }
        Remove-Item -LiteralPath "$base.zip"
    } elseif (!(Test-Path -LiteralPath "$base.exe") -or (Get-Item -LiteralPath "$base.exe").LastWriteTimeUtc -lt $start) {
        throw "NVGT did not produce a new $name executable."
    }
}

Copy-Item -LiteralPath (Join-Path $root 'client\client.exe') -Destination (Join-Path $root 'Wildlands.exe') -Force
Write-Output 'Built Wildlands.exe, client\client.exe and server\server.exe.'
