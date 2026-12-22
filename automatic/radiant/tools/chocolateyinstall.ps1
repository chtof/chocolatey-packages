$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = 'https://www.radiantviewer.com/files/RadiAnt-2026.2-Setup.exe'
  checksum      = '7d64e1c2c6ef9703c4babfd677e839a5e870061d26dafa1fbe835c0e3f0f93a9'
  checksumType  = 'sha256'

  silentArgs    = "/S"
}

Install-ChocolateyPackage @packageArgs
