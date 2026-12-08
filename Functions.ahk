#Requires AutoHotkey v2.0

MvWindowFullscreenR() {
    AccWin := WinGetTitle("A")
    Send("#+{Right}")
    Sleep(50)
    WinMaximize(AccWin)
    return
}

MvWindowFullscreenL() {
    AccWin := WinGetTitle("A")
    Send("#+{Left}")
    Sleep(50)
    WinMaximize(AccWin)
    return
}

AutoClick(*) {
    Click
}

; Gets the monitor of the active window
ActiveWindowMonitor() {
    hwnd := WinGetID("A")
    WinGetPos &x, &y, &w, &h, hwnd

    centerX := x + w // 2
    centerY := y + h // 2

    loop MonitorGetCount() {
        MonitorGet A_Index, &left, &top, &right, &bottom

        if (centerX >= left
            && centerX < right
            && centerY >= top
            && centerY < bottom)
            return A_Index
    }

    return 0
}

; Checks active window to see if it is a firefox window open to a certian tab on monitor 2
CheckFirefoxActive(ffTitle) {
    if (WinActive("ahk_exe firefox.exe") 
        && InStr(WinGetTitle("A"), ffTitle) 
        && ActiveWindowMonitor() = 2) {
            return 1
    }
    return 0
}

ShowKeybinds(*) {
    HelpText := "
    (
        Global Prefix: Caps Lock
        
        Toggle AutoClicker: g
        Move current window to left screen: e
        Move current window to right screen: r
        Fullscreen current window: f
        Open Task Manager: t
        Open Calculator: c
        
        Google Photos on Firefox:
            Delete selected photos: b
        
        Google Calendar on Firefox:
            Duplicate event under mouse: d

        Switch to previous virtual desktop: 1
        Switch to next virtual desktop: 2
    )"
    MsgBox(HelpText, "Bert's Keys Help")
}
