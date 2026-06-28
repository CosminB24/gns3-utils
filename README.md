# GNS3 Lab Utils

This repository contains utility scripts and documentation for preparing a Windows environment for GNS3.

The goal of this repository is to help users configure their machines so that GNS3 and the GNS3 VM work correctly in local networking environments.

This is **not** the official GNS3 repository. It only contains helper scripts and support material for common GNS3 setup scenarios.

## Repository Structure

```text
gns3-utils/
├── README.md
├── LICENSE
├── scripts/
│   └── windows/
│       ├── enable-gns3-vm-mode.ps1
│       ├── enable-hyperv-wsl-mode.ps1
│       ├── set-hypervisor-off.ps1
│       └── set-hypervisor-on.ps1
├── docs/
```

## Windows Scripts

The Windows scripts are located in:

```text
scripts/windows/
```

These scripts are intended to help switch between two common Windows virtualization modes:

1. **GNS3 VM mode**
2. **Hyper-V / WSL2 / Docker Desktop mode**

## Important Warning

These scripts modify Windows virtualization settings.

Before running them, please read the following:

* Run PowerShell as **Administrator**.
* A system restart is required after running the scripts.
* Some scripts disable Windows features such as Hyper-V, WSL2, Virtual Machine Platform, and Windows Hypervisor Platform.
* Disabling Hyper-V-related features may temporarily stop WSL2 and Docker Desktop from working.
* Re-enabling Hyper-V-related features may affect GNS3 VM usage with VMware or VirtualBox.

Use these scripts only if you understand what they change.

## Recommended Usage

### Enable GNS3 VM Mode

Use this script when you want to run GNS3 with the GNS3 VM and you are experiencing issues caused by Hyper-V or Windows virtualization features.

Run PowerShell as Administrator, then execute:

```powershell
.\scripts\windows\enable-gns3-vm-mode.ps1
```

After the script finishes, restart your computer.

This mode may disable or affect:

* Hyper-V
* WSL2
* Docker Desktop
* Virtual Machine Platform
* Windows Hypervisor Platform

### Enable Hyper-V / WSL2 Mode

Use this script when you want to restore Hyper-V, WSL2, or Docker Desktop functionality.

Run PowerShell as Administrator, then execute:

```powershell
.\scripts\windows\enable-hyperv-wsl-mode.ps1
```

After the script finishes, restart your computer.

This mode is useful if you want to use:

* WSL2
* Docker Desktop
* Hyper-V-based virtual machines

## Advanced Scripts

The following scripts only change the Windows hypervisor launch setting.

### Disable Hypervisor Launch

```powershell
.\scripts\windows\set-hypervisor-off.ps1
```

This runs:

```powershell
bcdedit /set hypervisorlaunchtype off
```

A restart is required.

### Enable Hypervisor Launch

```powershell
.\scripts\windows\set-hypervisor-on.ps1
```

This runs:

```powershell
bcdedit /set hypervisorlaunchtype auto
```

A restart is required.

These scripts are intended for advanced or manual troubleshooting.

## When Should I Use Each Script?

| Situation                                          | Recommended Script           |
| -------------------------------------------------- | ---------------------------- |
| GNS3 VM does not start correctly                   | `enable-gns3-vm-mode.ps1`    |
| VMware or VirtualBox has issues with GNS3 VM       | `enable-gns3-vm-mode.ps1`    |
| WSL2 needs to be restored                          | `enable-hyperv-wsl-mode.ps1` |
| Docker Desktop needs to be restored                | `enable-hyperv-wsl-mode.ps1` |
| Only the Windows hypervisor needs to be disabled   | `set-hypervisor-off.ps1`     |
| Only the Windows hypervisor needs to be re-enabled | `set-hypervisor-on.ps1`      |

## How to Run a Script

1. Open the Start Menu.
2. Search for **PowerShell**.
3. Right-click **Windows PowerShell**.
4. Select **Run as Administrator**.
5. Navigate to the repository folder.
6. Run the required script.

Example:

```powershell
cd path\to\gns3-lab-utils
.\scripts\windows\enable-gns3-vm-mode.ps1
```

If script execution is blocked, you may need to allow scripts for the current PowerShell session:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Then run the script again.

## Restart Required

After running any of these scripts, restart your computer.

The changes may not take effect until after reboot.

## Troubleshooting

### PowerShell says the script cannot be loaded

Run this command in the same PowerShell window:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Then try running the script again.

### The script says access is denied

Make sure PowerShell was started as **Administrator**.

### Docker Desktop or WSL2 stopped working

Run:

```powershell
.\scripts\windows\enable-hyperv-wsl-mode.ps1
```

Then restart your computer.

### GNS3 VM still does not work

Check the following:

* GNS3 is installed correctly.
* The GNS3 VM is imported in VMware or VirtualBox.
* The GNS3 application and GNS3 VM versions are compatible.
* Virtualization is enabled in BIOS/UEFI.
* The machine has enough RAM available for the GNS3 VM.

## Notes

Use the scripts only when needed. If GNS3 already works correctly, there is no need to switch modes.

When working with GNS3 VM, make sure the GNS3 application and GNS3 VM versions are compatible.