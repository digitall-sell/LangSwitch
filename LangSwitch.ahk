#Requires AutoHotkey v2.0
#SingleInstance Off
Persistent(true)

; LangSwitch - convert typed / selected text between English and Persian layouts.
; Default shortcut: the physical key above Tab (SC029).
;   - If text is selected, only the selection is converted.
;   - If nothing is selected, the whole sentence typed since the last
;     Enter / Tab / arrow key / mouse click is converted.
;   - Pressing the shortcut again converts it back.
; Tray menu: Settings, Exit. Launching the program again while it is
; running shows the Settings window. Ctrl+Alt+Q quits.
; Requires AutoHotkey v2. Double-click this file to run it.
; Compile with Ahk2Exe to make an EXE.
;@Ahk2Exe-SetName LangSwitch
;@Ahk2Exe-SetDescription LangSwitch - English/Persian keyboard layout switcher
;@Ahk2Exe-SetVersion 1.0.0.0
;@Ahk2Exe-SetCompanyName Digitall Sell
;@Ahk2Exe-SetCopyright Copyright 2026 Digitall Sell
;@Ahk2Exe-SetMainIcon LangSwitch.ico

settingsDir := A_AppData . "\LangSwitch"
settingsFile := settingsDir . "\settings.ini"
signalFile := A_Temp . "\LangSwitch_ShowSettings.txt"
lockFile := A_Temp . "\LangSwitch.lock"
settingsOpen := false
defaultHotkey := "SC029"
currentHotkey := defaultHotkey
showInTray := true
startWithWindows := false
typed := ""
converting := false
settingsGui := ""
chkStartWindows := ""
chkShowTray := ""
hotkeyCtrl := ""
lblCurrentHotkey := ""

; If another instance is already running, ask it to show Settings and exit.
; A lock file with the first instance's PID is used, because
; #SingleInstance Force would kill the first instance before this code runs.
if (FileExist(lockFile)) {
    try existingPid := Trim(FileRead(lockFile))
    catch {
        existingPid := ""
    }
    if (existingPid != "" && ProcessExist(Integer(existingPid))) {
        try FileAppend("", signalFile)
        catch {
        }
        ExitApp()
    }
    try FileDelete(lockFile)
    catch {
    }
}
try FileAppend(DllCall("kernel32\GetCurrentProcessId", "UInt") . "", lockFile)
catch {
}
OnExit(DeleteLockFile)

DeleteLockFile(*) {
    global lockFile
    try FileDelete(lockFile)
    catch {
    }
}

LoadSettings()
SetupTrayMenu()
ApplyTraySetting()
ApplyStartWithWindows()

ih := InputHook("V", "{Enter}{Tab}{Esc}{Up}{Down}{Left}{Right}{Home}{End}{PgUp}{PgDn}{LButton}{RButton}")
ih.KeyOpt("{BackSpace}", "N")
ih.OnChar := OnCharFunc
ih.OnKeyDown := OnKeyDownFunc
ih.OnEnd := OnEndFunc
ih.Start()

RegisterConvertHotkey()
SetTimer(CheckSignalFile, 500)
OnMessage(0x404, TrayIconMessage)

; Typing / pasting / undoing by other means makes the tracked sentence stale.
~^c:: {
    global typed
    typed := ""
}
~^x:: {
    global typed
    typed := ""
}
~^v:: {
    global typed
    typed := ""
}
~^z:: {
    global typed
    typed := ""
}
~^a:: {
    global typed
    typed := ""
}

^!q:: {
    ExitApp()
}

LoadSettings() {
    global settingsFile, settingsDir, showInTray, startWithWindows, currentHotkey, defaultHotkey
    try DirCreate(settingsDir)
    catch {
    }
    try showInTray := IniRead(settingsFile, "Settings", "ShowInTray", "1") = "1"
    catch {
        showInTray := true
    }
    try startWithWindows := IniRead(settingsFile, "Settings", "StartWithWindows", "0") = "1"
    catch {
        startWithWindows := false
    }
    try currentHotkey := IniRead(settingsFile, "Settings", "Hotkey", defaultHotkey)
    catch {
        currentHotkey := defaultHotkey
    }
    if (currentHotkey = "")
        currentHotkey := defaultHotkey
    if (currentHotkey = Chr(96))
        currentHotkey := defaultHotkey
}

SaveSettings() {
    global settingsFile, showInTray, startWithWindows, currentHotkey
    try IniWrite(showInTray ? "1" : "0", settingsFile, "Settings", "ShowInTray")
    catch {
    }
    try IniWrite(startWithWindows ? "1" : "0", settingsFile, "Settings", "StartWithWindows")
    catch {
    }
    try IniWrite(currentHotkey, settingsFile, "Settings", "Hotkey")
    catch {
    }
}

