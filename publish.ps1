
$dist = "./dist"
if (-Not (Test-Path -Path $dist)) {
    $null = New-Item -ItemType Directory -Path $dist # Using $null to suppress output
}

$environments = @("GEMINI", "CLAUDE", "AGENTS")
$sourcePath = "./prompts/software.md"
foreach ($environment in $environments) {
    $destinationPath = "$dist/$environment.md"

    $lines = Get-Content -Path $sourcePath
    $linesWithoutComments = $lines | Where-Object { -not $_.Contains("[comment]") }

    Set-Content -Path $destinationPath -Value $linesWithoutComments
}
