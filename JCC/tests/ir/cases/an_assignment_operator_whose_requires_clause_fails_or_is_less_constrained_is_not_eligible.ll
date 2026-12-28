target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  store i32 0, ptr %v46, align 4
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 0
  %t2 = load i32, ptr %v46, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v46, align 4
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 1
  %t6 = load i32, ptr %v46, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v46, align 4
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 2
  %t10 = load i32, ptr %v46, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v46, align 4
  %t12 = zext i1 false to i32
  %t13 = shl i32 %t12, 3
  %t14 = load i32, ptr %v46, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v46, align 4
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 4
  %t18 = load i32, ptr %v46, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v46, align 4
  %t20 = zext i1 false to i32
  %t21 = shl i32 %t20, 5
  %t22 = load i32, ptr %v46, align 4
  %t23 = or i32 %t22, %t21
  store i32 %t23, ptr %v46, align 4
  %t24 = zext i1 false to i32
  %t25 = shl i32 %t24, 6
  %t26 = load i32, ptr %v46, align 4
  %t27 = or i32 %t26, %t25
  store i32 %t27, ptr %v46, align 4
  %t28 = zext i1 false to i32
  %t29 = shl i32 %t28, 7
  %t30 = load i32, ptr %v46, align 4
  %t31 = or i32 %t30, %t29
  store i32 %t31, ptr %v46, align 4
  %t32 = zext i1 true to i32
  %t33 = shl i32 %t32, 8
  %t34 = load i32, ptr %v46, align 4
  %t35 = or i32 %t34, %t33
  store i32 %t35, ptr %v46, align 4
  %t36 = zext i1 false to i32
  %t37 = shl i32 %t36, 9
  %t38 = load i32, ptr %v46, align 4
  %t39 = or i32 %t38, %t37
  store i32 %t39, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 1, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 2, ptr %v48, align 4
  %t40 = call ptr @"??4?$Pick@$0A@@@QEAAAEAU0@AEBU0@@Z"(ptr %v47, ptr %v48)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 3, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 4, ptr %v50, align 4
  %t41 = load i32, ptr %v50, align 4
  store i32 %t41, ptr %v49, align 4
  %t42 = load i32, ptr %v46, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = load i32, ptr %v47, align 4
  %t45 = add nsw i32 %t43, %t44
  %t46 = load i32, ptr %v49, align 4
  %t47 = add nsw i32 %t45, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??4?$Pick@$0A@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??4?$Pick@$0A@@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

