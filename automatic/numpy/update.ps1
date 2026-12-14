import-module au

function global:au_GetLatest {	
	$url = 'https://pypi.org/pypi/numpy/json'
	$version = (Invoke-RestMethod -Uri $url -UseBasicParsing).info.version
		
	return @{
		Version = $version
	} 
}


function global:au_SearchReplace {
    @{
        "tools\chocolateyinstall.ps1" = @{
			"(^(\s)*[$]version\s*=\s*)('.*')" = "`$1'$($Latest.Version)'"
        }        
    }
}

update -ChecksumFor none -NoCheckUrl