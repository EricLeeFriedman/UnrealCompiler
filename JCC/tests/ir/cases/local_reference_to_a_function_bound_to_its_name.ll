target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?twice@@YAHA6AHH@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = load i32, ptr %v15, align 4
  %t3 = call i32 %t1(i32 %t2)
  %t4 = call i32 %t0(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr @"?g@@YAHH@Z", ptr %v19, align 8
  store ptr @"?g@@YAHH@Z", ptr %v21, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %v21, align 8
  %t3 = call i32 %t2(i32 4)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v19, align 8
  %t6 = call i32 @"?twice@@YAHA6AHH@ZH@Z"(ptr %t5, i32 5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

