\
Set-StrictMode -Version Latest
$ErrorActionPreference="Stop"

$projects=@(
 "MSP-Endpoint-RiskScore",
 "MSP-Backup-Verification",
 "MSP-EventLog-SmartAnalyzer"
)

Write-Host "=== MSP Toolkit Proactive V2 ==="
for($i=0;$i -lt $projects.Count;$i++){ Write-Host ("{0}) {1}" -f ($i+1), $projects[$i]) }
Write-Host "0) Quit"
$c=Read-Host "Choix"
if($c -eq "0"){ exit }
$idx=[int]$c-1
if($idx -lt 0 -or $idx -ge $projects.Count){ throw "Choix invalide." }

$p=Join-Path $PSScriptRoot $projects[$idx]
$script = Get-ChildItem $p -Filter "MSP-*.ps1" | Select-Object -First 1
if(-not $script){ throw "Script non trouvé dans $p" }

Push-Location $p
if($projects[$idx] -eq "MSP-Backup-Verification"){
  Write-Host "Exemple: \\\\SERVER\\Backups\\ClientA"
  $path = Read-Host "UNC Path"
  $min = Read-Host "MinSizeGB (default 1)"
  $age = Read-Host "MaxAgeHours (default 26)"
  if([string]::IsNullOrWhiteSpace($min)){ $min = 1 }
  if([string]::IsNullOrWhiteSpace($age)){ $age = 26 }
  & (Join-Path $p $script.Name) -Path $path -MinSizeGB ([double]$min) -MaxAgeHours ([int]$age)
}else{
  & (Join-Path $p $script.Name)
}
Pop-Location
