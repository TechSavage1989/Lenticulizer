<#
.SYNOPSIS
    Puts a pinned CPython for Windows into the runner tool cache and onto PATH.
.DESCRIPTION
    actions/setup-python runs the python.org installer, which fails on the
    self-hosted Windows runners: their service accounts are not administrators
    ("Error happened during Python installation"), and BUILDVM01 has no Python
    at all. This script needs no installer and no admin rights: it downloads the
    official "python" package from nuget.org (published by the Python Software
    Foundation; full CPython with pip and its own VC++ runtime DLLs), checks the
    pinned SHA-256, unpacks it under RUNNER_TOOL_CACHE (reused by later runs)
    and adds it to GITHUB_PATH for the following steps. It works the same on
    GitHub-hosted Windows runners.

    Use in a workflow step with shell: powershell
      .\scripts\install-python.ps1 -Version 3.12.10 -Sha256 <hash of the .nupkg>
#>
param(
    [Parameter(Mandatory = $true)][string]$Version,
    [Parameter(Mandatory = $true)][string]$Sha256
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$root = $env:RUNNER_TOOL_CACHE
if (-not $root) { $root = Join-Path $env:LOCALAPPDATA 'ci-tools' }
$dir = Join-Path $root "python-nuget\$Version\x64"
$exe = Join-Path $dir 'python.exe'

if (-not (Test-Path -LiteralPath $exe)) {
    $work = Join-Path ([IO.Path]::GetTempPath()) ("python-$Version-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $work | Out-Null
    try {
        $zip = Join-Path $work 'python.zip'
        $url = "https://api.nuget.org/v3-flatcontainer/python/$Version/python.$Version.nupkg"
        for ($try = 1; ; $try++) {
            try { Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $zip; break }
            catch { if ($try -ge 4) { throw }; Write-Host "Download failed ($($_.Exception.Message)); retrying"; Start-Sleep -Seconds (5 * $try) }
        }
        $actual = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash
        if ($actual -ne $Sha256.ToUpperInvariant()) { throw "python.$Version.nupkg SHA-256 is $actual, expected $Sha256" }
        $unpacked = Join-Path $work 'pkg'
        Expand-Archive -LiteralPath $zip -DestinationPath $unpacked -Force
        New-Item -ItemType Directory -Path (Split-Path $dir) -Force | Out-Null
        # Another job on the same machine may have finished first; keep whichever copy landed.
        try { Move-Item -LiteralPath (Join-Path $unpacked 'tools') -Destination $dir } catch { if (-not (Test-Path -LiteralPath $exe)) { throw } }
    } finally {
        Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
    }
}

$reported = (& $exe -c "import platform; print(platform.python_version())" | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or $reported -ne $Version) { throw "Python in $dir reports '$reported', expected $Version" }
Write-Host "Python $reported at $dir"

if ($env:GITHUB_PATH) {
    # Scripts first in the file so python.exe's folder ends up first on PATH.
    Join-Path $dir 'Scripts' | Out-File -FilePath $env:GITHUB_PATH -Append -Encoding utf8
    $dir | Out-File -FilePath $env:GITHUB_PATH -Append -Encoding utf8
}
if ($env:GITHUB_ENV) { "pythonLocation=$dir" | Out-File -FilePath $env:GITHUB_ENV -Append -Encoding utf8 }
