param(
    [int]$Port = 9881,
    [int]$TimeoutSeconds = 120
)

$healthUrl = "http://127.0.0.1:$Port/health/ready"
$deadline = (Get-Date).AddSeconds($TimeoutSeconds)

while ((Get-Date) -lt $deadline) {
    try {
        $resp = Invoke-WebRequest -Uri $healthUrl -UseBasicParsing -TimeoutSec 3
        if ($resp.StatusCode -eq 200) {
            Start-Process "http://127.0.0.1:$Port"
            exit 0
        }
    } catch {
        Start-Sleep -Seconds 2
    }
}
Start-Process "http://127.0.0.1:$Port"
