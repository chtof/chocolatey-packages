$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = 'https://www.klayout.org/downloads/Windows/klayout-0.30.14-win32-install.exe'
  checksum      = 'df37f7894c65f7887483d65c5402f451b540a2b97e7c0608394ec3424c94a55e'
  checksumType  = 'sha256'

  url64         = 'https://www.klayout.org/downloads/Windows/klayout-0.30.14-win64-install.exe'
  checksum64    = '7de7ef5510461d5f6bc6d1d81582f15d2949a34058b899f4924b57a7e21c26f0'

  checksumType64= 'sha256'

  silentArgs	= '/S'
}

Install-ChocolateyPackage @packageArgs
