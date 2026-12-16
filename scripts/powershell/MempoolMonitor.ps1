function Get-LocalNetworkIP {
    $IP = (Get-NetIPAddress -AddressFamily IPv4 -InterfaceIndex $(Get-NetConnectionProfile | Select-Object -ExpandProperty InterfaceIndex) -ErrorAction SilentlyContinue | Select-Object -ExpandProperty IPAddress)
    if ($IP) {
        return "Local network IP address is $IP."
    }
    return "Unable to determine local IP address."
}

function Get-BitcoinNetworkStatus {
    try {
        $Response = Invoke-RestMethod -Uri "https://mempool.space/api/v1/fees/recommended" -TimeoutSec 5
        if ($Response) {
            return "Current recommended Bitcoin fees are: Fast fee, $($Response.fastestFee) satoshis per byte; Medium fee, $($Response.halfHourFee) satoshis per byte; Slow fee, $($Response.hourFee) satoshis per byte."
        }
    } catch {
        return "Unable to query live mempool fee data at this moment."
    }
}
