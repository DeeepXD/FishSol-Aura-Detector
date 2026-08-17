; Copyright 2026 FishSol Aura Detector contributors
; SPDX-License-Identifier: MIT

#Requires AutoHotkey v1.1

AuraDetector_Start(callbackName := "", pollMs := 600) {
    global AuraDetector_State

    lastAura := IsObject(AuraDetector_State) ? AuraDetector_State.lastAura : ""
    AuraDetector_Stop()
    if (pollMs < 100)
        pollMs := 100

    callback := ""
    if (IsObject(callbackName))
        callback := callbackName
    else if (callbackName != "" && IsFunc(callbackName))
        callback := Func(callbackName)

    EnvGet, localAppData, LOCALAPPDATA
    AuraDetector_State := {running:true, busy:false, callback:callback
        , logDir:localAppData "\Roblox\logs", path:"", offset:0
        , partial:"", lastAura:lastAura, status:"Waiting for Roblox log"}

    newestFile := AuraDetector_FindNewestLog()
    if (newestFile != "") {
        file := FileOpen(newestFile, "r", "UTF-8")
        if (IsObject(file)) {
            AuraDetector_State.path := newestFile
            AuraDetector_State.offset := file.Length
            AuraDetector_State.status := "Monitoring Roblox log"
            file.Close()
        }
    }

    SetTimer, AuraDetector_Poll, %pollMs%
    return true
}

AuraDetector_Stop() {
    global AuraDetector_State

    SetTimer, AuraDetector_Poll, Off
    if (IsObject(AuraDetector_State)) {
        AuraDetector_State.running := false
        AuraDetector_State.busy := false
        AuraDetector_State.status := "Stopped"
    }
}

AuraDetector_GetLastAura() {
    global AuraDetector_State
    return IsObject(AuraDetector_State) ? AuraDetector_State.lastAura : ""
}

AuraDetector_GetStatus() {
    global AuraDetector_State
    return IsObject(AuraDetector_State) ? AuraDetector_State.status : "Stopped"
}

AuraDetector_Poll() {
    global AuraDetector_State

    if (!IsObject(AuraDetector_State) || !AuraDetector_State.running || AuraDetector_State.busy)
        return

    AuraDetector_State.busy := true
    newestFile := AuraDetector_FindNewestLog()
    if (newestFile = "") {
        AuraDetector_State.status := "Waiting for Roblox log"
        AuraDetector_State.busy := false
        return
    }

    if (AuraDetector_State.path != newestFile) {
        AuraDetector_State.path := newestFile
        AuraDetector_State.offset := 0
        AuraDetector_State.partial := ""
    }

    file := FileOpen(AuraDetector_State.path, "r", "UTF-8")
    if (!IsObject(file)) {
        AuraDetector_State.status := "Cannot read Roblox log"
        AuraDetector_State.busy := false
        return
    }

    size := file.Length
    if (size < AuraDetector_State.offset) {
        AuraDetector_State.offset := 0
        AuraDetector_State.partial := ""
    }

    if (size > AuraDetector_State.offset) {
        file.Seek(AuraDetector_State.offset, 0)
        chunk := file.Read()
        AuraDetector_State.offset := file.Pos
    } else {
        chunk := ""
    }
    file.Close()
    AuraDetector_State.status := "Monitoring Roblox log"

    if (chunk != "")
        AuraDetector_ProcessChunk(chunk)
    AuraDetector_State.busy := false
}

AuraDetector_FindNewestLog() {
    global AuraDetector_State

    if (!IsObject(AuraDetector_State) || !FileExist(AuraDetector_State.logDir))
        return ""

    newestFile := ""
    newestTime := ""
    Loop, Files, % AuraDetector_State.logDir "\*.log", F
    {
        if (newestFile = "" || A_LoopFileTimeModified >= newestTime) {
            newestTime := A_LoopFileTimeModified
            newestFile := A_LoopFileFullPath
        }
    }
    return newestFile
}

AuraDetector_ProcessChunk(chunk) {
    global AuraDetector_State

    content := AuraDetector_State.partial . chunk
    lastLineFeed := InStr(content, "`n", false, 0)
    if (!lastLineFeed) {
        AuraDetector_State.partial := content
        return
    }

    complete := SubStr(content, 1, lastLineFeed)
    AuraDetector_State.partial := SubStr(content, lastLineFeed + 1)
    Loop, Parse, complete, `n, `r
        AuraDetector_ProcessLine(A_LoopField)
}

AuraDetector_ProcessLine(line) {
    global AuraDetector_State

    quote := Chr(34)
    slash := Chr(92)
    prefix := quote "state" quote ":" quote "Equipped " slash quote
    suffix := slash quote quote
    startPos := InStr(line, prefix)
    if (!startPos)
        return

    nameStart := startPos + StrLen(prefix)
    nameEnd := InStr(line, suffix, false, nameStart)
    if (!nameEnd)
        return

    auraName := SubStr(line, nameStart, nameEnd - nameStart)
    auraName := StrReplace(auraName, slash . quote, quote)
    auraName := StrReplace(auraName, slash . slash, slash)
    if (auraName = "" || auraName = AuraDetector_State.lastAura)
        return

    AuraDetector_State.lastAura := auraName
    callback := AuraDetector_State.callback
    if (IsObject(callback))
        try callback.Call(auraName)
}

