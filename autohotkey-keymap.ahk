#Requires AutoHotkey v2.0
#SingleInstance Force

global ActiveLayer := ""

SC079::{
  HandleTapHold("SC079", "Enter", "SC079", 200)
}

SC070::SC07B

^SC01A::{
  Send "esc / muhenkan"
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
e::3

f::Escape

g::SC029

h::Left

i::8

j::Down

k::Up

SC070::SC079

l::Right

m::Delete

n::Backspace

o::9

p::0

q::1

r::4

t::5

u::7

w::2

y::6

#HotIf

; Layer trigger: func
RCtrl::{
  global ActiveLayer
  ActiveLayer := "func"
  KeyWait("RCtrl")
  if (ActiveLayer = "func")
    ActiveLayer := ""
}

#HotIf ActiveLayer = "func"
SC01A::F11

e::F3

i::F8

o::F9

p::F10

q::F1

r::F4

t::F5

u::F7

w::F2

y::F6

#HotIf

HandleTapHold(triggerKey, tapKey, holdKey, timeoutMs) {
  if KeyWait(triggerKey, "T" . (timeoutMs / 1000)) {
    Send "{" . tapKey . "}"
    return
  }
  Send "{" . holdKey . " down}"
  KeyWait(triggerKey)
  Send "{" . holdKey . " up}"
}