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
        Toggle Volume2Scroll: s
            Use prefix key to adjust volume while Volume2Scroll is active
        Toggle AutoClicker: g
        Toggle CapsLock: c
        Show/Hide Desktop: d
        Move current window to left screen: q
        Move current window to right screen: w
        Open Task Manager: t
    )"
    MsgBox(HelpText, "Bert's Keys Help")
}