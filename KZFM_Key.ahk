#Requires AutoHotkey v2.0

; IME制御用の関数
IME_SET(SetSts, WinTitle := "A")    ; IME状態の設定
{
    hwnd := WinExist(WinTitle)
    if  (WinActive(WinTitle))   {
        ptrSize := !A_PtrSize ? 4 : A_PtrSize
        cbSize := 4+4+(PtrSize*6)+16
        stGTI := Buffer(cbSize,0)
        NumPut("Uint", cbSize, stGTI.Ptr,0)   ;   DWORD   cbSize;
        hwnd := DllCall("GetGUIThreadInfo", "Uint",0, "Uint",stGTI.Ptr)
                 ? NumGet(stGTI.Ptr,8+PtrSize,"Uint") : hwnd
    }
    return DllCall("SendMessage"
          , "UInt", DllCall("imm32\ImmGetDefaultIMEWnd", "Uint",hwnd)
          , "UInt", 0x0283  ;Message : WM_IME_CONTROL
          ,  "Int", 0x006   ;wParam  : IMC_SETOPENSTATUS
          ,  "Int", SetSts) ;lParam  : 0 or 1
}

IME_OFF()
{
    IME_SET(0)  ; IME OFF
}


IME_ON()
{
    IME_SET(1)  ; IME OFF
}

; グローバルホットキー
^[::  ; Ctrl+[でEscとIME OFF
{
    Send "{Esc}"     ; Escキーを送信
    IME_OFF()        ; IMEを直接OFFに設定
}

^m::Enter  ; Ctrl+MでEnter

; 無変換キーと変換キーを無効化
vk1D::return  ; 無変換キーの通常の機能を無効化

; 変換キーの設定
; vk1C::return    ; 変換キーの通常の機能を無効化
vk1C up::       ; 変換キーを離した時にのみIME ONを実行
{
    if (A_PriorKey == "vk1C")  ; 他のキーと組み合わせていない場合のみ
    {
        IME_ON()
    }
}

vk1C::Send "{Enter}"
; ; 変換キー (vk1C) が押されている間の各種キーマッピング
; #HotIf GetKeyState("vk1C", "P")  ; 変換キーが押されている間
; ; テンキーマッピング
; n::Numpad0  ; N → テンキー0
; m::Numpad1  ; M → テンキー1
; ,::Numpad2  ; , → テンキー2
; .::Numpad3  ; . → テンキー3
; j::Numpad4  ; J → テンキー4
; k::Numpad5  ; K → テンキー5
; l::Numpad6  ; L → テンキー6
; u::Numpad7  ; U → テンキー7
; i::Numpad8  ; I → テンキー8
; o::Numpad9  ; O → テンキー9
; #HotIf      ; HotIf条件の終了

; 無変換キー (vk1D) が押されている間の各種キーマッピング
#HotIf GetKeyState("vk1D", "P")  ; 無変換キーが押されている間
; カーソルキーマッピング
h::Left     ; H → 左矢印
j::Down     ; J → 下矢印
k::Up       ; K → 上矢印
l::Right    ; L → 右矢印

; 追加の機能キーマッピング
m::BackSpace ; M → BackSpace
; n::Delete    ; N → Delete
,::Delete    ; , → Delete

; ; Home/Endキーマッピング
; u::Home      ; U → Home
; i::End       ; I → End

; Ctrl+Mの組み合わせ
^m::Send "{Ctrl down}{Enter}{Ctrl up}"  ; 無変換+Ctrl+M → Ctrl+Enter
#HotIf      ; HotIf条件の終了
