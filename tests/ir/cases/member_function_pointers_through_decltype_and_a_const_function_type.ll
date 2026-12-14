target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  store i32 4, ptr %v54, align 4
  store ptr @"?GetFName@FB@@QEBAHXZ", ptr %v55, align 8
  store ptr @"?Mut@FB@@QEAAHXZ", ptr %v56, align 8
  store i32 0, ptr %v57, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t3 = phi i32 [ 10, %L7 ], [ 0, %L8 ]
  %t4 = add nsw i32 %t2, %t3
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t5 = phi i32 [ 1, %L10 ], [ 0, %L11 ]
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v58, align 4
  %t7 = load ptr, ptr %v55, align 8
  %t8 = call i64 @"??$Projection@P8FB@@EBAHXZ@@YA?A_PP8FB@@EBAHXZ@Z"(ptr %t7)
  store i64 %t8, ptr %m0, align 8
  %t9 = call i32 @"?kind@?$MF@P8FB@@EBAHXZ@@QEBAHXZ"(ptr %m0)
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v57, align 4
  %t12 = call i32 @"??$Projection@PEQFB@@H@@YA?A_PPEQFB@@H@Z"(i32 %t11)
  store i32 %t12, ptr %m1, align 4
  %t13 = call i32 @"?kind@?$MD@PEQFB@@H@@QEBAHXZ"(ptr %m1)
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v59, align 4
  %t15 = load i32, ptr %v58, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = load i32, ptr %v59, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v55, align 8
  %t21 = call i32 %t20(ptr %v54)
  %t22 = add nsw i32 %t19, %t21
  %t23 = load ptr, ptr %v56, align 8
  %t24 = call i32 %t23(ptr %v54)
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v57, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %v54, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t25, %t29
  ret i32 %t30
}

define linkonce_odr dso_local i32 @"?GetFName@FB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?GetFName@FB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Mut@FB@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?Mut@FB@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$Projection@P8FB@@EBAHXZ@@YA?A_PP8FB@@EBAHXZ@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v50, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$Projection@P8FB@@EBAHXZ@@YA?A_PP8FB@@EBAHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@?$MF@P8FB@@EBAHXZ@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?kind@?$MF@P8FB@@EBAHXZ@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Projection@PEQFB@@H@@YA?A_PPEQFB@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 -1, ptr %m0, align 4
  %t0 = load i32, ptr %v50, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$Projection@PEQFB@@H@@YA?A_PPEQFB@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@?$MD@PEQFB@@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?kind@?$MD@PEQFB@@H@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

