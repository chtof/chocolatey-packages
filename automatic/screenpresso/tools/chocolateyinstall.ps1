$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName  
  fileType      = 'MSI'
  url           = 'https://cdn.screenpresso.com/binaries/releases/v2-4-10-000/dotnet47/ScreenpressoSetup.msi'

  checksum      = 'e799e0b1a01ed0ce1a1ec488998d6870466d6778b321c51359127d45eefaa20a'
  checksumType  = 'sha256'

  silentArgs    = "/qn /norestart /l*v `"$($env:TEMP)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
