# IIS commands (PowerShell, as administrator)

```powershell
Install-WindowsFeature Web-Server -IncludeManagementTools   # install
Import-Module WebAdministration
Get-Website                                                 # sites and state
Get-ChildItem IIS:\AppPools                                 # application pools
Restart-WebAppPool -Name <pool>                             # recycle one pool
Stop-Website -Name <site>
Start-Website -Name <site>
iisreset                                                    # restarts all of IIS
netstat -ano | findstr :80                                  # who listens
```

Logs: `C:\inetpub\logs\LogFiles`. Application errors: Event Viewer, Application log.
