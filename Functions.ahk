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
        Move to left virtual desktop: 1
        Move to right virtual desktop: 2
        Fullscreen current window: f
        Open Task Manager: t
        Open Calculator: c
    )"
    MsgBox(HelpText, "Bert's Keys Help")
}