target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@N@@YAHAEBUS@1@@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

define dso_local i32 @"?f@@YAHAEBUS@N@@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@@YAHAEBUS@N@@@Z"(ptr %v19)
  ret i32 %t0
}

