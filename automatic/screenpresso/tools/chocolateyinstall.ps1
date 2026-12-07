$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName  
  fileType      = 'MSI'
  url           = 'https://cdn.screenpresso.com/binaries/releases/v2-4-07-000/dotnet47/ScreenpressoSetup.msi'

  checksum      = '2ad5597f89e12248b4cf61dc85a77a3b1c43a53ff024a2a7d30383b39cc79c09'
  checksumType  = 'sha256'

  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
