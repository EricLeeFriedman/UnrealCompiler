target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?foo@@YAMXZ"() {
L0:
  ret float 0x4008000000000000
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$d@P6AMXZ@@YAHP6AMXZ0@Z"(ptr @"?foo@@YAMXZ", ptr @"?foo@@YAMXZ")
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$d@P6AMXZ@@YAHP6AMXZ0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call float %t0()
  %t2 = fptosi float %t1 to i32
  %t3 = load ptr, ptr %v13, align 8
  %t4 = call float %t3()
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$d@P6AMXZ@@YAHP6AMXZ0@Z" = comdat any

