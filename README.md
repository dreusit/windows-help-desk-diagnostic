# Windows Help Desk Diagnostic Pack

A small Windows PowerShell support tool that collects system, disk, and network evidence, then separates DNS resolution from TCP port 443 reachability.

## What it demonstrates

- Repeatable evidence collection
- Layered network troubleshooting
- Safe failure simulation with a reserved `.invalid` domain
- Clear support documentation

## Run the normal diagnostic

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\Get-HelpDeskReport.ps1
```

## Run the simulated DNS failure

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\Get-HelpDeskReport.ps1 -SimulateDnsFailure
```

The simulated run should classify the issue as a DNS resolution failure. The normal run reports DNS and TCP port 443 outcomes separately.

## Privacy

The generated `help-desk-report.txt` can contain local IP addresses, DNS server addresses, and other machine-specific details. Review it locally and do not publish it with this repository.