param([switch]$VerifyOnly)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$tags = @('wc-forensics/dfir:v4-amd64','wc-forensics/novnc:v4-amd64','wc-forensics/autopsy:v4-amd64')
$seen = @()
function Invoke-Docker {
    param([string[]]$DockerArgs)
    & docker @DockerArgs
    if ($LASTEXITCODE -ne 0) { throw "Docker command failed: $($DockerArgs -join ' ')" }
}
foreach ($line in Get-Content -LiteralPath images.lock) {
    $line = $line.Trim()
    if (!$line -or $line.StartsWith('#')) { continue }
    $parts = $line.Split('|')
    if ($parts.Count -ne 3) { throw 'Malformed images.lock' }
    $tag, $ref, $id = $parts
    if ($tags -cnotcontains $tag -or $seen -ccontains $tag -or $ref -cnotmatch '^\S+@sha256:[0-9a-f]{64}$' -or $id -cnotmatch '^sha256:[0-9a-f]{64}$') { throw "Invalid lock record for $tag" }
    $seen += $tag
    if (!$VerifyOnly) {
        Invoke-Docker -DockerArgs @('pull','--platform','linux/amd64',$ref)
        $actual = Invoke-Docker -DockerArgs @('image','inspect','--format','{{.Id}}|{{.Os}}/{{.Architecture}}',$ref)
        if ($actual -cne "$id|linux/amd64") { throw "Image mismatch: $ref ($actual)" }
        Invoke-Docker -DockerArgs @('tag',$ref,$tag)
    }
    $actual = Invoke-Docker -DockerArgs @('image','inspect','--format','{{.Id}}|{{.Os}}/{{.Architecture}}',$tag)
    if ($actual -cne "$id|linux/amd64") { throw "Wrong local image: $tag ($actual)" }
    Write-Host "PASS: $tag"
}
if ($seen.Count -ne 3) { throw 'images.lock incomplete. Instructor must freeze three images.' }
Write-Host 'PASS: all three locked linux/amd64 images'
