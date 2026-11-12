[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$reportRoot = Split-Path -Parent $PSScriptRoot
foreach ($programName in @('latexmk','xelatex','biber')) {
    if (-not (Get-Command $programName -ErrorAction SilentlyContinue)) {
        throw "Falta $programName. Instalar MiKTeX o TeX Live y habilitar los ejecutables en PATH."
    }
}
Push-Location -LiteralPath $reportRoot
try {
    & latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build main.tex
    if ($LASTEXITCODE -ne 0) { throw 'La compilación falló. El PDF compartido no se reemplazó.' }
    $builtPdf = Join-Path $reportRoot 'build\main.pdf'
    if (-not (Test-Path -LiteralPath $builtPdf -PathType Leaf)) { throw 'No se generó build/main.pdf.' }
    $pdfDirectory = Join-Path $reportRoot 'pdf'
    New-Item -ItemType Directory -Path $pdfDirectory -Force | Out-Null
    $sharedPdf = Join-Path $pdfDirectory 'Informe_PI_Hernandez-Rodriguez.pdf'
    Copy-Item -LiteralPath $builtPdf -Destination $sharedPdf -Force
    Write-Output "PDF actualizado: $sharedPdf"
} finally {
    Pop-Location
}
