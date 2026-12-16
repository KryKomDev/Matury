<#
.SYNOPSIS
  Installs Git, the .NET SDK, and DocFX on Windows.
.EXAMPLE
  .\scripts\setup-env.ps1
#>
[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

function Refresh-Path {
  $machinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
  $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
  $env:Path = "$env:Path;$machinePath;$userPath"
}

function Install-Package {
  param([string]$Id)

  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "winget is required to install $Id. Install Windows App Installer and try again."
  }
  & winget install --id $Id --exact --source winget --accept-package-agreements --accept-source-agreements --disable-interactivity
  if ($LASTEXITCODE -ne 0) {
    throw "winget failed to install $Id (exit code $LASTEXITCODE)."
  }
  Refresh-Path
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Install-Package "Git.Git"
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw "Git could not be found after installation. Restart PowerShell and try again."
}

$dotnet = Get-Command dotnet -ErrorAction SilentlyContinue
$sdks = if ($dotnet) { & dotnet --list-sdks }
if (-not $sdks) {
  Install-Package "Microsoft.DotNet.SDK.10"
}
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
  throw ".NET could not be found after installation. Restart PowerShell and try again."
}
$sdks = & dotnet --list-sdks
if ($LASTEXITCODE -ne 0 -or -not $sdks) {
  throw "Unable to list installed .NET SDKs (exit code $LASTEXITCODE)."
}

$toolsPath = Join-Path $env:USERPROFILE ".dotnet\tools"
if (($env:Path -split ';') -notcontains $toolsPath) {
  $env:Path = "$env:Path;$toolsPath"
}
if (-not (Get-Command docfx -ErrorAction SilentlyContinue)) {
  & dotnet tool install --global docfx
  if ($LASTEXITCODE -ne 0) {
    throw "Failed to install DocFX (exit code $LASTEXITCODE)."
  }
}
if (-not (Get-Command docfx -ErrorAction SilentlyContinue)) {
  throw "DocFX could not be found after installation. Restart PowerShell and try again."
}
& docfx --version
if ($LASTEXITCODE -ne 0) {
  throw "DocFX could not start (exit code $LASTEXITCODE). Check its .NET runtime requirements."
}

Write-Host "Git, .NET SDK, and DocFX are available. Restart your terminal if newly installed commands are not found."