AuraDetector_RegisterFishSolTab() {
    global

    if (AuraDetector_FishSolRegistered)
        return
    AuraDetector_FishSolRegistered := true
    AuraDetector_IniPath := iniFilePath != "" ? iniFilePath : A_ScriptDir "\settings.ini"

    GuiControl,, MainTabs, Aura Detector
    Gui, Tab, Aura Detector
    Gui, Font, s18 c0x62E36D Bold, Segoe UI
    Gui, Add, Text, x45 y105 w510 h35 Center BackgroundTrans, [ Aura Detector ]
    Gui, Font, s10 cWhite Bold, Segoe UI
    Gui, Add, GroupBox, x45 y160 w510 h295 cWhite, Roblox Log Detection
    Gui, Add, Text, x70 y205 w180 h25 BackgroundTrans, Enable Aura Detection:
    Gui, Add, Button, x250 y200 w80 h25 gAuraDetector_Toggle, Toggle
    Gui, Add, Text, x345 y205 w110 h25 vAuraDetectorToggleStatus BackgroundTrans c0xFF4444, OFF
    Gui, Font, s10 cWhite Normal, Segoe UI
    Gui, Add, Text, x70 y265 w170 h25 BackgroundTrans, Last Detected Aura:
    Gui, Font, s10 c0x00D4FF Bold, Segoe UI
    Gui, Add, Text, x245 y265 w275 h25 vAuraDetectorLastAura BackgroundTrans, None
    Gui, Font, s10 cWhite Normal, Segoe UI
    Gui, Add, Text, x70 y310 w170 h25 BackgroundTrans, Rarity:
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x245 y310 w275 h25 BackgroundTrans, Not included
    Gui, Font, s10 cWhite Normal, Segoe UI
    Gui, Add, Text, x70 y355 w170 h25 BackgroundTrans, Status:
    Gui, Font, s10 c0xCCCCCC Bold, Segoe UI
    Gui, Add, Text, x245 y355 w275 h40 vAuraDetectorGuiStatus BackgroundTrans, Disabled
    Gui, Font, s9 c0xCCCCCC Normal, Segoe UI
    Gui, Add, Text, x70 y410 w440 h35 BackgroundTrans, Reads Roblox client logs. No screen, image, pixel, or OCR detection is used.

    IniRead, savedEnabled, %AuraDetector_IniPath%, "AuraDetector", "enabled", 0
    AuraDetector_IntegrationEnabled := (savedEnabled = "1" || savedEnabled = "true")
    if (AuraDetector_IntegrationEnabled)
        AuraDetector_StartFishSolIntegration()
}

AuraDetector_StartFishSolIntegration() {
    global AuraDetector_IntegrationEnabled

    AuraDetector_IntegrationEnabled := true
    GuiControl,, AuraDetectorToggleStatus, ON
    GuiControl, +c0x00DD00, AuraDetectorToggleStatus
    AuraDetector_Start("AuraDetector_OnFishSolAura", 600)
    SetTimer, AuraDetector_UpdateFishSolStatus, 1000
    AuraDetector_UpdateFishSolStatus()
}

AuraDetector_StopFishSolIntegration() {
    global AuraDetector_IntegrationEnabled

    AuraDetector_IntegrationEnabled := false
    SetTimer, AuraDetector_UpdateFishSolStatus, Off
    AuraDetector_Stop()
    GuiControl,, AuraDetectorToggleStatus, OFF
    GuiControl, +c0xFF4444, AuraDetectorToggleStatus
    GuiControl,, AuraDetectorGuiStatus, Disabled
}

AuraDetector_UpdateFishSolStatus() {
    global AuraDetector_IntegrationEnabled

    if (!AuraDetector_IntegrationEnabled)
        return
    status := AuraDetector_GetStatus()
    GuiControl,, AuraDetectorGuiStatus, %status%
}

AuraDetector_OnFishSolAura(auraName) {
    GuiControl,, AuraDetectorLastAura, %auraName%
    if (AuraDetector_SendWebhook(auraName))
        GuiControl,, AuraDetectorGuiStatus, Aura detected - webhook sent
    else
        GuiControl,, AuraDetectorGuiStatus, Aura detected - webhook unavailable
}

AuraDetector_SendWebhook(auraName) {
    global webhookURL

    if (!RegExMatch(webhookURL, "i)^https://(?:[a-z]+\.)?discord(?:app)?\.com/api/webhooks/"))
        return false

    safeAura := AuraDetector_JsonEscape(auraName)
    time := A_NowUTC
    timestamp := SubStr(time, 1, 4) "-" SubStr(time, 5, 2) "-" SubStr(time, 7, 2)
        . "T" SubStr(time, 9, 2) ":" SubStr(time, 11, 2) ":" SubStr(time, 13, 2) ".000Z"
    json := "{"
        . """embeds"":[{"
        . """title"":""Aura Equipped - " . safeAura . ""","
        . """color"":16711935,"
        . """footer"":{""text"":""FishSol Aura Detector v1.0.0""},"
        . """timestamp"":""" . timestamp . """"
        . "}]}"

    try {
        http := ComObjCreate("WinHttp.WinHttpRequest.5.1")
        http.SetTimeouts(5000, 5000, 5000, 5000)
        http.Open("POST", webhookURL, false)
        http.SetRequestHeader("Content-Type", "application/json")
        http.Send(json)
        return (http.Status >= 200 && http.Status < 300)
    } catch e {
        return false
    }
}

AuraDetector_JsonEscape(value) {
    value := StrReplace(value, "\", "\\")
    value := StrReplace(value, Chr(34), "\" . Chr(34))
    value := StrReplace(value, "`r", "\r")
    value := StrReplace(value, "`n", "\n")
    return value
}

AuraDetector_Toggle:
AuraDetector_IntegrationEnabled := !AuraDetector_IntegrationEnabled
savedValue := AuraDetector_IntegrationEnabled ? "true" : "false"
IniWrite, %savedValue%, %AuraDetector_IniPath%, "AuraDetector", "enabled"
if (AuraDetector_IntegrationEnabled)
    AuraDetector_StartFishSolIntegration()
else
    AuraDetector_StopFishSolIntegration()
return
