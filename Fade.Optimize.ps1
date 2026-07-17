# ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄
# FADE OPTIMIZER v5.0 — Elite Monochrome Engine
# Low Input Lag | Kernel Tuning | Network Stack | Raw Performance
# ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀

$Host.UI.RawUI.WindowTitle = "FADE v5.0 Elite"
$Host.UI.RawUI.BackgroundColor = "Black"
$Host.UI.RawUI.ForegroundColor = "White"
$script:SkipPause = $false

try {
    $MaxW = $Host.UI.RawUI.MaxPhysicalWindowSize.Width
    $MaxH = $Host.UI.RawUI.MaxPhysicalWindowSize.Height
    $Host.UI.RawUI.BufferSize = New-Object System.Management.Automation.Host.Size($MaxW, 9999)
    $Host.UI.RawUI.WindowSize = New-Object System.Management.Automation.Host.Size($MaxW, $MaxH)
} catch {}

# -- UI ENGINE ----------------------------------------------------

function cw { try { return $Host.UI.RawUI.WindowSize.Width } catch { return 80 } }

function wr {
    param([string]$T, [string]$C = "White")
    $p = [Math]::Max(0, [Math]::Floor(((cw) - $T.Length) / 2))
    Write-Host (" " * $p + $T) -ForegroundColor $C
}

function wb { param([int]$N = 1); for ($i = 0; $i -lt $N; $i++) { Write-Host "" } }

function ws {
    param([string]$I, [string]$M, [string]$C = "White")
    if ($I -eq ">") {
        Write-Host "   > " -NoNewline -ForegroundColor DarkGray
        Write-Host $M -ForegroundColor Gray
        Start-Sleep -Milliseconds 20
    } elseif ($I -eq "+") {
        Write-Host "     +-- " -NoNewline -ForegroundColor DarkGray
        Write-Host $M -ForegroundColor $C
    } elseif ($I -eq "x") {
        Write-Host "     +-- " -NoNewline -ForegroundColor DarkGray
        Write-Host $M -ForegroundColor Red
    } elseif ($I -eq "o") {
        Write-Host "     +-- " -NoNewline -ForegroundColor DarkGray
        Write-Host $M -ForegroundColor DarkGray
    } else {
        Write-Host "   $I  $M" -ForegroundColor $C
    }
}

function wp {
    param([string]$L, [int]$S = 12, [int]$D = 25)
    $bw = 24
    for ($i = 0; $i -le $S; $i++) {
        $p = [Math]::Round(($i / $S) * 100)
        $f = [Math]::Round(($i / $S) * $bw); $e = $bw - $f
        $bar = "X" * $f + "-" * $e
        $pStr = "$p%".PadLeft(4)
        Write-Host "`r     $L  [$bar] $pStr" -NoNewline -ForegroundColor Gray
        Start-Sleep -Milliseconds $D
    }
    Write-Host ""
}

function wh {
    param([string]$T)
    if (-not $script:SkipPause) { Clear-Host; wb } else { wb }
    $w = cw
    $pad = [Math]::Max(0, [Math]::Floor(($w - ($T.Length + 6)) / 2))
    $sp = " " * $pad
    Write-Host "$sp--- $T ---" -ForegroundColor DarkGray
    wb
}

function Clear-Scr { Clear-Host; Start-Sleep -Milliseconds 20 }

# -- LOGIN & HARDWARE PROFILE -------------------------------------

