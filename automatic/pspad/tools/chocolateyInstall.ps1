$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'PSPad editor'
  fileType       = 'exe'

  url            = 'https://www.pspad.com/files/pspad/pspad600_setup.exe'
  checksum       = 'cba35a720dccee3eac06c5c2e9e7794fe7c7444004f3488680e622fa3c560df7'
  checksumType   = 'sha256'

  url64          = 'https://www.pspad.com/files/pspad/pspad600_x64_setup.exe'
  checksum64     = '585c672b83322e2cfb9628c690cb8c19ee7aa0ad03798b1d014b0a2add18106d'
  checksumType64 = 'sha256'

  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
