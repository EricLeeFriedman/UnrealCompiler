target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?by_const@@YAHUS@@@Z"(i32 %a0) {
L0:
  %v14 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v14, align 4
  ret i32 2
}

define dso_local i32 @"?by_value@@YAHUS@@@Z"(i32 %a0) {
L0:
  %v16 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v16, align 4
  ret i32 1
}

define dso_local i32 @"?by_number@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  ret i32 2
}

define dso_local i32 @"?by_type@@YAHXZ"() {
L0:
  %t0 = add nsw i32 2, 20
  ret i32 %t0
}

define dso_local i32 @"?kinds@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 100
  %t1 = mul nsw i32 2, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

define dso_local i32 @"?all@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$in_function@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$in_function@M@@YAHM@Z"(float 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$in_function@D@@YAHD@Z"(i8 97)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?by_const@@YAHUS@@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 100000
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"?by_value@@YAHUS@@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"?by_number@@YAHH@Z"(i32 1)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?by_type@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?kinds@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?all@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$in_function@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  ret i32 1
}

$"??$in_function@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_function@M@@YAHM@Z"(float %a0) comdat {
L0:
  %v26 = alloca float, align 4
  store float %a0, ptr %v26, align 4
  ret i32 2
}

$"??$in_function@M@@YAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_function@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v26, align 1
  ret i32 3
}

$"??$in_function@D@@YAHD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

