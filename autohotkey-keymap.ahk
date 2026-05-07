#Requires AutoHotkey v2.0
#SingleInstance Force

global ActiveLayer := ""

SC079::Enter

SC070::SC07B

^SC01A::{
  Send "{SC07B}{Esc}"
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