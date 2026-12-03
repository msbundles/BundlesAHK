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

AutoClick(*)
{
    Click
}

ShowKeybinds(*) {
    HelpText := "
    (
        Global Prefix: Caps Lock
        
        Toggle AutoClicker: g
        Show/Hide Desktop: d
        Move current window to left screen: e
        Move current window to right screen: r
        Fullscreen current window: f
        Open Task Manager: t
        Open Calculator: c
        
        If Google Photos open on Main Screen in Firefox:
            Delete selected photos: b
        
        Move cursor to left monitor: 1
        Move cursor to right monitor: 2
        Switch to previous virtual desktop: 3
        Switch to next virtual desktop: 4
    )"
    MsgBox(HelpText, "Bert's Keys Help")
}