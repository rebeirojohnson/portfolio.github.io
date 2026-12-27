[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$resumeDirectory = $PSScriptRoot
$buildDate = Get-Date
$datedOutputDirectory = Join-Path $resumeDirectory (Join-Path 'builds' $buildDate.ToString('yyyy-MM-dd'))
$datedFileSuffix = $buildDate.ToString('dd_MMMM')
$resumeSources = @(
    'Johnson_Rebeiro_Python_Software_Engineer_Resume.tex',
    'Johnson_Rebeiro_Backend_Software_Engineer_Resume.tex',
    'Johnson_Rebeiro_Backend_Cloud_Platform_Engineer_Esri_Resume.tex',
    'Johnson_Rebeiro_AI_Software_Engineer_Freshfields_Resume.tex',
    'Johnson_Rebeiro_Forward_Deployed_AI_Engineer_Etihad_Resume.tex',
    'Johnson_Rebeiro_Back_End_Developer_Resume.tex',
    'Johnson_Rebeiro_AI_Product_Engineer_Resume.tex',
    'Johnson_Rebeiro_Business_Process_Automation_AI_Architect_Resume.tex',
    'Johnson_Rebeiro_DevOps_Infrastructure_Engineer_Resume.tex',
    'Johnson_Rebeiro_DevOps_Engineer_Financial_Systems_Resume.tex',
    'Johnson_Rebeiro_Forward_Deployed_Engineer_Resume.tex',
    'Johnson_Rebeiro_Forward_Deployed_Engineer_Energy_Resume.tex',
    'Johnson_Rebeiro_Cloud_Infrastructure_Engineer_Resume.tex',
    'Johnson_Rebeiro_Python_Full_Stack_Developer_Resume.tex',
    'Johnson_Rebeiro_Full_Stack_Software_Engineer_Resume.tex',
    'Johnson_Rebeiro_AI_ERP_Software_Engineer_Resume.tex',
    'Johnson_Rebeiro_AI_Transformation_Engineer_Resume.tex',
    'Johnson_Rebeiro_AI_Business_Transformation_Automation_Specialist_Resume.tex',
    'Johnson_Rebeiro_CRM_Automation_Developer_Resume.tex',
    'Johnson_Rebeiro_Site_Reliability_Engineer_Data_Platforms_Resume.tex',
    'Johnson_Rebeiro_Senior_Software_Engineer_IT_Resume.tex'
)

if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) {
    throw 'latexmk was not found. Install MiKTeX or add latexmk to PATH.'
}

$aptosFontDirectory = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
if (-not (Test-Path -LiteralPath (Join-Path $aptosFontDirectory 'Aptos.ttf'))) {
    throw 'Aptos was not found in the current user font directory.'
}
$env:OSFONTDIR = $aptosFontDirectory

Push-Location -LiteralPath $resumeDirectory
try {
    foreach ($source in $resumeSources) {
        & latexmk -cd -xelatex -interaction=nonstopmode -halt-on-error $source
        if ($LASTEXITCODE -ne 0) {
            throw "Failed to compile $source. Supporting files were kept for troubleshooting."
        }
    }

    New-Item -ItemType Directory -Path $datedOutputDirectory -Force | Out-Null

    foreach ($source in $resumeSources) {
        $pdfName = [System.IO.Path]::ChangeExtension($source, '.pdf')
        $datedPdfName = '{0}_{1}.pdf' -f [System.IO.Path]::GetFileNameWithoutExtension($source), $datedFileSuffix
        Copy-Item -LiteralPath (Join-Path $resumeDirectory $pdfName) `
            -Destination (Join-Path $datedOutputDirectory $datedPdfName) `
            -Force
    }

    foreach ($source in $resumeSources) {
        & latexmk -cd -c $source
        if ($LASTEXITCODE -ne 0) {
            throw "Compiled successfully, but cleanup failed for $source."
        }
    }

    $supportPatterns = @(
        '*.aux',
        '*.bbl',
        '*.bcf',
        '*.blg',
        '*.fdb_latexmk',
        '*.fls',
        '*.log',
        '*.lof',
        '*.lot',
        '*.nav',
        '*.out',
        '*.run.xml',
        '*.snm',
        '*.synctex.gz',
        '*.toc',
        '*.vrb',
        '*.xdv'
    )

    foreach ($pattern in $supportPatterns) {
        Get-ChildItem -LiteralPath $resumeDirectory -Filter $pattern -File -Recurse |
            Remove-Item -Force
    }

    Get-ChildItem -LiteralPath $resumeDirectory -Filter 'resume_common.pdf' -File -Recurse |
        Remove-Item -Force

    Write-Output "Built $($resumeSources.Count) resumes, copied dated PDFs to '$datedOutputDirectory', and removed LaTeX supporting files."
}
finally {
    Pop-Location
}
