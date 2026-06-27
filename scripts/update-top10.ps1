param(
    [string]$MonthStart = "2026-06-01",
    [string]$MonthEnd = "2026-06-27",
    [int]$Limit = 10,
    [string]$Proxy = "http://127.0.0.1:7897"
)

$ErrorActionPreference = "Stop"

if ($Proxy) {
    $env:HTTP_PROXY = $Proxy
    $env:HTTPS_PROXY = $Proxy
}

$gh = ".\.tools\bin\gh.exe"
$query = "created:$MonthStart..$MonthEnd fork:false archived:false"

& $gh search repos $query --sort stars --limit $Limit --json fullName,description,stargazersCount,forksCount,url,language,license,updatedAt,pushedAt,size

