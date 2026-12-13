$ErrorActionPreference = 'Stop'

function Invoke-Checked {
    param([string] $Program, [string[]] $Arguments)
    & $Program @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "$Program $($Arguments -join ' ') a echoue (code $LASTEXITCODE)."
    }
}

Push-Location -LiteralPath $PSScriptRoot
try {
    $null = Get-Command git.exe -ErrorAction Stop
    $elanHomePath = if ($env:ELAN_HOME) { $env:ELAN_HOME } else { Join-Path $env:USERPROFILE '.elan' }
    $elan = Join-Path $elanHomePath 'bin\elan.exe'
    if (-not (Test-Path -LiteralPath $elan -PathType Leaf)) {
        $existing = Get-Command elan.exe -ErrorAction SilentlyContinue
        if ($existing) {
            $elan = $existing.Source
        } else {
            $stage = Join-Path ([System.IO.Path]::GetTempPath()) ("pisot-elan-" + [guid]::NewGuid())
            $null = New-Item -ItemType Directory -Path $stage
            $archive = Join-Path $stage 'elan.zip'
            $url = 'https://github.com/leanprover/elan/releases/latest/download/elan-x86_64-pc-windows-msvc.zip'
            Write-Host 'Telechargement de Elan pour Windows x64...'
            Invoke-Checked curl.exe @('--fail', '--location', '--retry', '2', '--output', $archive, $url)
            Expand-Archive -LiteralPath $archive -DestinationPath $stage
            Invoke-Checked (Join-Path $stage 'elan-init.exe') @('-y', '--default-toolchain', 'none')
            Remove-Item -LiteralPath $archive, (Join-Path $stage 'elan-init.exe')
            if (-not (Get-ChildItem -LiteralPath $stage -Force)) { Remove-Item -LiteralPath $stage }
        }
    }

    $toolchain = (Get-Content -Raw -LiteralPath 'lean-toolchain').Trim()
    Invoke-Checked $elan @('toolchain', 'install', $toolchain)
    $env:PATH = "$(Split-Path -Parent $elan);$env:PATH"
    $lake = Join-Path (Split-Path -Parent $elan) 'lake.exe'
    Invoke-Checked (Join-Path (Split-Path -Parent $elan) 'lean.exe') @('--version')
    if (-not (Test-Path -LiteralPath 'lake-manifest.json')) {
        $previousCacheSetting = $env:MATHLIB_NO_CACHE_ON_UPDATE
        try {
            # The next command after the update fetches the cache for our imports.
            $env:MATHLIB_NO_CACHE_ON_UPDATE = '1'
            Invoke-Checked $lake @('update')
        } finally {
            $env:MATHLIB_NO_CACHE_ON_UPDATE = $previousCacheSetting
        }
    }
    Invoke-Checked $lake @('exe', 'cache', 'get', 'Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds')
    Invoke-Checked $lake @('build', 'Pisot')
    Write-Host 'OK : Lean, mathlib et le lemme Pisot.abs_sin_term_le sont verifies.'
} finally {
    Pop-Location
}
