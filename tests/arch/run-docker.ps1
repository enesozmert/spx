$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\\..")).Path
$ImageName = "spx-arch-tests"

docker build -t $ImageName -f (Join-Path $RepoRoot "tests\\arch\\Dockerfile") $RepoRoot
if ($LASTEXITCODE -ne 0) {
	exit $LASTEXITCODE
}

docker run --rm $ImageName
if ($LASTEXITCODE -ne 0) {
	exit $LASTEXITCODE
}
