$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url          = 'https://rx4hx.qrz.ru/files/loghx/LogHX3Setup_build_786.zip'
$checksum     = '52bdd387bdfd052b77e4ba3cf51ab253abd27ddcaa7db874b6077b75dcce69f7'
$checksumType = 'sha256'

$url -match '.*/(?<File>.*\.(?<Extension>exe|zip))$' | Out-Null

If ($matches.Extension -eq "zip") {  
  $packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    url           = $url
    checksum      = $checksum
    checksumType  = $checksumType
    destination   = "$toolsDir"    
  }

  Install-ChocolateyZipPackage @packageArgs  

  $packageArgs = @{
    packageName   = $env:ChocolateyPackageName

    file          = (Get-ChildItem -Recurse -Filter 'LogHX3Setup_build_*.exe' $toolsDir).FullName
    silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  }

  Install-ChocolateyInstallPackage @packageArgs
} Else {
  $packageArgs = @{
  packageName   = $env:ChocolateyPackageName

  url           = $url
  checksum      = $checksum
  checksumType  = $checksumType

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  }

  Install-ChocolateyPackage @packageArgs
}
