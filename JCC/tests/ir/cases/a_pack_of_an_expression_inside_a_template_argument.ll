target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %t0 = call i32 @"??$trailing@HH_J@@YA?AU?$L@H_J@@HH_J@Z"(i32 1, i32 2, i64 3)
  store i32 %t0, ptr %v29, align 4
  %t1 = call i32 @"??$nested@DH_J@@YA?AU?$L@U?$L@H@@U1@U?$L@_J@@@@DH_J@Z"(i8 120, i32 2, i64 3)
  store i32 %t1, ptr %v30, align 4
  store ptr %v30, ptr %v31, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$trailing@HH_J@@YA?AU?$L@H_J@@HH_J@Z"(i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v18 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i64, align 8
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v33, align 4
  store i64 %a2, ptr %v34, align 8
  store i32 0, ptr %v22, align 4
  %t0 = trunc i64 2 to i32
  store i32 %t0, ptr %v22, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v22, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$trailing@HH_J@@YA?AU?$L@H_J@@HH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nested@DH_J@@YA?AU?$L@U?$L@H@@U1@U?$L@_J@@@@DH_J@Z"(i8 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i8, align 1
  %v34 = alloca i32, align 4
  %v35 = alloca i64, align 8
  %v27 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v33, align 1
  store i32 %a1, ptr %v34, align 4
  store i64 %a2, ptr %v35, align 8
  store i32 0, ptr %v27, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = trunc i64 %t1 to i32
  store i32 %t2, ptr %v27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v27, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$nested@DH_J@@YA?AU?$L@U?$L@H@@U1@U?$L@_J@@@@DH_J@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

