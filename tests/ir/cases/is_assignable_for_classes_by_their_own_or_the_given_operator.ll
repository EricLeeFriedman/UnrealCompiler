target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v89 = alloca i32, align 4
  %v90 = alloca [16 x i8], align 8
  %v91 = alloca [16 x i8], align 8
  %v92 = alloca [24 x i8], align 8
  %v93 = alloca [24 x i8], align 8
  store i32 0, ptr %v89, align 4
  %t0 = shl i32 1, 0
  %t1 = load i32, ptr %v89, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v89, align 4
  %t3 = shl i32 1, 1
  %t4 = load i32, ptr %v89, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v89, align 4
  %t6 = shl i32 0, 2
  %t7 = load i32, ptr %v89, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v89, align 4
  %t9 = shl i32 0, 3
  %t10 = load i32, ptr %v89, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v89, align 4
  %t12 = shl i32 0, 4
  %t13 = load i32, ptr %v89, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v89, align 4
  %t15 = shl i32 0, 5
  %t16 = load i32, ptr %v89, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v89, align 4
  %t18 = shl i32 0, 6
  %t19 = load i32, ptr %v89, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v89, align 4
  %t21 = shl i32 0, 7
  %t22 = load i32, ptr %v89, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v89, align 4
  %t24 = shl i32 0, 8
  %t25 = load i32, ptr %v89, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v89, align 4
  %t27 = shl i32 1, 9
  %t28 = load i32, ptr %v89, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v89, align 4
  %t30 = shl i32 0, 10
  %t31 = load i32, ptr %v89, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v89, align 4
  %t33 = shl i32 1, 11
  %t34 = load i32, ptr %v89, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v89, align 4
  %t36 = shl i32 1, 12
  %t37 = load i32, ptr %v89, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v89, align 4
  %t39 = shl i32 0, 13
  %t40 = load i32, ptr %v89, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v89, align 4
  %t42 = shl i32 1, 14
  %t43 = load i32, ptr %v89, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v89, align 4
  %t45 = shl i32 1, 15
  %t46 = load i32, ptr %v89, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v89, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v90, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v91, i8 0, i64 16, i1 false)
  %t48 = call ptr @"??4Str@@QEAAAEAU0@AEBU0@@Z"(ptr %v90, ptr %v91)
  %t49 = getelementptr inbounds i8, ptr %v90, i64 8
  %t50 = getelementptr inbounds i8, ptr %v91, i64 8
  %t51 = load i32, ptr %t50, align 4
  store i32 %t51, ptr %t49, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v92, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v92, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v93, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v93, i8 0, i64 16, i1 false)
  %t52 = call ptr @"??4Str@@QEAAAEAU0@AEBU0@@Z"(ptr %v92, ptr %v93)
  %t53 = getelementptr inbounds i8, ptr %v92, i64 8
  %t54 = getelementptr inbounds i8, ptr %v93, i64 8
  %t55 = load i32, ptr %t54, align 4
  store i32 %t55, ptr %t53, align 4
  %t56 = getelementptr inbounds i8, ptr %v92, i64 16
  %t57 = getelementptr inbounds i8, ptr %v93, i64 16
  %t58 = load i32, ptr %t57, align 4
  store i32 %t58, ptr %t56, align 4
  %t59 = load i32, ptr %v89, align 4
  %t60 = getelementptr inbounds i8, ptr %v90, i64 8
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t59, %t61
  %t63 = getelementptr inbounds i8, ptr %v92, i64 16
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t62, %t64
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??4Str@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Str@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

