#Requires AutoHotkey v2.0
#Include C:\Users\aidan\Documents\AutoHotkey\Functions.ahk

; Disabling caps lock and enabling control of it
*CapsLock:: return
SetStoreCapsLockMode(false)

; Adding help popup to right click menu
A_TrayMenu.Insert("3&", "Show Keybinds", ShowKeybinds)

; Sending current window to left or right screen and maximizing
CapsLock & e::
{
    MvWindowFullscreenL()
}

CapsLock & r::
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
