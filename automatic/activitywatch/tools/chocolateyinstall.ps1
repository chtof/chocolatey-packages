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

  url           = 'https://github.com/ActivityWatch/activitywatch/releases/download/v0.14.4/activitywatch-v0.14.4-windows-x86_64.zip'
  checksum      = 'd852e29e9b14b2e995b795f33540db992557b65b7b20fcdac4eb00a481860667'
  checksumType  = 'sha256'

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /CLOSEAPPLICATIONS $scopeArgs'
}

Install-ChocolateyPackage @packageArgs
