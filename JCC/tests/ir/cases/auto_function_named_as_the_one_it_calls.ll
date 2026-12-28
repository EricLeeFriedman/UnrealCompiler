target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?choose@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v40 = alloca i8, align 1
  %v41 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v40, align 1
  store i32 %a1, ptr %v41, align 4
  %t1 = load i8, ptr %v40, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i64 @"?either@@YA@XZ"()
  store i64 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %v41, align 4
  %t5 = call zeroext i1 @"??$match@U?$Either@UOne@@U1@@@@@YA_NHAEBU?$Either@UOne@@U1@@@@Z"(i32 %t4, ptr %m0)
  %t6 = xor i1 %t5, true
  br label %L3
L2:
  %t7 = call i64 @"?either@@YA@XZ"()
  store i64 %t7, ptr %m1, align 4
  %t8 = load i32, ptr %v41, align 4
  %t9 = add nsw i32 %t8, 1
  %t10 = call zeroext i1 @"??$match@U?$Either@UOne@@U1@@@@@YA_NHAEBU?$Either@UOne@@U1@@@@Z"(i32 %t9, ptr %m1)
  %t11 = xor i1 %t10, true
  br label %L3
L3:
  %t12 = phi i1 [ %t6, %L1 ], [ %t11, %L2 ]
  br i1 %t12, label %L4, label %L5
L4:
  ret i32 1
L5:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?choose@@YAH_NH@Z"(i1 zeroext true, i32 1)
  %t1 = call i32 @"?choose@@YAH_NH@Z"(i1 zeroext true, i32 5)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?choose@@YAH_NH@Z"(i1 zeroext false, i32 1)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?choose@@YAH_NH@Z"(i1 zeroext false, i32 7)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?count@@YA@XZ"()
  %t11 = mul nsw i32 10000, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i64 @"?either@@YA@XZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = call i64 @"??$either@UOne@@U1@@@YA?AU?$Either@UOne@@U1@@@AEBUOne@@0@Z"(ptr %m2, ptr %m1)
  store i64 %t0, ptr %m0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

$"?either@@YA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$match@U?$Either@UOne@@U1@@@@@YA_NHAEBU?$Either@UOne@@U1@@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  store i32 %a0, ptr %v33, align 4
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call zeroext i1 @"?match@?$Either@UOne@@U1@@@QEAA_NH@Z"(ptr %t0, i32 %t1)
  ret i1 %t2
}

$"??$match@U?$Either@UOne@@U1@@@@@YA_NHAEBU?$Either@UOne@@U1@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@@YA@XZ"() comdat {
L0:
  %t0 = call i32 @"?count@@YA@H@Z"(i32 4)
  ret i32 %t0
}

$"?count@@YA@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$either@UOne@@U1@@@YA?AU?$Either@UOne@@U1@@@AEBUOne@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v27, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$either@UOne@@U1@@@YA?AU?$Either@UOne@@U1@@@AEBUOne@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?match@?$Either@UOne@@U1@@@QEAA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call zeroext i1 @"?match@One@@QEAA_NH@Z"(ptr %t0, i32 %t1)
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v23, align 4
  %t6 = sub nsw i32 %t5, 1
  %t7 = call zeroext i1 @"?match@One@@QEAA_NH@Z"(ptr %t4, i32 %t6)
  br label %L2
L2:
  %t8 = phi i1 [ true, %L0 ], [ %t7, %L1 ]
  ret i1 %t8
}

$"?match@?$Either@UOne@@U1@@@QEAA_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@@YA@H@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?count@@YA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?match@One@@QEAA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t0, %t2
  ret i1 %t3
}

$"?match@One@@QEAA_NH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

