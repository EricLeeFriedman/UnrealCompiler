target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?two@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?three@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v25 = alloca [72 x i8], align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v25, i8 0, i64 72, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store ptr @"?one@@YAHXZ", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @"?two@@YAHXZ", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr @"?three@@YAHXZ", ptr %t1, align 8
  call void @"??$add@$02@Tests@@QEAAXAEAY02Q6AHXZ@Z"(ptr %v25, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr @"?three@@YAHXZ", ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @"?one@@YAHXZ", ptr %t2, align 8
  call void @"??$add@$01@Tests@@QEAAXAEAY01Q6AHXZ@Z"(ptr %v25, ptr %m1)
  store i32 0, ptr %v26, align 4
  store i32 0, ptr %v27, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v27, align 4
  %t4 = getelementptr inbounds i8, ptr %v25, i64 64
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp slt i32 %t3, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v26, align 4
  %t8 = mul nsw i32 %t7, 3
  %t9 = load i32, ptr %v27, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %v25, i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13()
  %t15 = add nsw i32 %t8, %t14
  store i32 %t15, ptr %v26, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v27, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v27, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v26, align 4
  %t19 = srem i32 %t18, 251
  %t20 = getelementptr inbounds i8, ptr %v25, i64 64
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local void @"??$add@$02@Tests@@QEAAXAEAY02Q6AHXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp ult i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %v23, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 64
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = sext i32 %t11 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t8, i64 %t14
  store ptr %t7, ptr %t15, align 8
  br label %L3
L3:
  %t16 = load i32, ptr %v23, align 4
  %t17 = add i32 %t16, 1
  store i32 %t17, ptr %v23, align 4
  br label %L1
L4:
  ret void
}

$"??$add@$02@Tests@@QEAAXAEAY02Q6AHXZ@Z" = comdat any

define linkonce_odr dso_local void @"??$add@$01@Tests@@QEAAXAEAY01Q6AHXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp ult i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %v23, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 64
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = sext i32 %t11 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t8, i64 %t14
  store ptr %t7, ptr %t15, align 8
  br label %L3
L3:
  %t16 = load i32, ptr %v23, align 4
  %t17 = add i32 %t16, 1
  store i32 %t17, ptr %v23, align 4
  br label %L1
L4:
  ret void
}

$"??$add@$01@Tests@@QEAAXAEAY01Q6AHXZ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

