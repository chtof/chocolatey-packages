$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -parent $MyInvocation.MyCommand.Definition

# Remove zip files from previous versions
Remove-Item "$toolsDir\*.zip" -ErrorAction SilentlyContinue

$packageArgs = @{
  packageName	   = $ENV:ChocolateyPackageName
  unzipLocation  = "$toolsDir"
  file           = Get-Item -path $toolsDir\*.zip

  url			       = 'https://www.pspad.com/files/pspad/pspad600en.zip'
  checksumType	 = 'sha256'
  checksum	   	 = 'abfcd1d771db4f35aaed7d61462d71ae76e3cd768edb18a1f93de0f17605d65a'

  url64          = 'https://www.pspad.com/files/pspad/pspad600en_x64.zip'
  checksumType64 = 'sha256'
  checksum64     = '9b6bfed645ca642865931b573cc6a33be80316f7df5d080f9a1c3e39188a46c8'
}

# prevent chocolatey from creating shims for supplementary executables
foreach ( $file in 'phpCB.exe', 'TiDy.exe' ) {
  New-Item -path $toolsDir -name "$file.ignore" -type File -force | Out-Null
}

Install-ChocolateyZipPackage @packageArgs

# Install start menu shortcut
$programs = [environment]::GetFolderPath([environment+specialfolder]::Programs)
$shortcutFilePath = Join-Path $programs "PSPad.lnk"
$targetPath = Join-Path $toolsDir "PSPad.exe"
Install-ChocolateyShortcut -shortcutFilePath "$shortcutFilePath" -targetPath "$targetPath"
