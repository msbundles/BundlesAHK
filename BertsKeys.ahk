#Requires AutoHotkey v2.0
#Include C:\Users\aidan\Documents\AutoHotkey\Functions.ahk

; Disabling caps lock
SetCapsLockState("AlwaysOff")

; All mouse move/click and pixel search coordinates will be based on the active screen
CoordMode("Mouse", "Screen")
CoordMode("Pixel", "Screen")

; Adding help popup to right click menu
A_TrayMenu.Insert("3&", "Show Keybinds", ShowKeybinds)

; Sending current window to left or right screen and maximizing
CapsLock & e:: MvWindowFullscreenL()
CapsLock & r:: MvWindowFullscreenR()

; Moving virtual desktops
CapsLock & 1:: Send("#^{Left}")
CapsLock & 2:: Send("#^{Right}")

; Open calculator
CapsLock & c:: Run("calc.exe")

; Easier alt tab
CapsLock & t:: Send("!{Tab}")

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


; If firefox is open with google photos focused
#HotIf CheckFirefoxActive("Google Photos — Mozilla Firefox")

CapsLock & b::
{
    ; Coords based on wide screen
    Click(3342, 135)
    Sleep(250)
    Click(1917, 822)
    Sleep(250)
    MouseMove(1723, 672) 
}

CapsLock & p::
{
    ; Coords based on wide screen
    Click(3371, 142)
    Sleep(250)
    Click(3316, 304)
    Sleep(250)
    MouseMove(1723, 672) 
}

#HotIf

; Hotkeys for gCalendar
#HotIf CheckFirefoxActive("Google Calendar")

; Duplicate gCalendar event under cursor
CapsLock & d::
{
    MouseGetPos(&initialX, &initialY)
    Click()
    Sleep(250)
    ImageSearch(&buttonX, &buttonY, initialX-800, initialY-200, initialX, initialY+200, "*20 C:\Users\aidan\Documents\AutoHotkey\GCalendarThreeDots.png")
    Click(buttonX, buttonY)
    Sleep(250)
    Click(buttonX, buttonY+90)
    MouseMove(1723, 672) 
}

#HotIf

; Hotkeys for Word
#HotIf WinActive('ahk_exe winword.exe')
; Easy insert citation from Zotero in msword
CapsLock & v::
{
    Click(262, 21)
    Sleep(300)
    MouseMove(1725, 671)
}
#HotIf
