target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca i32, align 4
  store i32 0, ptr %v20, align 4
  %t0 = call i32 @"??$c_size@H@@YAHPEAH@Z"(ptr %v20)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$c_size@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$c_size@H@@YAHPEAH@Z" = comdat any

