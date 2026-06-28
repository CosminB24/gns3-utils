# run powershell as admin

Write-Host "GNS3 mode / VM activation" -ForegroundColor Cyan

Write-Host "hypervisorlaunchtype=off"
bcdedit /set hypervisorlaunchtype off

Write-Host "Disabling Windows features to turn on Hyper-V"
dism.exe /Online /Disable-Feature:Microsoft-Hyper-V-All /NoRestart
dism.exe /Online /Disable-Feature:VirtualMachinePlatform /NoRestart
dism.exe /Online /Disable-Feature:Microsoft-Windows-Subsystem-Linux /NoRestart
dism.exe /Online /Disable-Feature:HypervisorPlatform /NoRestart

Write-Host ""
Write-Host "Changes applied" -ForegroundColor Green
Write-Host "Restart necessary" -ForegroundColor Yellow
Write-Host ""
Write-Host "Info: WSL2/Docker Desktop will not work until the features are opened again"