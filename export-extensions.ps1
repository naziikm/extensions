<#
Exports installed VS Code extensions to extensions.txt (PowerShell)
#>
Param(
    [string]$OutFile = "extensions.txt"
)

if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Error "'code' CLI not found. Ensure VS Code is installed and 'code' is on PATH."
    exit 1
}

Write-Output "Exporting extensions to $OutFile..."
code --list-extensions --show-versions | Sort-Object | Out-File -FilePath $OutFile -Encoding utf8
Write-Output "Done. $(Get-Content $OutFile | Measure-Object -Line).Lines extensions written to $OutFile"
