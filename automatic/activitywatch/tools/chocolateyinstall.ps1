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

  url           = 'https://github.com/ActivityWatch/activitywatch/releases/download/v0.14.5/activitywatch-v0.14.5-windows-x86_64.zip'
  checksum      = '9c8d52034f44afdc896e610244becc4550295c299d7cadf46d24a9d1766a4ed1'
  checksumType  = 'sha256'

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /CLOSEAPPLICATIONS $scopeArgs'
}

Install-ChocolateyPackage @packageArgs
