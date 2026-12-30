$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

# Get package parameters
$pp = Get-PackageParameters

# Determine installation scope
$allUsers    = $pp.ContainsKey('ALLUSERS')
$currentUser = $pp.ContainsKey('CURRENTUSER')

# Prevent conflicting parameters
if ($allUsers -and $currentUser) {
    throw "Parameters /ALLUSERS and /CURRENTUSER are mutually exclusive. Specify only one."
}

# Default installation scope: CURRENTUSER
$scopeArgs = if ($allUsers) {
    '/ALLUSERS'
} else {
    '/CURRENTUSER'
}

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'EXE'

  url           = 'https://github.com/ActivityWatch/activitywatch/releases/download/v0.14.6/activitywatch-v0.14.6-windows-x86_64-setup.exe'
  checksum      = 'c0146e484b3f8457a5385788448feb1a1030d1bcfde998e6824121156dd9e554'
  checksumType  = 'sha256'

  silentArgs    = "/VERYSILENT /SUPPRESSMSGBOXES /CLOSEAPPLICATIONS $scopeArgs"
}

Install-ChocolateyPackage @packageArgs
