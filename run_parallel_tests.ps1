# PowerShell Script to Run Robot Tests in Parallel
# Usage: .\run_parallel_tests.ps1 [number_of_processes]

param(
    [int]$processes = 3,
    [string]$outputDir = "results"
)

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Running Robot Tests in Parallel" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Processes: $processes" -ForegroundColor Yellow
Write-Host "Output Directory: $outputDir" -ForegroundColor Yellow
Write-Host ""

# Run pabot with specified number of processes
pabot --processes $processes --outputdir $outputDir Scripts/

Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "Parallel Test Execution Completed!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host "Results:" -ForegroundColor Yellow
Write-Host "  Report: $outputDir\report.html" -ForegroundColor Cyan
Write-Host "  Log: $outputDir\log.html" -ForegroundColor Cyan

