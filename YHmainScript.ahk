#Requires AutoHotkey v2.0

keyMode :=1
#q::{
  global keyMode
	switch keyMode
	{
		case 0:
      c := "cBlue"
      t := "翻页✌"
      xn:= 140
      keyMode:= keyMode+1
		;time_status := 2
		case 1:
      c := "cRed"
      t := "复制&粘贴!❏"
      xn:= 200
      keyMode:= keyMode+1
     case 2:
      c := "cGreen"
      t := "转置粘贴!↴"
      xn:= 200
      keyMode:= keyMode+1
	}
	;c := "cBlue"	t := 	xn := 100
	if (keyMode>2)
    keyMode:= 0
	keyModeGui := Gui("+AlwaysOnTop +Disabled -SysMenu +Owner", "按键模式")
	keyModeGui.SetFont(c " s22", "微软雅黑")
	keyModeGui.Add("Text","Center", t)
	keyModeGui.Show("NoActivate NA X" SysGet(78)-xn " Y" SysGet(79)-100)
	SetTimer(DestroyTip, 5000)
	DestroyTip() {
    keyModeGui.Destroy()
    SetTimer , 0
	}
}

#HotIf (keyMode = 1)
XButton2::PgUp
XButton1::PgDn

#HotIf (keyMode = 2)
XButton2::^c
XButton1::^v

#HotIf (keyMode = 0)
XButton2::^c
XButton1::{
  SendInput "{Ctrl down}{Alt down}v{Ctrl up}{Alt up}"
  sleep 500
  SendInput "ve"
  sleep 200
  SendInput "{Enter}"
}
#HotIf

/*
XButton2::PgUp
XButton1::PgDn
*/
;================================

; 窗口置顶
#t::WinSetAlwaysOnTop(-1,"A")



/*
; 全局变量用于存储“私有剪贴板”
MyPrivateClipboard := ""
#a::{
  ;ToolTip(keyMode ? "游戏模式: ON" : "游戏模式: OFF")
  ;A_Clipboard := "dgdfgsg"
  ; 2. 清空并触发复制
    A_Clipboard := ""
    SendInput "^c"
  global MyPrivateClipboard
    ; 3. 等待数据进入剪贴板
    if (ClipWait(0.5)) {
        ; 4. 存入私有变量
        if A_Clipboard {
        MyPrivateClipboard := A_Clipboard

        ToolTip "已保存到私有剪贴板"
        SetTimer(() => ToolTip(), -1000)
        } else {
        MsgBox "ss超时"
        }
    } else {
        MsgBox "复制超时"
    }
}
*/
  ;企业微信粘贴
#z::{
  ; 语法：FileRead(文件路径, 编码)
  try {
    text := FileRead("C:\Users\pc\Desktop\A_Clipboard.txt", "UTF-8")
    SendText text

  } catch as err {
      MsgBox("读取文件失败：" err.Message)
  }
     ;Send "{LWin up}"
}
;=====================================

!`::{
  Send "1"
}

;=======删除文心对话===============================
#x::{
  LOOP 15 {
    MouseMove 163, 340
    Sleep 100
    MouseMove 165, 340
    Sleep 100
    MouseClick "left", 132, 470
    Sleep 150
    MouseClick "left", 1085, 590 
  }
}



;贴图


