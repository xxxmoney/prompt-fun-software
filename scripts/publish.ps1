
$rootPath = (Get-Item $PSScriptRoot).Parent.FullName
$distPath = Join-Path $rootPath "/dist"
if (-Not (Test-Path -Path $distPath)) {
    $null = New-Item -ItemType Directory -Path $distPath # Using $null to suppress output
}

$environments = @("GEMINI", "CLAUDE", "AGENTS")
$source = Join-Path $rootPath "prompts/software.md"

$version = ""
$lines = Get-Content -Path $source
$linesWithoutComments = @()
foreach ($line in $lines) {
    # Get without comments
    if (-not $line.Contains("[//]")) {
        $linesWithoutComments += $line
    }

    # Get version
    if ($line.Contains("Version:")) {
        $version = $line.Split(":")[1].Trim()
    }
}

foreach ($environment in $environments) {
    $destination = Join-Path $distPath "$environment.md"

    Set-Content -Path $destination -Value $linesWithoutComments
}

Write-Host $version
