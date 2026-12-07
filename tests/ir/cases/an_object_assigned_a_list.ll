target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 2
  %m2 = alloca [4 x i8], align 2
  %v27 = alloca [20 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 20, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v27, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 7, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v27, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %m0, i64 8, i1 false)
  store i32 5, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 2 %m1, i8 0, i64 4, i1 false)
  %t4 = load i32, ptr %v28, align 4
  %t5 = trunc i32 %t4 to i16
  store i16 %t5, ptr %m1, align 2
  %t6 = getelementptr inbounds i8, ptr %m1, i64 2
  %t7 = load i32, ptr %v28, align 4
  %t8 = mul nsw i32 %t7, 2
  %t9 = trunc i32 %t8 to i16
  store i16 %t9, ptr %t6, align 2
  %t10 = call ptr @"?plane@Holder@@QEAAAEAUPlane@@H@Z"(ptr %v27, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t10, ptr align 2 %m1, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %m2, i8 0, i64 4, i1 false)
  %t11 = call ptr @"?plane@Holder@@QEAAAEAUPlane@@H@Z"(ptr %v27, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t11, ptr align 2 %m2, i64 4, i1 false)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v27, i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v27, i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 2
  %t20 = load i16, ptr %t19, align 2
  %t21 = sext i16 %t20 to i32
  %t22 = mul nsw i32 %t21, 10
  %t23 = sext i16 %t15 to i32
  %t24 = add nsw i32 %t23, %t22
  %t25 = getelementptr inbounds i8, ptr %v27, i64 12
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr %v29, align 4
  call void @"?clear@Holder@@QEAAXXZ"(ptr %v27)
  %t29 = load i32, ptr %v29, align 4
  %t30 = getelementptr inbounds i8, ptr %v27, i64 12
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  %t33 = getelementptr inbounds i8, ptr %v27, i64 12
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  %t35 = load i8, ptr %t34, align 1
  %t36 = trunc i8 %t35 to i1
  br i1 %t36, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t37 = phi i32 [ 5000, %L1 ], [ 0, %L2 ]
  %t38 = add nsw i32 %t32, %t37
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"?plane@Holder@@QEAAAEAUPlane@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"?plane@Holder@@QEAAAEAUPlane@@H@Z" = comdat any

define linkonce_odr dso_local void @"?clear@Holder@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"?clear@Holder@@QEAAXXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

