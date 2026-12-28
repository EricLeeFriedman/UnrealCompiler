target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Foo@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?Baz@@YAHP6AHXZM@Z"(ptr %a0, float %a1) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca float, align 4
  store ptr %a0, ptr %v16, align 8
  store float %a1, ptr %v17, align 4
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 %t0()
  %t2 = load float, ptr %v17, align 4
  %t3 = fptosi float %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?Both@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call i32 %t0()
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Baz@@YAHP6AHXZM@Z"(ptr @"?Foo@@YAHXZ", float 0x3FF0000000000000)
  %t1 = call i32 @"?Both@@YAHP6AHXZ@Z"(ptr @"?Foo@@YAHXZ")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

