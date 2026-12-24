target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plus_one@@YAHH@Z"(i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr @"?plus_one@@YAHH@Z", ptr %v37, align 8
  store ptr @"?plus_one@@YAHH@Z", ptr %v39, align 8
  store ptr @"?plus_one@@YAHH@Z", ptr %v41, align 8
  store ptr @"??$identity@H@@YAHH@Z", ptr %v43, align 8
  %t0 = call i32 @"??$ranked@H@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10000
  %t2 = call i32 @"??$apply@H@@YAHP6AHH@ZH@Z"(ptr @"??$identity@H@@YAHH@Z", i32 2)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v37, align 8
  %t6 = call i32 %t5(i32 3)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v39, align 8
  %t10 = call i32 %t9(i32 4)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %v41, align 8
  %t14 = call i32 %t13(i32 5)
  %t15 = add nsw i32 %t12, %t14
  %t16 = load ptr, ptr %v43, align 8
  %t17 = call i32 %t16(i32 6)
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"??$identity@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

$"??$identity@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ranked@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  ret i32 2
}

$"??$ranked@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@H@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %v30, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$apply@H@@YAHP6AHH@ZH@Z" = comdat any

