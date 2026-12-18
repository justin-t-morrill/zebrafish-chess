param([string]$OutputDirectory = '')
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$output = if ($OutputDirectory) { [IO.Path]::GetFullPath($OutputDirectory) } else { Join-Path $root 'build' }
New-Item -ItemType Directory -Force -Path $output | Out-Null
$gcc = (Get-Command gcc.exe -ErrorAction Stop).Source
# x86-64-v3 includes AVX2, FMA, BMI1/BMI2, F16C, LZCNT and MOVBE.
# No host-dependent -march=native flags are used, including for Fathom.
$common = @('-std=c11', '-O3', '-march=x86-64-v3', '-mtune=generic', '-mno-avx512f', '-DNDEBUG', '-Ifathom')
Push-Location -LiteralPath $root
try {
    & $gcc @common -c fathom/tbprobe.c -o (Join-Path $output 'tbprobe.o')
    if ($LASTEXITCODE -ne 0) { throw 'Fathom compilation failed.' }
    $exe = Join-Path $output 'zebrafish-9.3-win64-avx2.exe'
    & $gcc @common -flto -Wall -Wextra -pedantic -static-libgcc '-Wl,--no-insert-timestamp' engine/chess.c (Join-Path $output 'tbprobe.o') -o $exe -lgdiplus -lgdi32 -luser32 -lcomctl32 -luxtheme -lm
    if ($LASTEXITCODE -ne 0) { throw 'Engine compilation failed.' }
    Copy-Item -LiteralPath (Join-Path $root 'nnue-9.1.bin') -Destination $output -Force
    Write-Output "Built $exe"
} finally { Pop-Location }
