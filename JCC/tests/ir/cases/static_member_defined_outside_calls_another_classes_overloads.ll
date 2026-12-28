target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?m@Z@@SAHPEBUE@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v38, align 8
  store i32 42, ptr %v40, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 @"?c@S@@SAHPEAUE@@AEAUV0@@@Z"(ptr %t0, ptr %v40)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [1 x i8], align 1
  %t0 = call i32 @"?m@Z@@SAHPEBUE@@@Z"(ptr %v42)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?c@S@@SAHPEAUE@@AEAUV0@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?c@S@@SAHPEAUE@@AEAUV0@@@Z" = comdat any

