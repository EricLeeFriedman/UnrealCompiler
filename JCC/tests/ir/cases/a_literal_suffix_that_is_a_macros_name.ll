target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %t0 = call i64 @"??__Kmin@@YA?AUM@@_K@Z"(i64 5)
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = icmp slt i32 3, 4
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i64 @"??__Kms@@YA?AUM@@_K@Z"(i64 6)
  store i64 %t6, ptr %m1, align 8
  %t7 = load i64, ptr %m1, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i64 @"??__Kif@@YA?AUM@@_K@Z"(i64 7)
  store i64 %t10, ptr %m2, align 8
  %t11 = load i64, ptr %m2, align 8
  %t12 = trunc i64 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  %t14 = add nsw i32 %t13, 7
  %t15 = call i32 @"??__Ki@@YAHPEBD_K@Z"(ptr @.str.0, i64 3)
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i64 @"??__Kmin@@YA?AUM@@_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca i64, align 8
  store i64 %a0, ptr %v14, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %v14, align 8
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??__Kmin@@YA?AUM@@_K@Z" = comdat any

define linkonce_odr dso_local i64 @"??__Kms@@YA?AUM@@_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v16 = alloca i64, align 8
  store i64 %a0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %v16, align 8
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??__Kms@@YA?AUM@@_K@Z" = comdat any

define linkonce_odr dso_local i64 @"??__Kif@@YA?AUM@@_K@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca i64, align 8
  store i64 %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %v18, align 8
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??__Kif@@YA?AUM@@_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??__Ki@@YAHPEBD_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  store i64 %a1, ptr %v21, align 8
  %t0 = load i64, ptr %v21, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??__Ki@@YAHPEBD_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

