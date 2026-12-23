# Draft read-only local audit review. Run only on authorised Windows lab VM.
# May require elevated permissions. Do not publish raw account names.
$filter = @{LogName='Security'; Id=4624,4625; StartTime=(Get-Date).AddHours(-24)}
try {
 Get-WinEvent -FilterHashtable $filter -MaxEvents 100 -ErrorAction Stop |
 Select-Object TimeCreated, Id, RecordId |
 Sort-Object TimeCreated -Descending
} catch { Write-Warning $_.Exception.Message }
# Event IDs alone do not establish compromise. Correlate with context.
