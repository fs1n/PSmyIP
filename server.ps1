#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Simple PowerShell Pode webserver that returns your IP

.DESCRIPTION
    Allows retreival of personal e.g. Public IP

.PARAMETER Name
    Describes this parameter.

.EXAMPLE
    ./MyScript.ps1 -Name "Example"

.NOTES
    Author: fs1n (Frederik S.)
    Version: 1.0.0
#>

param()

$ErrorActionPreference = 'Stop'

try {
	Import-Module -Name Pode -MinimumVersion 2.14.2
} catch {
	Throw "Could not Load Pode PowerShell Module $_"
}

$listenAddress = if ([string]::IsNullOrWhiteSpace($env:LISTEN_ADDRESS)) {
    'localhost'
}
else {
    $env:LISTEN_ADDRESS.Trim()
}

$parsedIp = $null
$isValidIp = [System.Net.IPAddress]::TryParse($listenAddress, [ref]$parsedIp)

if ($listenAddress -notin @('*', 'localhost') -and -not $isValidIp) {
    throw "Invalid LISTEN_ADDRESS '$listenAddress'. Use '*', 'localhost', or a single IP address."
}

Start-PodeServer {
	Add-PodeEndpoint -Address $listenAddress -Port 80 -Protocol Http
	
    Add-PodeRoute -Method Get -Path '/' -ScriptBlock {
    	$ip = $WebEvent.Request.RemoteEndPoint.Address.IPAddressToString
        Write-PodeJsonResponse -Value @{ 'ip' = $IP }
    }
}
