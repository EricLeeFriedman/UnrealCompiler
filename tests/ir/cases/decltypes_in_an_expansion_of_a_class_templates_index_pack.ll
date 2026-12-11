target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"?sizes@?$Impl@U?$Seq@$0A@$00$01@@@@QEBAHXZ"(ptr %v40)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?sizes@?$Impl@U?$Seq@$0A@$00$01@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 24
}

$"?sizes@?$Impl@U?$Seq@$0A@$00$01@@@@QEBAHXZ" = comdat any

