target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?takes@@YAHA6AXXZ@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 4
}

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fun@UA@@@@YAHPERA@@PEBH@Z"(i32 0)
  %t1 = call i32 @"??$baz@H@@YAHA6AHXZ@Z"(ptr @"?g@@YAHXZ")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?takes@@YAHA6AXXZ@Z"(ptr @"?f@@YAXXZ")
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$fun@UA@@@@YAHPERA@@PEBH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  ret i32 1
}

$"??$fun@UA@@@@YAHPERA@@PEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$baz@H@@YAHA6AHXZ@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret i32 2
}

$"??$baz@H@@YAHA6AHXZ@Z" = comdat any

