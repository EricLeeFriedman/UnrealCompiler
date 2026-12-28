target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca i16, align 2
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  store i32 %t0, ptr %v42, align 4
  store ptr %v42, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v42, align 4
  %t5 = trunc i32 %t4 to i16
  store i16 %t5, ptr %v44, align 2
  %t6 = load i32, ptr %v42, align 4
  %t7 = load i16, ptr %v44, align 2
  %t8 = sext i16 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  %t10 = trunc i64 4 to i32
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$read_through@X@@YAHH@Z"(i32 4)
  %t1 = call i32 @"??$read_through@H@@YAHH@Z"(i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?plain@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$read_through@X@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v34, align 4
  store ptr %v34, ptr %v35, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v34, align 4
  ret i32 %t4
}

$"??$read_through@X@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$read_through@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v34, align 4
  store ptr %v34, ptr %v35, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v34, align 4
  ret i32 %t4
}

$"??$read_through@H@@YAHH@Z" = comdat any

