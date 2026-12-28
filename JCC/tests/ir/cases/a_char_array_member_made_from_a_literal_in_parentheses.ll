target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v18, i32 3)
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %v18, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %v18, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t3 to i32
  %t8 = sext i8 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = sext i32 2 to i64
  %t11 = getelementptr inbounds i8, ptr %v18, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  %t15 = sext i32 3 to i64
  %t16 = getelementptr inbounds i8, ptr %v18, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  %t20 = sext i32 4 to i64
  %t21 = getelementptr inbounds i8, ptr %v18, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t19, %t23
  %t25 = getelementptr inbounds i8, ptr %v18, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.0, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v15, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  store i8 72, ptr %t6, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"hey\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

