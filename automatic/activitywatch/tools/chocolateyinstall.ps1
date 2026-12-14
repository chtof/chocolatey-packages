$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'EXE'

  url           = 'https://github.com/ActivityWatch/activitywatch/releases/download/v0.14.3/activitywatch-v0.14.3-windows-x86_64-setup.exe'
  checksum      = '6CE8B3D3B0E5A143047D56489C56423D234B90A41681F3A42724902A7E9653C1'
  checksumType  = 'sha256'

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /CLOSEAPPLICATIONS /ALLUSERS'
}

Install-ChocolateyPackage @packageArgs