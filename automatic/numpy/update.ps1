import-module au
. ..\..\helpers\GitHub_Helper.ps1

<# function global:au_GetLatest {
	$github_repository = "numpy/numpy"
	$releases = "https://github.com/" + $github_repository + "/releases/latest"
	$regex   = "Release v(?<Version>[\d\.]+) · "

	$url = (Invoke-WebRequest -Uri $releases).RawContent -match $regex
	return @{
		Version = $matches.Version
	}
} #>

function global:au_GetLatest {	
	$releases = 'https://pypi.org/project/numpy/'
	$regex = "class=`"project-header__name`">numpy (?<Version>[\d\.]+)<"
	$download_page = (Invoke-WebRequest -Uri $releases -UseBasicParsing) -match $regex
	
	return @{
		Version = $matches.Version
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