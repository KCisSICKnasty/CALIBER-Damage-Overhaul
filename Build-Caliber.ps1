param(
    [string]$Configuration = "Release"
)

$ErrorActionPreference = "Stop"
$Author = "kcissicknasty"
$csproj = Join-Path $PSScriptRoot "CALIBERDamageOverhaul\CALIBERDamageOverhaul.csproj"

if (-not (Test-Path -LiteralPath $csproj)) {
    throw "Project file not found: $csproj"
}

Write-Host "[$Author] Building CALIBERDamageOverhaul ($Configuration)"
dotnet build $csproj -c $Configuration
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