ApplyTraySetting() {
    global showInTray
    A_IconHidden := !showInTray
}

ApplyStartWithWindows() {
    global startWithWindows
    startupLink := A_Startup . "\LangSwitch.lnk"
    if (startWithWindows) {
        try FileCreateShortcut(A_ScriptFullPath, startupLink, A_ScriptDir)
        catch {
        }
    } else {
        try FileDelete(startupLink)
        catch {
        }
    }
}

SetupTrayMenu() {
    try A_TrayMenu.Delete()
    catch {
    }
    for name in ["Open", "Help", "Window Spy", "Reload Script", "Edit Script", "Suspend Hotkeys", "Pause Script", "Exit"] {
        try A_TrayMenu.Delete(name)
        catch {
        }
    }
    A_TrayMenu.Add("Settings", ShowSettings)
    A_TrayMenu.Add("Exit", (*) => ExitApp())
    A_IconTip := "LangSwitch"
    iconPath := A_ScriptDir . "\LangSwitch.ico"
    if (FileExist(iconPath)) {
        try TraySetIcon(iconPath)
        catch {
        }
    }
}

TrayIconMessage(wParam, lParam, msg, hwnd) {
    if (lParam = 0x202) {
        try A_TrayMenu.Show()
        catch {
        }
    }
}

CheckSignalFile() {
    global signalFile
    if (FileExist(signalFile)) {
        try FileDelete(signalFile)
        catch {
        }
        ShowSettings()
    }
}

RegisterConvertHotkey() {
    global currentHotkey
    try Hotkey(currentHotkey, DoConvert, "On")
    catch {
    }
}

EnableConvertHotkey() {
    global currentHotkey
    try Hotkey(currentHotkey, DoConvert, "On")
    catch {
    }
}

DisableConvertHotkey() {
    global currentHotkey
    try Hotkey(currentHotkey, DoConvert, "Off")
    catch {
    }
}

HideSettings() {
    global settingsGui, settingsOpen, typed
    settingsOpen := false
    typed := ""
    EnableConvertHotkey()
    if (settingsGui != "")
        settingsGui.Hide()
}

HotkeyDisplay(keyName) {
    if (keyName = "SC029")
        return "Key above Tab"
    if (keyName = "")
        return ""
    parts := []
    rest := ""
    Loop StrLen(keyName) {
        ch := SubStr(keyName, A_Index, 1)
        if (ch = "^")
            parts.Push("Ctrl")
        else if (ch = "!")
            parts.Push("Alt")
        else if (ch = "+")
            parts.Push("Shift")
        else if (ch = "#")
            parts.Push("Win")
        else {
            rest := SubStr(keyName, A_Index)
            break
        }
    }
    if (rest = "SC029")
        rest := "Key above Tab"
    else if (StrLen(rest) = 1)
        rest := StrUpper(rest)
    if (rest != "")
        parts.Push(rest)
    result := parts[1]
    Loop parts.Length - 1 {
        result .= " + " . parts[A_Index + 1]
    }
    return result
}

IsAllowedHotkey(keyName) {
    if (keyName = "SC029")
        return true
    if (InStr(keyName, "^") || InStr(keyName, "!") || InStr(keyName, "+") || InStr(keyName, "#"))
        return true
    if (RegExMatch(keyName, "^F\d+$"))
        return true
    if (RegExMatch(keyName, "^SC\d+$"))
        return true
    return false
}

