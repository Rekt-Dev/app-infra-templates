# Create an IIS site with its own application pool. Run as administrator.
param(
    [Parameter(Mandatory)] [string]$Name,
    [Parameter(Mandatory)] [string]$HostName,
    [string]$Path = "C:\inetpub\$Name"
)
Import-Module WebAdministration

# Content folder
New-Item -ItemType Directory -Force -Path $Path | Out-Null
# Separate worker process per site
New-WebAppPool -Name $Name
# Site bound to port 80 and the host name
New-Website -Name $Name -Port 80 -HostHeader $HostName -PhysicalPath $Path -ApplicationPool $Name

Get-Website -Name $Name
