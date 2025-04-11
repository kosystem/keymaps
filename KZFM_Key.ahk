#Requires AutoHotkey v2.0

; IME制御用の関数
IME_OFF()
{
    hwnd := WinGetID("A")
    if (hwnd)
    {
        default := DllCall("Imm32\ImmGetDefaultIMEWnd", "Uint", hwnd, "Uint")
        if (default)
        {
            DllCall("SendMessage", "UInt", default, "UInt", 0x283, "UInt", 0x002, "UInt", 0)
        }
    }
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
vk1C::return  ; 変換キーの通常の機能を無効化

; 変換キー (vk1C) が押されている間の各種キーマッピング
#HotIf GetKeyState("vk1C", "P")  ; 変換キーが押されている間
; テンキーマッピング
n::Numpad0  ; N → テンキー0
m::Numpad1  ; M → テンキー1
,::Numpad2  ; , → テンキー2
.::Numpad3  ; . → テンキー3
j::Numpad4  ; J → テンキー4
k::Numpad5  ; K → テンキー5
l::Numpad6  ; L → テンキー6
u::Numpad7  ; U → テンキー7
i::Numpad8  ; I → テンキー8
o::Numpad9  ; O → テンキー9
#HotIf      ; HotIf条件の終了

; 無変換キー (vk1D) が押されている間の各種キーマッピング
#HotIf GetKeyState("vk1D", "P")  ; 無変換キーが押されている間
; カーソルキーマッピング
h::Left     ; H → 左矢印
j::Down     ; J → 下矢印
k::Up       ; K → 上矢印
l::Right    ; L → 右矢印

; 追加の機能キーマッピング
m::Enter     ; M → Enter
n::BackSpace ; N → BackSpace
,::Delete    ; , → Delete

; Ctrl+Mの組み合わせ
^m::Send "{Ctrl down}{Enter}{Ctrl up}"  ; 無変換+Ctrl+M → Ctrl+Enter
#HotIf      ; HotIf条件の終了
