
# SOC Analyst Lab - Failed Login Analysis
# Purpose: Retrieve Windows failed login events (Event ID 4625)

Write-Host "SOC Investigation - Failed Login Analysis" -ForegroundColor Cyan

$Events = Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
} -MaxEvents 20 -ErrorAction SilentlyContinue

if ($Events) {
    $Events | Select-Object `
        TimeCreated,
        Id,
        ProviderName,
        Message |
        Format-List
}
else {
    Write-Host "No matching events found or access denied."
}
