[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$resumeDirectory = $PSScriptRoot
$buildDate = Get-Date
$datedOutputDirectory = Join-Path $resumeDirectory (Join-Path 'builds' $buildDate.ToString('yyyy-MM-dd'))
$datedFileSuffix = $buildDate.ToString('dd_MMMM')
$resumeSources = @(
    'resume_johnson_dubai_python.tex',
    'resume_johnson_dubai_backend.tex',
    'resume_johnson_dubai_devops.tex',
    'resume_johnson_dubai_forward_deployed.tex',
    'resume_johnson_dubai_cloud.tex',
    'resume_johnson_dubai_full_stack.tex'
)

if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) {
    throw 'latexmk was not found. Install MiKTeX or add latexmk to PATH.'
}

Push-Location -LiteralPath $resumeDirectory
try {
    foreach ($source in $resumeSources) {
        & latexmk -cd -pdf -interaction=nonstopmode -halt-on-error $source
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
        '*.fdb_latexmk',
        '*.fls',
        '*.log',
        '*.out',
        '*.synctex.gz',
        '*.toc'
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
