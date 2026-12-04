[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$resumeDirectory = $PSScriptRoot
$resumeSources = @(
    'resume_johnson_photo.tex',
    'resume_johnson_dubai.tex'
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

    Write-Output "Built $($resumeSources.Count) resumes and removed LaTeX supporting files."
}
finally {
    Pop-Location
}
