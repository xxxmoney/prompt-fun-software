
$rootPath = (Get-Item $PSScriptRoot).Parent.FullName
$distPath = Join-Path $rootPath "/dist"
if (-Not (Test-Path -Path $distPath)) {
    $null = New-Item -ItemType Directory -Path $distPath # Using $null to suppress output
}

$environments = @("GEMINI", "CLAUDE", "AGENTS")
$source = Join-Path $rootPath "prompts/software.md"
foreach ($environment in $environments) {
    $destination = Join-Path $distPath "$environment.md"

    $lines = Get-Content -Path $source
    $linesWithoutComments = $lines | Where-Object { -not $_.Contains("[//]") }

    Set-Content -Path $destination -Value $linesWithoutComments
}