BuildSettingsGui() {
    global settingsGui, chkStartWindows, chkShowTray, hotkeyCtrl, lblCurrentHotkey, currentHotkey
    settingsGui := Gui("+OwnDialogs", "LangSwitch Settings")
    settingsGui.OnEvent("Close", (*) => HideSettings())
    tabCtrl := settingsGui.Add("Tab3", "x10 y10 w420 h260", ["Interface", "Shortcut"])
    tabCtrl.UseTab(1)
    chkStartWindows := settingsGui.Add("CheckBox", "x25 y70 w350 h25", "Start with Windows")
    chkShowTray := settingsGui.Add("CheckBox", "x25 y105 w350 h25", "Show in System Tray")
    settingsGui.Add("Text", "x25 y175 w380 h20", "Start with Windows adds LangSwitch to Windows startup.")
    settingsGui.Add("Text", "x25 y195 w380 h20", "Untick Show in System Tray to hide the tray icon;")
    settingsGui.Add("Text", "x25 y215 w380 h20", "launch the program again to reopen Settings.")
    tabCtrl.UseTab(2)
    settingsGui.Add("Text", "x25 y70 w130 h20", "Current shortcut:")
    lblCurrentHotkey := settingsGui.Add("Text", "x175 y70 w200 h20", HotkeyDisplay(currentHotkey))
    settingsGui.Add("Text", "x25 y110 w350 h20", "Press a new shortcut below, then click Apply:")
    hotkeyCtrl := settingsGui.Add("Hotkey", "x25 y140 w100 h25", currentHotkey)
    btnApplyHotkey := settingsGui.Add("Button", "x135 y140 w90 h25", "Apply")
    btnApplyHotkey.OnEvent("Click", ApplyHotkey)
    btnResetHotkey := settingsGui.Add("Button", "x235 y140 w90 h25", "Reset")
    btnResetHotkey.OnEvent("Click", ResetHotkey)
    settingsGui.Add("Text", "x25 y205 w350 h45", "A shortcut with no modifier is only allowed for function keys and the key above Tab.")
    tabCtrl.UseTab()
    btnSave := settingsGui.Add("Button", "x250 y285 w80 h25", "Save")
    btnSave.OnEvent("Click", SaveInterfaceSettings)
    btnClose := settingsGui.Add("Button", "x340 y285 w80 h25", "Close")
    btnClose.OnEvent("Click", (*) => HideSettings())
    linkCtrl := settingsGui.Add("Link", "x10 y290 w230 h20", 'Developed by: Digitall Sell : <a href="https://github.com/digitall-sell">Github</a>')
    linkCtrl.OnEvent("Click", (*) => Run("https://github.com/digitall-sell"))
}

ShowSettings(*) {
    global settingsGui, chkStartWindows, chkShowTray, hotkeyCtrl, lblCurrentHotkey, startWithWindows, showInTray, currentHotkey, settingsOpen, typed
    settingsOpen := true
    typed := ""
    DisableConvertHotkey()
    if (settingsGui = "")
        BuildSettingsGui()
    chkStartWindows.Value := startWithWindows ? 1 : 0
    chkShowTray.Value := showInTray ? 1 : 0
    lblCurrentHotkey.Text := HotkeyDisplay(currentHotkey)
    try hotkeyCtrl.Value := currentHotkey
    catch {
    }
    settingsGui.Show("w440 h350 Center")
}

SaveInterfaceSettings(*) {
    global chkStartWindows, chkShowTray, startWithWindows, showInTray
    startWithWindows := chkStartWindows.Value = 1
    showInTray := chkShowTray.Value = 1
    ApplyTraySetting()
    ApplyStartWithWindows()
    SaveSettings()
    HideSettings()
}

ApplyHotkey(*) {
    global hotkeyCtrl, lblCurrentHotkey, currentHotkey, defaultHotkey
    newHotkey := hotkeyCtrl.Value
    if (newHotkey = Chr(96))
        newHotkey := defaultHotkey
    if (newHotkey = "") {
        MsgBox("Please press a shortcut first.", "LangSwitch", "Icon!")
        return
    }
    if (!IsAllowedHotkey(newHotkey)) {
        MsgBox("That shortcut needs a modifier (Ctrl, Alt, Shift or Win), except function keys and the key above Tab.", "LangSwitch", "Icon!")
        return
    }
    oldHotkey := currentHotkey
    try Hotkey(oldHotkey, DoConvert, "Off")
    catch {
    }
    try {
        Hotkey(newHotkey, DoConvert, "Off")
    } catch as e {
        MsgBox("Could not set that shortcut: " . e.Message, "LangSwitch", "Icon!")
        return
    }
    currentHotkey := newHotkey
    SaveSettings()
    lblCurrentHotkey.Text := HotkeyDisplay(currentHotkey)
    MsgBox("Shortcut saved: " . HotkeyDisplay(currentHotkey), "LangSwitch")
}

ResetHotkey(*) {
    global hotkeyCtrl, lblCurrentHotkey, currentHotkey, defaultHotkey
    oldHotkey := currentHotkey
    try Hotkey(oldHotkey, DoConvert, "Off")
    catch {
    }
    currentHotkey := defaultHotkey
    try Hotkey(currentHotkey, DoConvert, "Off")
    catch {
    }
    SaveSettings()
    try hotkeyCtrl.Value := currentHotkey
    catch {
    }
    lblCurrentHotkey.Text := HotkeyDisplay(currentHotkey)
}

OnCharFunc(ihObj, char) {
    global typed, converting
    if (converting || char = "")
        return
    typed .= char
}

OnKeyDownFunc(ihObj, vk, sc) {
    global typed, converting
    if (converting)
        return
    if (vk = 8) {
        if (StrLen(typed) > 0)
            typed := SubStr(typed, 1, StrLen(typed) - 1)
    }
}

