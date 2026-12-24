# Download & SHA-256-verify prebuilt Windows x64 BJs native DLLs
# (boxc_native + bquickjs_shim) into .blood/native/ and configure PATH + LIB
# (preserving MSVC + Windows SDK LIB paths) for standalone `blood test` /
# `bloody-release` with zero Rust or C compilation.
# Usage (dot-source to update current shell):
#   . .\scripts\use-bjs-native.ps1 [-Tag v0.1.3] [-Repo six-tech/BJs]
param(
    [string]$Tag = $(if ($env:BJS_NATIVE_TAG) { $env:BJS_NATIVE_TAG } else { "v0.1.3" }),
    [string]$Repo = $(if ($env:BJS_REPO) { $env:BJS_REPO } else { "six-tech/BJs" })
)

$ErrorActionPreference = "Stop"
$Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$Out = Join-Path $Root ".blood\native"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

$stampFile = Join-Path $Out ".bjs-tag"
$needFetch = (-not (Test-Path (Join-Path $Out "boxc_native.dll"))) `
    -or (-not (Test-Path (Join-Path $Out "boxc_native.dll.lib"))) `
    -or (-not (Test-Path (Join-Path $Out "bquickjs_shim.dll"))) `
    -or (-not (Test-Path (Join-Path $Out "bquickjs_shim.dll.lib"))) `
    -or (-not (Test-Path $stampFile)) `
    -or ((Get-Content $stampFile -Raw).Trim() -ne $Tag)

if ($needFetch) {
    $archive = "bjs-native-$Tag-windows-x86_64.zip"
    $base = "https://github.com/$Repo/releases/download/$Tag"
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ("bjs-native-" + [Guid]::NewGuid().ToString("N"))
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    try {
        $zipPath = Join-Path $tmp $archive
        $sumsPath = Join-Path $tmp "SHA256SUMS.txt"
        Invoke-WebRequest -Uri "$base/$archive" -OutFile $zipPath -UseBasicParsing
        Invoke-WebRequest -Uri "$base/SHA256SUMS.txt" -OutFile $sumsPath -UseBasicParsing
        $expected = (Get-Content $sumsPath | Where-Object { $_ -match ("  " + [Regex]::Escape($archive) + "$") } | Select-Object -First 1)
        if (-not $expected) { throw "Missing checksum entry for $archive in SHA256SUMS.txt" }
        $expectedHash = ($expected -split '\s+')[0].ToLowerInvariant()
        $actualHash = (Get-FileHash -Algorithm SHA256 -Path $zipPath).Hash.ToLowerInvariant()
        if ($actualHash -ne $expectedHash) {
            throw "SHA-256 mismatch for $archive (expected $expectedHash, got $actualHash)"
        }
        $extract = Join-Path $tmp "extract"
        Expand-Archive -Path $zipPath -DestinationPath $extract -Force
        Copy-Item (Join-Path $extract "boxc\*") $Out -Force
        Copy-Item (Join-Path $extract "bquickjs\*") $Out -Force
        Set-Content -Path $stampFile -Value $Tag -NoNewline
        Write-Output "Installed verified BJs native libraries ($Tag, windows-x86_64) into $Out."
    } finally {
        Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
    }
}

# Preserve existing LIB or auto-discover Visual Studio Build Tools + Windows SDK LIB dirs
$libDirs = @($Out)
if ($env:LIB) {
    $libDirs += ($env:LIB -split ';' | Where-Object { $_ -and $_ -ne $Out })
} else {
    $vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    if (Test-Path $vswhere) {
        $vsPath = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath 2>$null
        if ($vsPath) {
            $msvcRoot = Join-Path $vsPath "VC\Tools\MSVC"
            $msvcVer = Get-ChildItem $msvcRoot -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
            if ($msvcVer) {
                $msvcLib = Join-Path $msvcVer.FullName "lib\x64"
                if (Test-Path $msvcLib) { $libDirs += $msvcLib }
            }
        }
    }
    $kitsRoot = "${env:ProgramFiles(x86)}\Windows Kits\10\Lib"
    if (Test-Path $kitsRoot) {
        $kitVer = Get-ChildItem $kitsRoot -Directory -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
        if ($kitVer) {
            foreach ($sub in @("ucrt\x64", "um\x64")) {
                $p = Join-Path $kitVer.FullName $sub
                if (Test-Path $p) { $libDirs += $p }
            }
        }
    }
}

$env:LIB = ($libDirs | Select-Object -Unique) -join ';'
if (($env:PATH -split ';') -notcontains $Out) {
    $env:PATH = "$Out;$env:PATH"
}
