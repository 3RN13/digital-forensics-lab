param(
    [ValidateSet('Online','Local','Offline')][string]$Mode = 'Online',
    [string]$Repo = 'warriorcompanions/digital-forensics',
    [string]$Tag = 'v1.0.0-rc.1'
)
$ErrorActionPreference = 'Stop'
function Invoke-LabDocker {
    & docker @args
    if ($LASTEXITCODE -ne 0) { throw "Docker failed. See output above." }
}
Push-Location -LiteralPath $PSScriptRoot
try {
    if ((Invoke-LabDocker info --format '{{.OSType}}') -ne 'linux') { throw 'Start Docker in Linux container mode.' }
    Invoke-LabDocker compose config -q
    foreach ($folder in 'release-assets','cases','cache') {
        New-Item -ItemType Directory -Path $folder -Force | Out-Null
    }
    if ($Mode -eq 'Online') {
        & gh auth status --hostname github.com
        if ($LASTEXITCODE -ne 0) { throw 'Sign in using gh auth login.' }
        & gh release download $Tag --repo $Repo --dir release-assets --clobber `
          -p evidence-v4.zip -p evidence-v4.zip.sha256 -p symbols-v4.zip -p symbols-v4.zip.sha256 `
          -p ransomcare4.raw.gz -p ransomcare4.raw.gz.sha256
        if ($LASTEXITCODE -ne 0) { throw 'Check GitHub release access and tag.' }
    }
    if ($Mode -eq 'Offline') {
        $expected = ((Get-Content offline/IMAGES.sha256 -TotalCount 1) -split '\s+')[0]
        if ((Get-FileHash offline/images-amd64.tar -Algorithm SHA256).Hash -ne $expected) { throw 'Offline archive checksum failed.' }
        Invoke-LabDocker load -i offline/images-amd64.tar
    }
    if ($Mode -eq 'Online') { & ./scripts/setup-images.ps1 }
    else { & ./scripts/setup-images.ps1 -VerifyOnly }
    Invoke-LabDocker run --rm --pull never --platform linux/amd64 --network none `
      -v "$PSScriptRoot/scripts:/scripts:ro" -v "$PSScriptRoot/release-assets:/lab/release-assets:ro" `
      -v "$PSScriptRoot/evidence:/lab/evidence" -v "$PSScriptRoot/symbols:/lab/symbols" `
      --entrypoint python3 wc-forensics/dfir:v4-amd64 /scripts/prepare-lab.py
    Invoke-LabDocker compose run --rm -T --pull never dfir /scripts/preflight.sh
    Invoke-LabDocker compose up -d --pull never --no-build novnc autopsy
    $port = if ($env:LAB_PORT) { $env:LAB_PORT } else { '8080' }
    Write-Host "Open http://127.0.0.1:$port/vnc.html and confirm Autopsy appears."
    Write-Host 'DFIR shell: docker compose run --rm --pull never dfir'
} finally { Pop-Location }