OnEndFunc(ihObj) {
    global typed, ih, converting
    typed := ""
    if (!converting) {
        try {
            ih.Start()
        } catch {
        }
    }
}

WaitForClip(timeout) {
    try {
        return ClipWait(timeout)
    } catch {
        return false
    }
}

DoConvert(*) {
    global typed, ih, converting, defaultHotkey, settingsOpen
    if (converting || settingsOpen)
        return
    converting := true
    try {
        ih.Stop()
    } catch {
    }

    oldClip := ClipboardAll()
    converted := ""
    didSelection := false

    A_Clipboard := ""
    Send "^c"
    if (WaitForClip(0.25)) {
        selText := A_Clipboard
        if (selText != "") {
            converted := ConvertText(selText)
            if (converted != selText) {
                A_Clipboard := converted
                Send "^v"
                Sleep 100
            }
            typed := converted
            didSelection := true
        }
    }

    if (!didSelection) {
        if (StrLen(typed) > 0) {
            lastCh := SubStr(typed, StrLen(typed), 1)
            if (lastCh = Chr(96) || lastCh = "ذ")
                typed := SubStr(typed, 1, StrLen(typed) - 1)
        }
        if (typed != "") {
            converted := ConvertText(typed)
            n := StrLen(typed)
            Send("{BackSpace " . n . "}")
            Sleep 30
            A_Clipboard := converted
            Send "^v"
            Sleep 100
            typed := converted
        } else {
            Send "+{Home}"
            Sleep 50
            A_Clipboard := ""
            Send "^c"
            if (WaitForClip(0.25)) {
                lineText := A_Clipboard
                if (lineText != "") {
                    converted := ConvertText(lineText)
                    if (converted != lineText) {
                        A_Clipboard := converted
                        Send "^v"
                        Sleep 100
                    }
                    typed := converted
                } else {
                    Send "{Right}"
                }
            } else {
                Send "{Right}"
            }
        }
    }

    A_Clipboard := oldClip
    converting := false
    try {
        ih.Start()
    } catch {
    }
}

ConvertText(text) {
    static enToFa := Map(
        "q", "ض", "w", "ص", "e", "ث", "r", "ق", "t", "ف",
        "y", "غ", "u", "ع", "i", "ه", "o", "خ", "p", "ح",
        "[", "ج", "]", "چ",
        "a", "ش", "s", "س", "d", "ی", "f", "ب", "g", "ل",
        "h", "ا", "j", "ت", "k", "ن", "l", "م", ";", "ک", "'", "گ",
        "z", "ظ", "x", "ط", "c", "ز", "v", "ر", "b", "ذ",
        "n", "د", "m", "پ", ",", "و", ".", ".", "/", "/",
        "1", "۱", "2", "۲", "3", "۳", "4", "۴", "5", "۵",
        "6", "۶", "7", "۷", "8", "۸", "9", "۹", "0", "۰",
        "?", "؟",
        "Q", "ض", "W", "ص", "E", "ث", "R", "ق", "T", "ف",
        "Y", "غ", "U", "ع", "I", "ه", "O", "خ", "P", "ح",
        "A", "ش", "S", "ئ", "D", "ی", "F", "ب", "G", "ل",
        "H", "آ", "J", "ت", "K", "ن", "L", "م", "Z", "ظ",
        "X", "ط", "C", "ژ", "V", "ر", "B", "ذ", "N", "د", "M", "ء"
    )
    static faToEn := Map(
        "ض", "q", "ص", "w", "ث", "e", "ق", "r", "ف", "t",
        "غ", "y", "ع", "u", "ه", "i", "خ", "o", "ح", "p",
        "ج", "[", "چ", "]",
        "ش", "a", "س", "s", "ی", "d", "ي", "d", "ب", "f", "ل", "g",
        "ا", "h", "ت", "j", "ن", "k", "م", "l", "ک", ";", "ك", ";", "گ", "'",
        "ظ", "z", "ط", "x", "ز", "c", "ر", "v", "ذ", "b",
        "د", "n", "پ", "m", "و", ",", ".", ".", "/", "/",
        "۱", "1", "۲", "2", "۳", "3", "۴", "4", "۵", "5",
        "۶", "6", "۷", "7", "۸", "8", "۹", "9", "۰", "0",
        "؟", "?",
        "آ", "H", "ژ", "C", "ئ", "S", "ء", "M", "ؤ", "V"
    )
    result := ""
    Loop StrLen(text) {
        ch := SubStr(text, A_Index, 1)
        if (enToFa.Has(ch))
            result .= enToFa[ch]
        else if (faToEn.Has(ch))
            result .= faToEn[ch]
        else
            result .= ch
    }
    return result
}
