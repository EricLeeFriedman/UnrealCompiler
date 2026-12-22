target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHPEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 2
}

define dso_local i32 @"?bound@@YAHPEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 4
}

define dso_local i32 @"?nested@@YAHPEAY0A@QEBH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 128
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store i32 0, ptr %v26, align 4
  store ptr null, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?pick@@YAHPEAY02$$CBH@Z"(ptr %t0)
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v26, align 4
  %t4 = load ptr, ptr %v27, align 8
  %t5 = call i32 @"?bound@@YAHPEAY0A@$$CBH@Z"(ptr %t4)
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v26, align 4
  %t8 = load i32, ptr %v26, align 4
  %t9 = add nsw i32 %t8, 8
  store i32 %t9, ptr %v26, align 4
  %t10 = load i32, ptr %v26, align 4
  %t11 = add nsw i32 %t10, 16
  store i32 %t11, ptr %v26, align 4
  store ptr null, ptr %v28, align 8
  %t12 = load ptr, ptr %v28, align 8
  %t13 = call i32 @"?nested@@YAHPEAY0A@QEBH@Z"(ptr %t12)
  %t14 = load i32, ptr %v26, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v26, align 4
  %t16 = load i32, ptr %v26, align 4
  ret i32 %t16
}

