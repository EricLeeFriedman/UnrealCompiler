target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca [16 x i8], align 4
  %v45 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 16, i1 false)
  store i32 1, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t0, i8 0, i64 6, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v44, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  store i32 1, ptr %v45, align 4
  %t2 = getelementptr inbounds i8, ptr %v45, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t2, i8 0, i64 6, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v45, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 2, ptr %t3, align 4
  %t4 = call i32 @"?plain@S@@QEBAHXZ"(ptr %v44)
  %t5 = call i32 @"?changing@S@@QEAAHXZ"(ptr %v45)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$with@D@S@@QEBAHXZ"(ptr %v44)
  %t9 = mul nsw i32 %t8, 1000000
  %t10 = add nsw i32 %t7, %t9
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t11 = trunc i32 1 to i8
  store i8 %t11, ptr %m0, align 1
  %t12 = call i32 @"?f@?$Of@D@@QEBAHXZ"(ptr %m0)
  %t13 = mul nsw i32 %t12, 100000000
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"?plain@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 20
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 40
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 80
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 160
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 320
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 640
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

$"?plain@S@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?changing@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 6 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"?changing@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$with@D@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$with@D@S@@QEBAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@?$Of@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca i8, align 1
  %v42 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 5 to i8
  store i8 %t0, ptr %v41, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load i8, ptr %v41, align 1
  %t3 = call i32 @"lambda.0"(ptr %v42)
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i8 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"?f@?$Of@D@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

