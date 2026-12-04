$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = 'http://mirror2.internetdownloadmanager.com/idman643build20.exe'
  checksum      = '7ae9a65a10d26633eda1a4215ef11cb5dcefdca6af6b6ac5cd99831edd34e3bd'
  checksumType  = 'sha256'

  silentArgs	= "/skipdlgs"
}

Install-ChocolateyPackage @packageArgs
