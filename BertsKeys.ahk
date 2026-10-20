#Requires AutoHotkey v2.0
#Include C:\Users\aidan\Documents\AutoHotkey\Functions.ahk

; Disabling caps lock and enabling control of it
*CapsLock:: return
SetStoreCapsLockMode(false)

; Adding help popup to right click menu
A_TrayMenu.Insert("3&", "Show Keybinds", ShowKeybinds)

; Sending current window to left or right screen and maximizing
CapsLock & q::
{
    MvWindowFullscreenL()
}

CapsLock & w::
{
    MvWindowFullscreenR()
}

; Show and hide desktop
CapsLock & d::#d

; Open calculator
CapsLock & c::
{
    Run("CalculatorApp.exe")
}

; Open Task Manager
CapsLock & t::
{
    Run("taskmgr.exe")
}

; Fullscreen the active window
CapsLock & f::
{
    WinMaximize("A")
}

; Auto clicker
AutoClicking := false

CapsLock & g::
{
    global AutoClicking
    AutoClicking := !AutoClicking

    if AutoClicking
        SetTimer(AutoClick, 150)
    else
        SetTimer(AutoClick, 0)
}

; Toggle volume2scroll
Volume2ScrollMode := false

CapsLock & s::
{
    global Volume2ScrollMode
    Volume2ScrollMode := !Volume2ScrollMode
    TrayTip("Volume Wheel", Volume2ScrollMode ? "Scroll Mode ON" : "Scroll Mode OFF", "Mute")
}

; If scroll mode on remap volume to scroll wheel
#HotIf Volume2ScrollMode
Volume_Up:: Send("{WheelDown}")
Volume_Down:: Send("{WheelUp}")

; Allow access to volume control with a hotkey combo
CapsLock & Volume_Up:: Send("{Volume_Up}")
CapsLock & Volume_Down:: Send("{Volume_Down}")
#HotIf