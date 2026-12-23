$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName  = $env:ChocolateyPackageName

  url          = 'https://cdn.iobit.com/dl/advanced-systemcare-setup.exe'
  checksum     = '241a7e0cbc103170c64858d3fbaf1f7ccc36694376050476cd87e836fff7debf9c1d02acf8d6f763c0f6643f402b599a5e9807d1dfb056a7ec9c69ead1f5a64b'
  checksumType = 'sha512'

  silentArgs   = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
}

Install-ChocolateyPackage @packageArgs
