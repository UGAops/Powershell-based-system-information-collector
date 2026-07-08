# ==========================================
# Windows System Inventory Tool v1.0
# Author: Your Name
# ==========================================

$Report = "SystemInventoryReport.txt"

# Start a new report
"" | Out-File $Report

Add-Content $Report "=============================================="
Add-Content $Report "      Windows System Inventory Report"
Add-Content $Report "=============================================="
Add-Content $Report ""

Add-Content $Report "Generated: $(Get-Date)"
Add-Content $Report ""

# ------------------------------------------
# Computer Information
# ------------------------------------------

$Computer = Get-CimInstance Win32_ComputerSystem

Add-Content $Report "===== COMPUTER INFORMATION ====="
Add-Content $Report "Computer Name : $($Computer.Name)"
Add-Content $Report "Manufacturer  : $($Computer.Manufacturer)"
Add-Content $Report "Model         : $($Computer.Model)"
Add-Content $Report ""

# ------------------------------------------
# Operating System
# ------------------------------------------

$OS = Get-CimInstance Win32_OperatingSystem

Add-Content $Report "===== OPERATING SYSTEM ====="
Add-Content $Report "Caption       : $($OS.Caption)"
Add-Content $Report "Version       : $($OS.Version)"
Add-Content $Report "Build Number  : $($OS.BuildNumber)"
Add-Content $Report "Architecture  : $($OS.OSArchitecture)"
Add-Content $Report "Last Boot     : $($OS.LastBootUpTime)"
Add-Content $Report ""

# ------------------------------------------
# CPU
# ------------------------------------------

$CPU = Get-CimInstance Win32_Processor

Add-Content $Report "===== PROCESSOR ====="
Add-Content $Report "Name          : $($CPU.Name)"
Add-Content $Report "Manufacturer  : $($CPU.Manufacturer)"
Add-Content $Report "Cores         : $($CPU.NumberOfCores)"
Add-Content $Report "Threads       : $($CPU.NumberOfLogicalProcessors)"
Add-Content $Report ""

# ------------------------------------------
# Memory
# ------------------------------------------

$TotalRAM = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)

Add-Content $Report "===== MEMORY ====="
Add-Content $Report "Installed RAM : $TotalRAM GB"
Add-Content $Report ""

# ------------------------------------------
# Disk Drives
# ------------------------------------------

Add-Content $Report "===== DISK DRIVES ====="

$Drives = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

foreach ($Drive in $Drives)
{
    $Total = [math]::Round($Drive.Size / 1GB,2)
    $Free = [math]::Round($Drive.FreeSpace / 1GB,2)
    $Used = [math]::Round($Total - $Free,2)

    Add-Content $Report ""
    Add-Content $Report "Drive         : $($Drive.DeviceID)"
    Add-Content $Report "File System   : $($Drive.FileSystem)"
    Add-Content $Report "Total Space   : $Total GB"
    Add-Content $Report "Used Space    : $Used GB"
    Add-Content $Report "Free Space    : $Free GB"
}

Add-Content $Report ""
Add-Content $Report "========= END OF REPORT ========="

Write-Host ""
Write-Host "System inventory completed successfully!"
Write-Host "Report saved as $Report"
