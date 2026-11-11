#Requires AutoHotkey v2.0
#Include C:\Users\aidan\Documents\AutoHotkey\Functions.ahk

; Disabling caps lock
*CapsLock:: return

; Adding help popup to right click menu
A_TrayMenu.Insert("3&", "Show Keybinds", ShowKeybinds)

; Sending current window to left or right screen and maximizing
CapsLock & e:: MvWindowFullscreenL()
CapsLock & r:: MvWindowFullscreenR()

; Move cursor to monitor one or two
CapsLock & 1::
{
    MonitorGet(1, &left, &top, &right, &bottom)
    MouseMove((left + right) // 2, (top + bottom) // 2, 0)
}

CapsLock & 2::
{
    MonitorGet(2, &left, &top, &right, &bottom)
    MouseMove((left + right) // 2, (top + bottom) // 2, 0)
}

; Moving virtual desktops
CapsLock & 3:: Send("#^{Left}")
CapsLock & 4:: Send("#^{Right}")

; Show and hide desktop
CapsLock & d::#d

; Open calculator
CapsLock & c:: Run("calc.exe")

; Open Task Manager
CapsLock & t:: Run("taskmgr.exe")

; Fullscreen the active window
CapsLock & f:: WinMaximize("A")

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
