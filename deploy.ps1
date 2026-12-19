# Builds the landing and publishes it to the VPS: uploads dist/ as a tarball and swaps /var/www/credda-landing
# atomically (the previous release stays in /var/www/credda-landing.prev). Needs SSH access with a user that can
# write to /var/www (or sudo without a password). Usage:
#   .\deploy.ps1 -Server user@vps-host
# First time only, on the server: see deploy/README.md (nginx site + DNS + certbot).
param(
    [Parameter(Mandatory = $true)][string]$Server
)
$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    npm run build
    if ($LASTEXITCODE -ne 0) { throw "Build failed" }

    $tar = Join-Path $env:TEMP "credda-landing.tar.gz"
    tar -czf $tar -C dist .
    if ($LASTEXITCODE -ne 0) { throw "tar failed" }

    scp $tar "${Server}:/tmp/credda-landing.tar.gz"
    if ($LASTEXITCODE -ne 0) { throw "scp failed" }

    $remote = @'
set -e
NEW=/var/www/credda-landing.new
sudo rm -rf $NEW && sudo mkdir -p $NEW
sudo tar -xzf /tmp/credda-landing.tar.gz -C $NEW
sudo chown -R root:root $NEW && sudo chmod -R a+rX $NEW
sudo rm -rf /var/www/credda-landing.prev
[ -d /var/www/credda-landing ] && sudo mv /var/www/credda-landing /var/www/credda-landing.prev
sudo mv $NEW /var/www/credda-landing
rm -f /tmp/credda-landing.tar.gz
echo "Landing published"
'@
    ssh $Server $remote
    if ($LASTEXITCODE -ne 0) { throw "Remote swap failed" }
} finally {
    Pop-Location
}
