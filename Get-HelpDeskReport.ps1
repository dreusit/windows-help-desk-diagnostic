 param(
    [string]$OutputPath = (Join-Path -Path $PSScriptRoot -ChildPath "help-desk-report.txt"),
    [switch]$SimulateDnsFailure
)

$targetHost = if ($SimulateDnsFailure) {
    "support-demo.invalid"
}
else {
    "learn.microsoft.com"
}


$systemInfo = (Get-ComputerInfo -Property "WindowsProductName", "WindowsVersion", "OsArchitecture", "OsLastBootUpTime") |
    Out-String -Width 120
$diskInfo = Get-PSDrive -Name C | Out-String -Width 120
$networkInfo = Get-NetIPConfiguration | Out-String -Width 120

$dnsResolved = $false
try {
    $null = Resolve-DnsName -Name $targetHost -ErrorAction Stop
    $dnsResolved = $true
}
catch {
    $dnsResolved = $false
}

$tcp443Reachable = $false
if ($dnsResolved) {
    $tcp443Reachable = Test-NetConnection -ComputerName $targetHost -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue
}

if ($dnsResolved) {
    if ($tcp443Reachable) {
        $diagnosis = "DNS resolution and TCP port 443 connectivity succeeded."
    }
    else {
        $diagnosis = "DNS resolution succeeded, but TCP port 443 could not be reached."
    }
}
else {
    $diagnosis = "DNS resolution failed."
}

$report = @"
WINDOWS HELP DESK DIAGNOSTIC REPORT
Generated: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

SYSTEM
$systemInfo
DISK
$diskInfo
NETWORK
$networkInfo
LAYERED CONNECTIVITY CHECK
Target: $targetHost
DNS resolution: $dnsResolved
TCP port 443 reachable: $tcp443Reachable
Diagnosis: $diagnosis
"@

$report | Set-Content -Path $OutputPath -Encoding UTF8
Write-Host "Report created at: $OutputPath"
Get-Content -Path $OutputPath