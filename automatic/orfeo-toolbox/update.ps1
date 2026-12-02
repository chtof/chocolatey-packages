$ErrorActionPreference = 'Stop'
import-module au

function global:au_GetLatest {
     $releases = 'https://www.orfeo-toolbox.org/download/'   
	 #$regex64  = 'OTB-(?<Version>[\d\.]+)(-rc)?(?<VersionRC>\d+)?-Win64.zip'
     $regex_url64   = 'https://www.orfeo-toolbox.org/sdc_download/4295/'
     $regex_version = 'filename="OTB-(?<Version>[\d\.]+)-win64.zip"'

     #https://www.orfeo-toolbox.org/packages/OTB-8.1.2-rc1-Win64.zip
     # https://www.orfeo-toolbox.org/sdc_download/4295/?key=9clebhzaiksvgo3s03uxtg3ylvgxqo

     #(Invoke-WebRequest -Uri https://www.orfeo-toolbox.org/sdc_download/4295/?key=9clebhzaiksvgo3s03uxtg3ylvgxqo -Method Head).Headers["Content-Disposition"]
     
     

	 $download_page = Invoke-WebRequest -Uri $releases -UseBasicParsing
     $url64         = ($download_page.links | ? href -match $regex_url64).href



     # attachment; filename="OTB-9.1.1-win64.zip"
     (Invoke-WebRequest -Uri $url64 -UseBasicParsing -method Head).Headers["Content-Disposition"] -match $regex_version | Out-Null

     $version = $matches.Version

     if ($matches.VersionRC) {
        $version += "." + $matches.VersionRC + "-rc"
     }

     return @{
        Version = $version
        URL64   = $url64
    }
}

function global:au_SearchReplace {
    @{
        "tools\chocolateyinstall.ps1" = @{		
            "(^(\s)*url64\s*=\s*)('.*')"      = "`$1'$($Latest.URL64)'"            
            "(^(\s)*checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"            
            "(^(\s)*[$]version\s*=\s*)('.*')" = "`$1'$($Latest.Version)'"              
        }
    }
}

update -ChecksumFor 64