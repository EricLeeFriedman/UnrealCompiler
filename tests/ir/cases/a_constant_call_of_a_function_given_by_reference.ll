target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v37, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v37, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v37, align 4
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v37, align 4
  %t8 = load i32, ptr %v37, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v37, align 4
  store i32 21, ptr %m0, align 4
  %t10 = call i32 @"??$invoke@A6AJJ@ZJ$$V@@YAJA6AJJ@Z$$QEAJ@Z"(ptr @"??$twice@J@@YAJJ@Z", ptr %m0)
  store i32 %t10, ptr %v40, align 4
  %t11 = load i32, ptr %v37, align 4
  %t12 = load i32, ptr %v40, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$twice@J@@YAJJ@Z"(i32 %a0) comdat {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$twice@J@@YAJJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$invoke@A6AJJ@ZJ$$V@@YAJA6AJJ@Z$$QEAJ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 %t0(i32 %t2)
  ret i32 %t3
}

$"??$invoke@A6AJJ@ZJ$$V@@YAJA6AJJ@Z$$QEAJ@Z" = comdat any

