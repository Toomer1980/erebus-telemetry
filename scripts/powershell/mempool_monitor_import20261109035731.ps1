$Uri = "https://mempool.space/api/v1/fees/recommended"
$LogFile = "C:\Users\toome\Desktop\SovereignCore\Logs\mempool_stream.log"
try {
    $Response = Invoke-RestMethod -Uri $Uri -Method Get -UseBasicParsing
    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $OutputString = "[$Timestamp] Fastest: $($Response.fastestFee) sat/vB | Hour: $($Response.hourFee) sat/vB"
    $OutputString | Out-File -FilePath $LogFile -Append
    Write-Output $OutputString
} catch {
    "[(??) Error] Failed to query Mempool API at $(Get-Date)" | Out-File -FilePath $LogFile -Append
}
