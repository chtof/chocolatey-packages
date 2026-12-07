$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

# Remove previous version
Get-ChildItem -Directory -Path $toolsDir -Filter Launchy* | Remove-Item -Force -Recurse

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  destination   = "$toolsDir"
  file64        = "$toolsDir\Launchy-v3.1.10-win-x64.7z"
}

Get-ChocolateyUnzip @packageArgs
Remove-Item $packageArgs.file64 | Out-Null

$launchy_Exe = (Get-ChildItem "$toolsDir" -Recurse Launchy.exe ).FullName
$launchy_Dir = Split-Path -Parent $launchy_Exe

foreach ($file in 'python.exe', 'pythonw.exe') {
  New-Item -path $launchy_Dir -name "$file.ignore" -type File -force | Out-Null
}

# Install start menu shortcut
$programs = [environment]::GetFolderPath([environment+specialfolder]::Programs)
$shortcutFilePath = Join-Path $programs "Launchy.lnk"
$targetPath = Join-Path $toolsDir "$launchy_Exe"
Install-ChocolateyShortcut -shortcutFilePath $shortcutFilePath -targetPath $targetPath
