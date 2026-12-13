target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [2 x [16 x i8]], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v32, i8 0, i64 32, i1 false)
  %t0 = call i32 @"??$Apply@HN@@YAHPEAUBuf@@@Z"(ptr %v32)
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v28, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v29, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = call ptr @"?GetData@Buf@@QEAAPEADXZ"(ptr %t6)
  %t8 = call ptr @"??0?$View@H@@QEAA@PEAHH@Z"(ptr %v30, ptr %t7, i32 1)
  %t9 = load ptr, ptr %v28, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 2
  %t12 = load ptr, ptr %v30, align 8
  store i32 %t11, ptr %t12, align 4
  %t13 = load ptr, ptr %v30, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %v28, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  %t18 = mul nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v29, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, %t18
  store i32 %t21, ptr %t19, align 4
  %t22 = load ptr, ptr %v28, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %t22, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v25, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v28, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v29, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = call ptr @"?GetData@Buf@@QEAAPEADXZ"(ptr %t6)
  %t8 = call ptr @"??0?$View@N@@QEAA@PEANH@Z"(ptr %v30, ptr %t7, i32 1)
  %t9 = load ptr, ptr %v28, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 2
  %t12 = sitofp i32 %t11 to double
  %t13 = load ptr, ptr %v30, align 8
  store double %t12, ptr %t13, align 8
  %t14 = load ptr, ptr %v30, align 8
  %t15 = load double, ptr %t14, align 8
  %t16 = fptosi double %t15 to i32
  %t17 = load ptr, ptr %v28, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  %t20 = mul nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v29, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, %t20
  store i32 %t23, ptr %t21, align 4
  %t24 = load ptr, ptr %v28, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %t24, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$Apply@HN@@YAHPEAUBuf@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 0, ptr %v28, align 4
  store i32 0, ptr %v29, align 4
  store ptr %v25, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v28, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v29, ptr %t1, align 8
  call void @"lambda.0"(ptr %m0)
  store ptr %v25, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v28, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %v29, ptr %t3, align 8
  call void @"lambda.1"(ptr %m1)
  %t4 = load i32, ptr %v29, align 4
  ret i32 %t4
}

$"??$Apply@HN@@YAHPEAUBuf@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetData@Buf@@QEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?GetData@Buf@@QEAAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@H@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@H@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@N@@QEAA@PEANH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@N@@QEAA@PEANH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

