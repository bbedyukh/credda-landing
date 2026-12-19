# Builds the landing image, tagged :latest and with Credda's version (package.json), and publishes it to GitHub's
# Container registry (ghcr.io), where the package is PRIVATE. Needs a one-time `docker login ghcr.io -u bbedyukh` with a
# classic personal access token that has the write:packages scope. On the server:
#   docker compose pull && docker compose up -d
$repository = "ghcr.io/bbedyukh/credda-landing"
$version = (Get-Content (Join-Path $PSScriptRoot "package.json") -Raw | ConvertFrom-Json).version

Write-Host "Building ${repository}:$version"
docker build -t "${repository}:latest" -t "${repository}:$version" $PSScriptRoot
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed"
    exit 1
}
Write-Host "Build completed"

docker push "${repository}:$version"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Push failed: docker login ghcr.io -u bbedyukh (token with write:packages)"
    exit 1
}
docker push "${repository}:latest"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Push of :latest failed"
    exit 1
}
Write-Host "Published ${repository}:$version and :latest"