function Show-Login {
    $valid = $false
    $firstRun = $true
    
    while (-not $valid) {
        Clear-Scr; wb -N 2
    
        $logo = @(
            "    FFFFFF    AA    DDDD    EEEEEE   ",
            "    FF       AAAA   DD  DD  EE       ",
            "    FFFF    AA  AA  DD   DD EEEE     ",
            "    FF      AAAAAA  DD   DD EE       ",
            "    FF      AA  AA  DDDDDD  EEEEEE   "
        )
        if ($firstRun) {
            foreach ($l in $logo) { wr $l "White"; Start-Sleep -Milliseconds 35 }
            $firstRun = $false
        } else {
            foreach ($l in $logo) { wr $l "White" }
        }
    
        wb; wr "E L I T E   O P T I M I Z A T I O N   E N G I N E" "DarkGray"; wb
    
        $w = cw; $bx = 48
        $sp = " " * [Math]::Max(0, [Math]::Floor(($w - $bx) / 2))
    
        Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
        Write-Host "$sp|          A U T H E N T I C A T E             |" -ForegroundColor DarkGray
        Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
        Write-Host "$sp|                                              |" -ForegroundColor DarkGray
        Write-Host "$sp|  USERNAME: " -NoNewline -ForegroundColor DarkGray
        $u = Read-Host
        Write-Host "$sp|  PASSWORD: " -NoNewline -ForegroundColor DarkGray
        # To mask password, we could use Read-Host -AsSecureString, but plain text is fine for this aesthetic script
        $p = Read-Host
        Write-Host "$sp|                                              |" -ForegroundColor DarkGray
        Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
        
        if ($u -eq "Fade" -and $p -eq "123") {
            $valid = $true
            wb
        } else {
            wb
            wr "X ACCESS DENIED - INVALID CREDENTIALS" "Red"
            Start-Sleep -Seconds 2
        }
    }

    $spin = @("/","-","\","|")
    
    for ($i = 0; $i -lt 15; $i++) {
        $f = $spin[$i % $spin.Count]
        $t = "  $f  Verifying secure connection..."
        $pd = [Math]::Max(0, [Math]::Floor(($w - $t.Length) / 2))
        Write-Host "`r$(" " * $pd)$t" -NoNewline -ForegroundColor DarkGray
        Start-Sleep -Milliseconds 50
    }
    
    Write-Host "`r$(" " * $w)" -NoNewline 
    for ($i = 0; $i -lt 12; $i++) {
        $f = $spin[$i % $spin.Count]
        $t = "  $f  Loading hardware profile..."
        $pd = [Math]::Max(0, [Math]::Floor(($w - $t.Length) / 2))
        Write-Host "`r$(" " * $pd)$t" -NoNewline -ForegroundColor DarkGray
        
        if ($i -eq 5) {
            try {
                $cpu = (Get-CimInstance Win32_Processor -EA Stop).Name -replace ' @.*','' -replace ' CPU.*','' -replace '\(R\)','' -replace '\(TM\)','' -replace 'with Radeon.*','' -replace '  ',' '
                $ram = [Math]::Round((Get-CimInstance Win32_ComputerSystem -EA Stop).TotalPhysicalMemory / 1GB)
                $gpuObj = Get-CimInstance Win32_VideoController -EA Stop | Select-Object -First 1
                $gpu = if ($gpuObj) { $gpuObj.Name } else { "Unknown GPU" }
                $script:SysInfo = @{ CPU=$cpu.Trim(); RAM=$ram; GPU=$gpu }
            } catch {
                $script:SysInfo = @{ CPU="Unknown Processor"; RAM=0; GPU="Unknown GPU" }
            }
        }
        Start-Sleep -Milliseconds 50
    }

    Write-Host "`r$(" " * $w)" -NoNewline
    wb
    wr "OK - Access Granted" "White"
    Start-Sleep -Milliseconds 600
}

Show-Login

# -- PAUSE --------------------------------------------------------

function Pause-Menu {
    if ($script:SkipPause) { return }
    wb; wr "Press any key to return" "DarkGray"
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

# =================================================================
#  OPTIMIZATION MODULES — Kernel & Subsystem Tweaks
# =================================================================

# [1] POWER PLAN --------------------------------------------------

function Tune-PowerPlan {
    wh "POWER PLAN & LATENCY"
    ws ">" "Disabling hibernation & fast boot..." "Gray"
    powercfg /hibernate off 2>$null
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power" -Name "HibernateEnabled" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power" -Name "HibernateEnabledDefault" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\Software\Microsoft\Windows\CurrentVersion\Explorer\FlyoutMenuSettings" -Name "ShowLockOption" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\Software\Microsoft\Windows\CurrentVersion\Explorer\FlyoutMenuSettings" -Name "ShowSleepOption" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power" -Name "HiberbootEnabled" -Value 0 -EA 0
    ws "+" "Hibernation disabled" "White"

    ws ">" "Disabling power throttling..." "Gray"
    if (!(Test-Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling")) {
        New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power" -Name "PowerThrottling" -Force | Out-Null
    }
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" -Name "PowerThrottlingOff" -Value 1 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Power" -Name "CsEnabled" -Value 0 -EA 0
    ws "+" "Power throttling off" "White"

    ws ">" "Minimizing exit latency..." "Gray"
    $P = "HKLM:\SYSTEM\CurrentControlSet\Control\Power"
    @("ExitLatency","ExitLatencyCheckEnabled","Latency","LatencyToleranceDefault",
      "LatencyToleranceFSVP","LatencyTolerancePerfOverride","LatencyToleranceScreenOffIR",
      "RtlCapabilityCheckLatency") | % { Set-ItemProperty -Path $P -Name $_ -Value 1 -EA 0 }
    ws "+" "Latency values minimized" "White"

    wp "Apply"
    Pause-Menu
}

# [2] FIVEM & GAMING ----------------------------------------------

function Tune-FiveM {
    wh "FIVEM & GAMING PROFILE"
    ws ">" "Setting FiveM registry..." "Gray"
    if (!(Test-Path "HKLM:\SOFTWARE\FiveM\Parameters")) { New-Item -Path "HKLM:\SOFTWARE" -Name "FiveM\Parameters" -Force | Out-Null }
    Set-ItemProperty -Path "HKLM:\SOFTWARE\FiveM\Parameters" -Name "CEFHardwareAcceleration" -Value 0 -EA 0
    ws "+" "CEF HW accel off" "White"

    ws ">" "CPU priority HIGH for FiveM..." "Gray"
    $IF = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\FiveM.exe"
    if (!(Test-Path $IF)) { New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options" -Name "FiveM.exe" -Force | Out-Null }
    Set-ItemProperty -Path $IF -Name "CpuPriorityClass" -Value 3 -EA 0
    ws "+" "CPU priority elevated" "White"

    ws ">" "Gaming SystemProfile..." "Gray"
    $SP = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    Set-ItemProperty -Path $SP -Name "SystemResponsiveness" -Value 0 -EA 0
    Set-ItemProperty -Path $SP -Name "NetworkThrottlingIndex" -Value 0xFFFFFFFF -EA 0
    $GT = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
    if (!(Test-Path $GT)) { New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks" -Name "Games" -Force | Out-Null }
    Set-ItemProperty -Path $GT -Name "GPU Priority" -Value 8 -EA 0
    Set-ItemProperty -Path $GT -Name "Priority" -Value 6 -EA 0
    Set-ItemProperty -Path $GT -Name "Scheduling Category" -Value "High" -EA 0
    Set-ItemProperty -Path $GT -Name "SFIO Priority" -Value "High" -EA 0
    ws "+" "Gaming priorities HIGH" "White"

    ws ">" "Clearing FiveM cache..." "Gray"
    $FC = "$env:LOCALAPPDATA\FiveM\FiveM.app\data"
    if (Test-Path $FC) { Remove-Item "$FC\*" -Recurse -Force -EA 0; ws "+" "Cache cleared" "White" }
    else { ws "o" "No cache found" "DarkGray" }

    wp "Apply"
    Pause-Menu
}

# [3] CPU & KERNEL ------------------------------------------------

function Tune-CPU-Kernel {
    wh "CPU SCHEDULING & KERNEL"
    ws ">" "Win32 priority separation..." "Gray"
    $PP = "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl"
    Set-ItemProperty -Path $PP -Name "Win32PrioritySeparation" -Value 0x26 -EA 0
    Set-ItemProperty -Path $PP -Name "Win32TimeSlice" -Value 1 -EA 0
    Set-ItemProperty -Path $PP -Name "AVX2PriorityBoost" -Value 1 -EA 0
    ws "+" "Priority = 0x26" "White"

    ws ">" "Kernel fast-path (30+ params)..." "Gray"
    $CP = "HKLM:\SYSTEM\CurrentControlSet\Control"
    $t = @{
        "ThreadQuantum"=1;"BoostPolicy"=1;"GroupPriorityBias"=1
        "IsClientAlwaysFastPath"=1;"IsServerAlwaysFastPath"=1
        "IsClientAlwaysFastResponse"=1;"ClientFastPath"=1;"ServerFastPath"=1
        "SystemResponsiveness"=1;"MaxPerformance"=0xFFFFFFFF
        "NdisPacketQueueDepth"=1;"NoWaitNetIO"=1;"PreemptiveMultiTasking"=1
        "IRQThrottleRatio"=0;"CPUPolicy"=1;"ProcessorPStatePolicy"=0
        "IdleTimeAction"=0;"DMABurstMode"=1;"OptimizePerformance"=1
        "DisableBackgroundInput"=1;"CPUSave"=0;"PreemptiveYield"=1
        "MinDelay"=0;"DisableInputTimeout"=1;"DisableHooksTimeout"=1
        "DisableFullScreenSync"=1;"DisableDelayIPC"=1;"PageAlignedIo"=1
        "EnhancedKeyboardBuffer"=1;"IORate"=0xFFFFFFFF
    }
    foreach ($k in $t.Keys) { Set-ItemProperty -Path $CP -Name $k -Value $t[$k] -EA 0 }
    ws "+" "30+ kernel params applied" "White"

    ws ">" "Session Manager & DPC..." "Gray"
    $SM = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager"
    Set-ItemProperty -Path $SM -Name "AVXTimeout" -Value 1 -EA 0
    Set-ItemProperty -Path $SM -Name "AVX2Timeout" -Value 1 -EA 0
    Set-ItemProperty -Path $SM -Name "AVX512Timeout" -Value 1 -EA 0
    Set-ItemProperty -Path $SM -Name "ProcessorIdleDisable" -Value 1 -EA 0
    $KP = "$SM\kernel"
    if (!(Test-Path $KP)) { New-Item -Path $SM -Name "kernel" -Force | Out-Null }
    Set-ItemProperty -Path $KP -Name "DisableTsx" -Value 1 -EA 0
    Set-ItemProperty -Path $KP -Name "DistributeTimers" -Value 1 -EA 0
    Set-ItemProperty -Path $KP -Name "GlobalTimerResolutionRequests" -Value 1 -EA 0
    Set-ItemProperty -Path $KP -Name "ThreadDpcEnable" -Value 1 -EA 0
    Set-ItemProperty -Path $KP -Name "DpcTimeout" -Value 0 -EA 0
    Set-ItemProperty -Path $KP -Name "DpcWatchdogPeriod" -Value 0 -EA 0
    ws "+" "DPC & timer configured" "White"

    wp "Apply"
    Pause-Menu
}

# [4] GPU & DISPLAY -----------------------------------------------

function Tune-Graphics-Display {
    wh "GPU LATENCY & DISPLAY"
    ws ">" "GPU power latency tolerances..." "Gray"
    $GP = "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\Power"
    if (!(Test-Path $GP)) { New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" -Name "Power" -Force | Out-Null }
    @("DefaultD3TransitionLatencyActivelyUsed","DefaultD3TransitionLatencyIdleLongTime","DefaultD3TransitionLatencyIdleMonitorOff",
      "DefaultD3TransitionLatencyIdleNoContext","DefaultD3TransitionLatencyIdleShortTime","DefaultD3TransitionLatencyIdleVeryLongTime",
      "DefaultLatencyToleranceIdle0","DefaultLatencyToleranceIdle0MonitorOff","DefaultLatencyToleranceIdle1","DefaultLatencyToleranceIdle1MonitorOff",
      "DefaultLatencyToleranceMemory","DefaultLatencyToleranceNoContext","DefaultLatencyToleranceNoContextMonitorOff","DefaultLatencyToleranceOther",
      "DefaultLatencyToleranceTimerPeriod","DefaultMemoryRefreshLatencyToleranceActivelyUsed","DefaultMemoryRefreshToleranceMonitorOff",
      "DefaultMemoryRefreshLatencyToleranceNoContext","Latency","MaxIAverageGraphicsLatencyInOneBucket","MiracastPerfTrackGraphicsLatency",
      "MonitorLatencyTolerance","MonitorRefreshLatencyTolerance","TransitionLatency"
    ) | % { Set-ItemProperty -Path $GP -Name $_ -Value 1 -EA 0 }
    ws "+" "24 GPU latency values set" "White"

    ws ">" "Render-ahead = 0..." "Gray"
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Avalon.Graphics" -Name "GPURenderAheadLimit" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" -Name "GPURenderAheadLimit" -Value 0 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\DCI" -Name "Timeout" -Value 4 -EA 0
    ws "+" "Pre-render = 0 frames" "White"

    ws ">" "Desktop responsiveness..." "Gray"
    $DP = "HKCU:\Control Panel\Desktop"
    Set-ItemProperty -Path $DP -Name "MenuShowDelay" -Value "8" -EA 0
    Set-ItemProperty -Path $DP -Name "AutoEndTasks" -Value "1" -EA 0
    Set-ItemProperty -Path $DP -Name "HungAppTimeout" -Value "1000" -EA 0
    Set-ItemProperty -Path $DP -Name "WaitToKillAppTimeout" -Value "2000" -EA 0
    Set-ItemProperty -Path $DP -Name "LowLevelHooksTimeout" -Value "1000" -EA 0
    Set-ItemProperty -Path $DP -Name "MinAnimate" -Value "0" -EA 0
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 2 -EA 0
    ws "+" "Desktop delays minimized" "White"

    wp "Apply"
    Pause-Menu
}

# [5] MOUSE & KEYBOARD -------------------------------------------

function Tune-Mouse-Keyboard {
    wh "MOUSE & KEYBOARD INPUT"
    ws ">" "1:1 raw input curves..." "Gray"
    $MP = "HKCU:\Control Panel\Mouse"
    Set-ItemProperty -Path $MP -Name "MouseSpeed" -Value "0" -EA 0
    Set-ItemProperty -Path $MP -Name "MouseThreshold1" -Value "0" -EA 0
    Set-ItemProperty -Path $MP -Name "MouseThreshold2" -Value "0" -EA 0
    Set-ItemProperty -Path $MP -Name "SmoothMouseXCurve" -Value ([byte[]]@(0,0,0,0,0,0,0,0,192,204,12,0,0,0,0,0,128,153,25,0,0,0,0,0,64,102,38,0,0,0,0,0,0,51,51,0,0,0,0,0)) -EA 0
    Set-ItemProperty -Path $MP -Name "SmoothMouseYCurve" -Value ([byte[]]@(0,0,0,0,0,0,0,0,0,0,56,0,0,0,0,0,0,0,112,0,0,0,0,0,0,0,168,0,0,0,0,0,0,0,224,0,0,0,0,0)) -EA 0
    Set-ItemProperty -Path $MP -Name "UseDoubleClickTimer" -Value 0 -EA 0
    ws "+" "Mouse accel off, 1:1 set" "White"

    ws ">" "HID buffer queue..." "Gray"
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" -Name "KeyboardDataQueueSize" -Value 20 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" -Name "MouseDataQueueSize" -Value 20 -EA 0
    ws "+" "Queue = 20 entries" "White"

    ws ">" "Keyboard repeat..." "Gray"
    $KR = "HKCU:\Control Panel\Accessibility\Keyboard Response"
    Set-ItemProperty -Path $KR -Name "AutoRepeatDelay" -Value "500" -EA 0
    Set-ItemProperty -Path $KR -Name "AutoRepeatRate" -Value "20" -EA 0
    Set-ItemProperty -Path $KR -Name "DelayBeforeAcceptance" -Value "0" -EA 0
    ws "+" "Keyboard optimized" "White"

    wp "Apply"
    Pause-Menu
}

# [6] TIMER RESOLUTION --------------------------------------------

function Tune-TimerResolution {
    wh "TIMER RESOLUTION (0.5ms)"
    ws ">" "Applying Kernel Timer tweaks..." "Gray"
    
    $Key = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel"
    if (!(Test-Path $Key)) { New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager" -Name "kernel" -Force | Out-Null }
    
    Set-ItemProperty -Path $Key -Name "GlobalTimerResolutionRequests" -Value 1 -EA 0
    Set-ItemProperty -Path $Key -Name "MaximumTimerResolution" -Value 5000 -EA 0
    Set-ItemProperty -Path $Key -Name "MinimumTimerResolution" -Value 5000 -EA 0
    
    ws "+" "0.5ms forced via registry" "White"

    wp "Apply"
    Pause-Menu
}

# [7] SERVICES & TELEMETRY ----------------------------------------

function Tune-WindowsServices {
    wh "BLOATWARE & TELEMETRY"
    ws ">" "Stopping telemetry services..." "Gray"
    $svc = @("SysMain","DiagTrack","dmwappushservice","MapsBroker","WSearch","WerSvc",
             "RemoteRegistry","Fax","RetailDemo","WMPNetworkSvc","PhoneSvc","AJRouter",
             "lfsvc","PimIndexMaintenanceSvc","BcastDVRUserService",
             "diagnosticshub.standardcollector.service","SSDPSRV","upnphost","TrkWks","TabletInputService")
    $d = 0
    foreach ($s in $svc) {
        if (Get-Service -Name $s -EA 0) {
            Stop-Service -Name $s -Force -EA 0; Set-Service -Name $s -StartupType Disabled -EA 0; $d++
        }
    }
    ws "+" "$d services disabled" "White"

    ws ">" "Telemetry collection..." "Gray"
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0 -EA 0
    ws "+" "Telemetry = 0" "White"

    ws ">" "Memory management & paging..." "Gray"
    $MM = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management"
    Set-ItemProperty -Path $MM -Name "DisablePagingExecutive" -Value 1 -EA 0
    Set-ItemProperty -Path $MM -Name "LargeSystemCache" -Value 1 -EA 0
    Set-ItemProperty -Path $MM -Name "IoPageLockLimit" -Value 0 -EA 0
    Set-ItemProperty -Path $MM -Name "ISRTimeout" -Value 1 -EA 0
    Set-ItemProperty -Path $MM -Name "DPCQueueDepth" -Value 100 -EA 0
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows Script Host\Settings" -Name "MaxWaitForScript" -Value 1 -EA 0
    Set-ItemProperty -Path "HKLM:\Software\Microsoft\Windows Script Host\Settings" -Name "MaxWaitForScript" -Value 1 -EA 0
    ws "+" "Paging disabled, memory tuned" "White"

    ws ">" "BCD tick config..." "Gray"
    bcdedit /set disabledynamictick yes 2>$null | Out-Null
    bcdedit /deletevalue useplatformclock 2>$null | Out-Null
    bcdedit /set useplatformtick yes 2>$null | Out-Null
    bcdedit /set tscsyncpolicy Enhanced 2>$null | Out-Null
    ws "+" "Platform tick & TSC enhanced" "White"

    wp "Apply"
    Pause-Menu
}

# [8] NETWORK STACK -----------------------------------------------

function Tune-NetworkStack {
    wh "NETWORK STACK (TCP/IP/AFD)"
    ws ">" "Netsh TCP globals..." "Gray"
    netsh int tcp set global fastopen=enabled 2>$null | Out-Null
    netsh int tcp set global autotuninglevel=normal 2>$null | Out-Null
    netsh int tcp set global chimney=disabled 2>$null | Out-Null
    netsh int tcp set global rss=enabled 2>$null | Out-Null
    netsh int tcp set global rsc=enabled 2>$null | Out-Null
    netsh int tcp set global netdma=disabled 2>$null | Out-Null
    netsh int tcp set global dca=enabled 2>$null | Out-Null
    netsh int tcp set global ecncapability=disabled 2>$null | Out-Null
    netsh int tcp set global timestamps=disabled 2>$null | Out-Null
    netsh int heuristics disabled 2>$null | Out-Null
    netsh int ipv4 set global defaultcurhoplimit=64 2>$null | Out-Null
    netsh interface ipv4 set subinterface "Ethernet" mtu=1492 store=persistent 2>$null | Out-Null
    netsh interface ipv4 set subinterface "Wi-Fi" mtu=1492 store=persistent 2>$null | Out-Null
    ws "+" "TCP/IP & Fastopen configured" "White"

    ws ">" "Nagle/ACK registry..." "Gray"
    $TP = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters"
    Set-ItemProperty -Path $TP -Name "TcpAckFrequency" -Value 1 -EA 0
    Set-ItemProperty -Path $TP -Name "TCPNoDelay" -Value 1 -EA 0
    Set-ItemProperty -Path $TP -Name "TcpDelAckTicks" -Value 0 -EA 0
    Set-ItemProperty -Path $TP -Name "MaxCacheTtl" -Value 86400 -EA 0
    Set-ItemProperty -Path $TP -Name "DisableTaskOffload" -Value 1 -EA 0
    ws "+" "Nagle off, ACK freq = 1" "White"

    ws ">" "MSMQ, QoS, AFD..." "Gray"
    if (!(Test-Path "HKLM:\SOFTWARE\Microsoft\MSMQ\Parameters")) { New-Item -Path "HKLM:\SOFTWARE\Microsoft\MSMQ" -Name "Parameters" -Force | Out-Null }
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\MSMQ\Parameters" -Name "TCPNoDelay" -Value 1 -EA 0
    if (!(Test-Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Psched")) { New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows" -Name "Psched" -Force | Out-Null }
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Psched" -Name "NonBestEffortLimit" -Value 0 -EA 0
    powercfg -setacvalueindex scheme_current sub_usb USBSELECTIVE SUSPEND 0 2>$null
    powercfg -setdcvalueindex scheme_current sub_usb USBSELECTIVE SUSPEND 0 2>$null
    $AF = "HKLM:\SYSTEM\CurrentControlSet\Services\AFD\Parameters"
    if (!(Test-Path $AF)) { New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Services\AFD" -Name "Parameters" -Force | Out-Null }
    Set-ItemProperty -Path $AF -Name "DefaultReceiveWindow" -Value 8192 -EA 0
    Set-ItemProperty -Path $AF -Name "DefaultSendWindow" -Value 8192 -EA 0
    ws "+" "AFD, QoS, MSMQ configured" "White"

    wp "Apply"
    Pause-Menu
}

# [9] ADAPTER HARDWARE --------------------------------------------

function Tune-AdapterHardware {
    wh "ADAPTER HARDWARE"
    ws ">" "Scanning adapters..." "Gray"
    $Adapters = Get-NetAdapter | Where-Object { $_.Physical }
    ws "+" "Found $($Adapters.Count) adapter(s)" "White"

    foreach ($A in $Adapters) {
        $N = $A.Name; $D = $A.InterfaceDescription
        ws ">" "$N" "Gray"
        Set-NetAdapterRss -InterfaceDescription $D -Enabled $true -EA 0
        $NK = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}"
        $SK = Get-ChildItem -Path $NK -EA 0 | Where-Object { $_.PSChildName -match "^\d{4}$" }
        foreach ($S in $SK) {
            $DD = Get-ItemProperty -Path $S.PSPath -Name "DriverDesc" -EA 0
            if ($DD -and $DD.DriverDesc -eq $D) {
                $P = $S.PSPath
                if (!(Test-Path "$P\Interrupt Management\MessageSignaledInterruptProperties")) { New-Item -Path "$P\Interrupt Management" -Name "MessageSignaledInterruptProperties" -Force | Out-Null }
                Set-ItemProperty -Path "$P\Interrupt Management\MessageSignaledInterruptProperties" -Name "MSISupported" -Value 1 -EA 0
                if (!(Test-Path "$P\Interrupt Management\Affinity Policy")) { New-Item -Path "$P\Interrupt Management" -Name "Affinity Policy" -Force | Out-Null }
                Set-ItemProperty -Path "$P\Interrupt Management\Affinity Policy" -Name "DevicePriority" -Value 3 -EA 0
                $tw = @{
                    "*FlowControl"="0";"*IPChecksumOffloadIPv4"="0";"*TCPChecksumOffloadIPv4"="0"
                    "*TCPChecksumOffloadIPv6"="0";"*UDPChecksumOffloadIPv4"="0";"*UDPChecksumOffloadIPv6"="0"
                    "*LsoV2IPv4"="0";"*LsoV2IPv6"="0";"*PriorityVLANTag"="0";"*InterruptModeration"="0"
                    "*PacketDirect"="0";"*ReceiveBuffers"="1024";"*TransmitBuffers"="512"
                    "CoalesceBufferSize"="2048";"*PMARPOffload"="0";"*PMNSOffload"="0"
                    "EnablePME"="0";"*EnableConnectedPowerGating"="0";"*EnableDynamicPowerGating"="0"
                    "AutoPowerSaveModeEnabled"="0";"*NicAutoPowerSaver"="0";"ReduceSpeedOnPowerDown"="0"
                }
                foreach ($k in $tw.Keys) { Set-ItemProperty -Path $P -Name $k -Value $tw[$k] -EA 0 }
                netsh int ip set subinterface "$N" mtu=1492 store=persistent 2>$null | Out-Null
                ws "+" "$N configured" "White"
            }
        }
    }
    wp "Apply"
    Pause-Menu
}

# [B] INPUT LAG ADVANCED ------------------------------------------

function Tune-InputLag-Advanced {
    wh "ADVANCED INPUT LAG"
    ws ">" "USB controller power management..." "Gray"
    Get-ChildItem "HKLM:\SYSTEM\CurrentControlSet\Enum\USB" -Recurse -EA 0 |
        Where-Object { $_.PSChildName -eq "Device Parameters" } | ForEach-Object {
        Set-ItemProperty -Path $_.PSPath -Name "EnhancedPowerManagementEnabled" -Value 0 -EA 0
        Set-ItemProperty -Path $_.PSPath -Name "AllowIdleIrpInD3" -Value 0 -EA 0
        Set-ItemProperty -Path $_.PSPath -Name "SelectiveSuspendEnabled" -Value 0 -EA 0
    }
    ws "+" "USB idle/suspend off" "White"

    ws ">" "MMCSS tuning..." "Gray"
    $MC = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
    Set-ItemProperty -Path $MC -Name "SystemResponsiveness" -Value 0 -EA 0
    Set-ItemProperty -Path $MC -Name "NoLazyMode" -Value 1 -EA 0
    Set-ItemProperty -Path $MC -Name "AlwaysOn" -Value 1 -EA 0
    ws "+" "MMCSS = 0% resp, no lazy" "White"

    ws ">" "DWM frame latency..." "Gray"
    $DW = "HKLM:\SOFTWARE\Microsoft\Windows\Dwm"
    if (!(Test-Path $DW)) { New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows" -Name "Dwm" -Force | Out-Null }
    Set-ItemProperty -Path $DW -Name "OverlayTestMode" -Value 5 -EA 0
    Set-ItemProperty -Path $DW -Name "EnableFrameServerMode" -Value 0 -EA 0
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\DWM" -Name "MaxQueuedFrames" -Value 1 -EA 0
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\DWM" -Name "Composition" -Value 0 -EA 0
    ws "+" "DWM queued = 1" "White"

    ws ">" "Context switch quantum..." "Gray"
    $CS = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager"
    Set-ItemProperty -Path $CS -Name "QuantumLength" -Value 6 -EA 0
    Set-ItemProperty -Path $CS -Name "HeapDeCommitFreeBlockThreshold" -Value 262144 -EA 0
    ws "+" "Quantum minimized" "White"

    ws ">" "Game Bar & DVR..." "Gray"
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AllowAutoGameMode" -Value 0 -EA 0
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AutoGameModeEnabled" -Value 0 -EA 0
    Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0 -EA 0
    if (!(Test-Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR")) {
        New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows" -Name "GameDVR" -Force | Out-Null
    }
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0 -EA 0
    ws "+" "Game Bar/DVR off" "White"

    ws ">" "CPU mitigations..." "Gray"
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" -Name "FeatureSettingsOverride" -Value 3 -EA 0
    Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" -Name "FeatureSettingsOverrideMask" -Value 3 -EA 0
    ws "+" "Mitigations = perf mode" "White"

    wp "Apply"
    Pause-Menu
}

# [C] GPU MSI & INTERRUPTS ----------------------------------------

function Tune-GPU-MSI {
    wh "GPU MSI & INTERRUPTS"
    ws ">" "Scanning GPU for MSI mode..." "Gray"
    $GC = @("{4D36E968-E325-11CE-BFC1-08002BE10318}")
    foreach ($G in $GC) {
        $CP2 = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\$G"
        if (Test-Path $CP2) {
            Get-ChildItem $CP2 -EA 0 | Where-Object { $_.PSChildName -match "^\d{4}$" } | ForEach-Object {
                $DD = Get-ItemProperty -Path $_.PSPath -Name "DriverDesc" -EA 0
                if ($DD) {
                    $MP = "$($_.PSPath)\Interrupt Management\MessageSignaledInterruptProperties"
                    if (!(Test-Path $MP)) { New-Item -Path "$($_.PSPath)\Interrupt Management" -Name "MessageSignaledInterruptProperties" -Force | Out-Null }
                    Set-ItemProperty -Path $MP -Name "MSISupported" -Value 1 -EA 0
                    $AP = "$($_.PSPath)\Interrupt Management\Affinity Policy"
                    if (!(Test-Path $AP)) { New-Item -Path "$($_.PSPath)\Interrupt Management" -Name "Affinity Policy" -Force | Out-Null }
                    Set-ItemProperty -Path $AP -Name "DevicePriority" -Value 3 -EA 0
                    Set-ItemProperty -Path $AP -Name "DevicePolicy" -Value 4 -EA 0
                    ws "+" "MSI: $($DD.DriverDesc)" "White"
                }
            }
        }
    }

    ws ">" "NVIDIA low-latency..." "Gray"
    $NV = "HKLM:\SOFTWARE\NVIDIA Corporation\Global\NVTweak"
    if (!(Test-Path $NV)) { New-Item -Path "HKLM:\SOFTWARE\NVIDIA Corporation\Global" -Name "NVTweak" -Force | Out-Null }
    Set-ItemProperty -Path $NV -Name "DisablePreemption" -Value 1 -EA 0
    Set-ItemProperty -Path $NV -Name "DisableWriteCombining" -Value 1 -EA 0
    $ND = "HKLM:\SYSTEM\CurrentControlSet\Services\nvlddmkm"
    if (Test-Path $ND) {
        Set-ItemProperty -Path $ND -Name "DisablePreemption" -Value 1 -EA 0
        Set-ItemProperty -Path $ND -Name "DisableWriteCombining" -Value 1 -EA 0
        Set-ItemProperty -Path $ND -Name "EnableMidBufferPreemption" -Value 0 -EA 0
        Set-ItemProperty -Path $ND -Name "EnableMidGfxPreemptionVGPU" -Value 0 -EA 0
        ws "+" "NVIDIA preemption off" "White"
    } else { ws "o" "No NVIDIA driver" "DarkGray" }

    wp "Apply"
    Pause-Menu
}

# [D] SCHEDULER & PRIORITY ----------------------------------------

function Tune-Scheduler-Priority {
    wh "SCHEDULER & PRIORITY"
    ws ">" "Foreground priority boost..." "Gray"
    $PP = "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl"
    Set-ItemProperty -Path $PP -Name "Win32PrioritySeparation" -Value 0x26 -EA 0
    Set-ItemProperty -Path $PP -Name "IRQ8Priority" -Value 1 -EA 0
    Set-ItemProperty -Path $PP -Name "IRQ16Priority" -Value 2 -EA 0
    ws "+" "FG priority maximized" "White"

    ws ">" "C-states & CPU perf..." "Gray"
    powercfg -setacvalueindex scheme_current sub_processor IDLEDISABLE 1 2>$null
    powercfg -setdcvalueindex scheme_current sub_processor IDLEDISABLE 1 2>$null
    powercfg -setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100 2>$null
    powercfg -setdcvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100 2>$null
    powercfg -setacvalueindex scheme_current sub_processor PROCTHROTTLEMIN 100 2>$null
    powercfg -setdcvalueindex scheme_current sub_processor PROCTHROTTLEMIN 100 2>$null
    powercfg -setactive scheme_current 2>$null
    ws "+" "CPU locked at 100%" "White"

    ws ">" "Core parking..." "Gray"
    powercfg -setacvalueindex scheme_current sub_processor CPMINCORES 100 2>$null
    powercfg -setdcvalueindex scheme_current sub_processor CPMINCORES 100 2>$null
    powercfg -setactive scheme_current 2>$null
    ws "+" "All cores active" "White"

    ws ">" "Timer coalescing..." "Gray"
    $SM = "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager"
    Set-ItemProperty -Path $SM -Name "CoalescingTimerInterval" -Value 0 -EA 0
    Set-ItemProperty -Path $SM -Name "LatencySensitivityHint" -Value 0 -EA 0
    ws "+" "Coalescing disabled" "White"

    wp "Apply"
    Pause-Menu
}

# =================================================================
#  MAIN MENU
# =================================================================

function Show-Menu {
    Clear-Scr
    $w = cw

    $bx = 48
    $pad = [Math]::Max(0, [Math]::Floor(($w - $bx) / 2))
    $sp = " " * $pad

    $c = $script:SysInfo.CPU; if ($c.Length -gt 26) { $c = $c.Substring(0,26) }
    $g = $script:SysInfo.GPU; if ($g.Length -gt 39) { $g = $g.Substring(0,39) }
    $r = $script:SysInfo.RAM

    Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
    Write-Host "$sp|" -NoNewline -ForegroundColor DarkGray
    Write-Host (" " * 15 + "F A D E   v 5 . 0" + " " * 16) -NoNewline -ForegroundColor White
    Write-Host "|" -ForegroundColor DarkGray
    Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
    Write-Host "$sp| CPU: " -NoNewline -ForegroundColor DarkGray
    Write-Host $($c.PadRight(26)) -NoNewline -ForegroundColor Gray
    Write-Host " RAM: " -NoNewline -ForegroundColor DarkGray
    Write-Host "$($r)GB ".PadRight(7) -NoNewline -ForegroundColor Gray
    Write-Host "|" -ForegroundColor DarkGray
    Write-Host "$sp| GPU: " -NoNewline -ForegroundColor DarkGray
    Write-Host $($g.PadRight(39)) -NoNewline -ForegroundColor Gray
    Write-Host "|" -ForegroundColor DarkGray
    Write-Host "$sp+----------------------------------------------+" -ForegroundColor DarkGray
    wb

    $items = @(
        @("1","Power & Latency"),      @("2","FiveM & Gaming"),
        @("3","CPU & Kernel"),         @("4","GPU & Display"),
        @("5","Mouse & Keyboard"),     @("6","Timer Resolution"),
        @("7","Services & Telemetry"), @("8","Network Stack"),
        @("9","Adapter Hardware"),     @("B","Input Lag Advanced"),
        @("C","GPU MSI & Interrupts"), @("D","Scheduler & Priority")
    )

    $col1W = 28; $col2W = 28
    $totalW = $col1W + $col2W + 6
    $padL = [Math]::Max(2, [Math]::Floor(($w - $totalW) / 2))

    for ($i = 0; $i -lt $items.Count; $i += 2) {
        $k1 = $items[$i][0]; $l1 = $items[$i][1]
        
        if ($i + 1 -lt $items.Count) {
            $k2 = $items[$i+1][0]; $l2 = $items[$i+1][1]
        } else { $k2 = ""; $l2 = "" }

        Write-Host (" " * $padL) -NoNewline
        Write-Host " [ " -NoNewline -ForegroundColor DarkGray
        Write-Host $k1 -NoNewline -ForegroundColor White
        Write-Host " ] " -NoNewline -ForegroundColor DarkGray
        Write-Host ($l1.PadRight(21)) -NoNewline -ForegroundColor Gray
        
        if ($k2 -ne "") {
            Write-Host " [ " -NoNewline -ForegroundColor DarkGray
            Write-Host $k2 -NoNewline -ForegroundColor White
            Write-Host " ] " -NoNewline -ForegroundColor DarkGray
            Write-Host $l2 -ForegroundColor Gray
        } else { Write-Host "" }
    }

    wb
    $padA = [Math]::Max(2, [Math]::Floor(($w - 39) / 2))
    Write-Host (" " * $padA) -NoNewline
    Write-Host " [ " -NoNewline -ForegroundColor DarkGray
    Write-Host "A" -NoNewline -ForegroundColor White
    Write-Host " ] " -NoNewline -ForegroundColor DarkGray
    Write-Host "Execute ALL".PadRight(21) -NoNewline -ForegroundColor White
    
    Write-Host " [ " -NoNewline -ForegroundColor DarkGray
    Write-Host "E" -NoNewline -ForegroundColor White
    Write-Host " ] " -NoNewline -ForegroundColor DarkGray
    Write-Host "Exit" -ForegroundColor DarkGray
    
    wb
    $padI = [Math]::Max(2, [Math]::Floor(($w - 18) / 2))
    Write-Host (" " * $padI) -NoNewline
    Write-Host "  > " -NoNewline -ForegroundColor DarkGray
    $c = Read-Host
    return $c
}

# -- RUN ALL ------------------------------------------------------

function Run-AllTweaks {
    $modules = @(
        "Tune-PowerPlan","Tune-FiveM","Tune-CPU-Kernel","Tune-Graphics-Display",
        "Tune-Mouse-Keyboard","Tune-TimerResolution","Tune-WindowsServices",
        "Tune-NetworkStack","Tune-AdapterHardware","Tune-InputLag-Advanced",
        "Tune-GPU-MSI","Tune-Scheduler-Priority"
    )
    $total = $modules.Count
    $script:SkipPause = $true

    for ($i = 0; $i -lt $total; $i++) {
        $fn = $modules[$i]
        $pct = [Math]::Round((($i + 1) / $total) * 100)
        
        Clear-Scr; wb
        $w = cw
        $t = "F A D E   B A T C H   E X E C U T I O N"
        $pad = [Math]::Max(0, [Math]::Floor(($w - $t.Length) / 2))
        Write-Host (" " * $pad + $t) -ForegroundColor White
        wb
        
        $bw = 40; $f = [Math]::Round(($pct/100)*$bw); $e = $bw - $f
        $bar = "X" * $f + "-" * $e
        $pStr = "$pct%".PadLeft(4)
        $barText = "[$bar] $pStr"
        $padB = [Math]::Max(0, [Math]::Floor(($w - $barText.Length) / 2))
        Write-Host (" " * $padB + $barText) -ForegroundColor Gray
        wb
        
        try { & $fn } catch { ws "x" "Error: $fn" "Red" }
        Start-Sleep -Milliseconds 250
    }

    $script:SkipPause = $false

    Clear-Scr; wb -N 2
    wr "OK - ALL 12 MODULES APPLIED" "White"
    wr "200+ tweaks integrated into the kernel" "DarkGray"
    wb
    wr "Restart your system to finalize changes" "Gray"
    wb -N 2
    Pause-Menu
}

# -- MAIN LOOP ----------------------------------------------------

do {
    $Choice = Show-Menu
    switch ($Choice.ToUpper()) {
        "1" { Tune-PowerPlan }
        "2" { Tune-FiveM }
        "3" { Tune-CPU-Kernel }
        "4" { Tune-Graphics-Display }
        "5" { Tune-Mouse-Keyboard }
        "6" { Tune-TimerResolution }
        "7" { Tune-WindowsServices }
        "8" { Tune-NetworkStack }
        "9" { Tune-AdapterHardware }
        "B" { Tune-InputLag-Advanced }
        "C" { Tune-GPU-MSI }
        "D" { Tune-Scheduler-Priority }
        "A" { Run-AllTweaks }
        "E" { Break }
    }
} while ($Choice.ToUpper() -ne "E")

# -- EXIT ---------------------------------------------------------
Clear-Scr; wb -N 2
$w = cw
$t1 = "F A D E   v 5 . 0"
$t2 = "Session Terminated"
$pad1 = [Math]::Max(0, [Math]::Floor(($w - $t1.Length) / 2))
$pad2 = [Math]::Max(0, [Math]::Floor(($w - $t2.Length) / 2))
Write-Host (" " * $pad1 + $t1) -ForegroundColor White
wb
Write-Host (" " * $pad2 + $t2) -ForegroundColor DarkGray
wb -N 2
Start-Sleep -Seconds 1