target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$pick@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@YAHAEBU?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@H@Z"(ptr %v42, i32 3)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$pick@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@YAHAEBU?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call i32 @"?value@?$Root@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@QEBAHXZ"(ptr %t0)
  %t2 = load i32, ptr %v19, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$pick@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@YAHAEBU?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@?$Root@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?value@?$Root@U?$Expr@U?$Chain@U?$Tag@$00@@$0BJ@@@U?$Chain@U?$Tag@$01@@$0BJ@@@U?$Chain@U?$Tag@$02@@$0BJ@@@@@@detail@@QEBAHXZ" = comdat any

