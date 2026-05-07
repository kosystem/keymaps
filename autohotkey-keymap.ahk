#Requires AutoHotkey v2.0
#SingleInstance Force

global ActiveLayer := ""

SC079::Enter

SC070::SC07B

^SC01B::{
  Send "{Escape}"
  IME_OFF()
}

; Layer trigger: nav
SC07B::{
  global ActiveLayer
  ActiveLayer := "nav"
  KeyWait("SC07B")
  if (ActiveLayer = "nav")
    ActiveLayer := ""
}

#HotIf ActiveLayer = "nav"
h::Left

j::Down

k::Up

SC070::SC079

l::Right

m::Delete

n::Backspace

#HotIf

IME_SET(SetSts, WinTitle := "A") {
  hwnd := WinExist(WinTitle)
  if (WinActive(WinTitle)) {
    ptrSize := !A_PtrSize ? 4 : A_PtrSize
    cbSize := 4 + 4 + (ptrSize * 6) + 16
    stGTI := Buffer(cbSize, 0)
    NumPut("UInt", cbSize, stGTI.Ptr, 0)
    hwnd := DllCall("GetGUIThreadInfo", "UInt", 0, "Ptr", stGTI.Ptr, "UInt") ? NumGet(stGTI.Ptr, 8 + ptrSize, "UInt") : hwnd
  }
  return DllCall("SendMessage", "UInt", DllCall("imm32\ImmGetDefaultIMEWnd", "UInt", hwnd), "UInt", 0x0283, "Int", 0x006, "Int", SetSts)
}

IME_GET(WinTitle := "A") {
  hwnd := WinExist(WinTitle)
  return DllCall("SendMessage", "UInt", DllCall("imm32\ImmGetDefaultIMEWnd", "UInt", hwnd), "UInt", 0x0283, "Int", 0x005, "Int", 0)
}

IME_OFF() {
  IME_SET(0)
}

IME_ON() {
  IME_SET(1)
}