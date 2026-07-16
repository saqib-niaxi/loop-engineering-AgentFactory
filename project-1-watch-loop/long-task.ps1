Write-Host "Task started... (will finish in 60 seconds)"
Start-Sleep -Seconds 60
"done" | Out-File -FilePath "task-complete.txt" -Encoding utf8
Write-Host "Task finished! task-complete.txt has been created."
