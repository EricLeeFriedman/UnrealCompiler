target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [56 x i8], align 8
  store i32 7, ptr %v37, align 4
  %t0 = call ptr @"??0FFilter@@QEAA@PEAH@Z"(ptr %v38, ptr %v37)
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  store double 0x4000000000000000, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 56, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %v39, i64 16, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v40, i64 16
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 24
  %t4 = call ptr @"??0FSet@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v40, i64 40
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v40, i64 48
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t7, ptr align 8 %v38, i64 8, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v40, i64 8
  %t9 = load double, ptr %t8, align 8
  %t10 = fptosi double %t9 to i32
  %t11 = getelementptr inbounds i8, ptr %v40, i64 16
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v40, i64 24
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v40, i64 40
  %t19 = load i8, ptr %t18, align 1
  %t20 = trunc i8 %t19 to i1
  br i1 %t20, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t21 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t22 = add nsw i32 %t17, %t21
  %t23 = getelementptr inbounds i8, ptr %v40, i64 48
  %t24 = load ptr, ptr %t23, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0FFilter@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FFilter@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FSet@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FSet@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

