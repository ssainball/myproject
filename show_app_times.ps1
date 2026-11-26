$ErrorActionPreference = 'Stop'

while ($true) {
    $now = Get-Date
    $processes = Get-Process | Sort-Object ProcessName, Id
    $rows = foreach ($process in $processes) {
        try {
            $startedAt = $process.StartTime
            $elapsed = $now - $startedAt
            $elapsedText = '{0}d {1:00}:{2:00}:{3:00}' -f [int]$elapsed.TotalDays, $elapsed.Hours, $elapsed.Minutes, $elapsed.Seconds

            [PSCustomObject]@{
                App       = $process.ProcessName
                PID       = $process.Id
                Started   = $startedAt.ToString('yyyy-MM-dd HH:mm:ss')
                Running   = $elapsedText
                Status    = ''
            }
        }
        catch {
            [PSCustomObject]@{
                App       = $process.ProcessName
                PID       = $process.Id
                Started   = '확인 불가'
                Running   = '확인 불가'
                Status    = '권한 또는 시스템 제한'
            }
        }
    }

    Clear-Host
    Write-Host ('Windows 현재 시각: {0}' -f $now.ToString('yyyy-MM-dd HH:mm:ss'))
    Write-Host '실행 중인 프로세스별 시작 시각 및 경과 시간 (종료: Ctrl+C)'
    Write-Host ''
    $rows | Format-Table -AutoSize

    Start-Sleep -Seconds 1
}
