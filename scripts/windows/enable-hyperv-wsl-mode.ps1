# run powerShell as admin

Write-Host "Hyper-V mode / WSL2 activation" -ForegroundColor Cyan

Write-Host "hypervisorlaunchtype=auto..."
bcdedit /set hypervisorlaunchtype auto

Write-Host "Activating Windows features"
dism.exe /Online /Enable-Feature:Microsoft-Hyper-V-All /All /NoRestart
dism.exe /Online /Enable-Feature:VirtualMachinePlatform /All /NoRestart
dism.exe /Online /Enable-Feature:Microsoft-Windows-Subsystem-Linux /All /NoRestart
dism.exe /Online /Enable-Feature:HypervisorPlatform /All /NoRestart

Write-Host ""
Write-Host "Changes applied" -ForegroundColor Green
Write-Host "Restart necessary" -ForegroundColor Yellow
Write-Host ""
Write-Host "After restart, Hyper-V / WSL2 / Docker Desktop are supposed to work"