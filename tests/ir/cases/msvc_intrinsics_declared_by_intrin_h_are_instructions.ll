target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?Right@@YA_K_K0E@Z"(i64 %a0, i64 %a1, i8 %a2) {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca i64, align 8
  %v31 = alloca i8, align 1
  store i64 %a0, ptr %v29, align 8
  store i64 %a1, ptr %v30, align 8
  store i8 %a2, ptr %v31, align 1
  %t0 = load i64, ptr %v29, align 8
  %t1 = load i64, ptr %v30, align 8
  %t2 = load i8, ptr %v31, align 1
  %t3 = zext i8 %t2 to i64
  %t4 = call i64 @llvm.fshr.i64(i64 %t1, i64 %t0, i64 %t3)
  ret i64 %t4
}

define dso_local i64 @"?Left@@YA_K_K0E@Z"(i64 %a0, i64 %a1, i8 %a2) {
L0:
  %v33 = alloca i64, align 8
  %v34 = alloca i64, align 8
  %v35 = alloca i8, align 1
  store i64 %a0, ptr %v33, align 8
  store i64 %a1, ptr %v34, align 8
  store i8 %a2, ptr %v35, align 1
  %t0 = load i64, ptr %v33, align 8
  %t1 = load i64, ptr %v34, align 8
  %t2 = load i8, ptr %v35, align 1
  %t3 = zext i8 %t2 to i64
  %t4 = call i64 @llvm.fshl.i64(i64 %t1, i64 %t0, i64 %t3)
  ret i64 %t4
}

define dso_local i32 @"?Vendor@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i32], align 4
  %v39 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  %t0 = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 0, i32 0)
  %t1 = extractvalue { i32, i32, i32, i32 } %t0, 0
  %t2 = getelementptr inbounds i8, ptr %v38, i64 0
  store i32 %t1, ptr %t2, align 4
  %t3 = extractvalue { i32, i32, i32, i32 } %t0, 1
  %t4 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = extractvalue { i32, i32, i32, i32 } %t0, 2
  %t6 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 %t5, ptr %t6, align 4
  %t7 = extractvalue { i32, i32, i32, i32 } %t0, 3
  %t8 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 %t7, ptr %t8, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 16, i1 false)
  %t9 = call { i32, i32, i32, i32 } asm "cpuid", "={ax},={bx},={cx},={dx},{ax},{cx}"(i32 0, i32 0)
  %t10 = extractvalue { i32, i32, i32, i32 } %t9, 0
  %t11 = getelementptr inbounds i8, ptr %v39, i64 0
  store i32 %t10, ptr %t11, align 4
  %t12 = extractvalue { i32, i32, i32, i32 } %t9, 1
  %t13 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 %t12, ptr %t13, align 4
  %t14 = extractvalue { i32, i32, i32, i32 } %t9, 2
  %t15 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 %t14, ptr %t15, align 4
  %t16 = extractvalue { i32, i32, i32, i32 } %t9, 3
  %t17 = getelementptr inbounds i8, ptr %v39, i64 12
  store i32 %t16, ptr %t17, align 4
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v38, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v39, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp eq i32 %t21, %t25
  br i1 %t26, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t27 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t27
}

define dso_local zeroext i1 @"?Ticks@@YA_NXZ"() {
L0:
  %t0 = call i64 @llvm.x86.rdtsc()
  %t1 = sext i32 0 to i64
  %t2 = icmp ne i64 %t0, %t1
  ret i1 %t2
}

define dso_local zeroext i1 @"?Teb@@YA_NXZ"() {
L0:
  %t0 = sext i32 48 to i64
  %t1 = inttoptr i64 %t0 to ptr addrspace(256)
  %t2 = load volatile i64, ptr addrspace(256) %t1, align 8
  %t3 = sext i32 0 to i64
  %t4 = icmp ne i64 %t2, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca i64, align 8
  %v45 = alloca i8, align 1
  store i64 81985529216486895, ptr %v43, align 8
  store i64 18364758544493064720, ptr %v44, align 8
  %t0 = load i64, ptr %v44, align 8
  %t1 = load i64, ptr %v43, align 8
  %t2 = trunc i32 8 to i8
  %t3 = call i64 @"?Right@@YA_K_K0E@Z"(i64 %t0, i64 %t1, i8 %t2)
  %t4 = icmp eq i64 %t3, 17293502313129202738
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i64, ptr %v44, align 8
  %t6 = load i64, ptr %v43, align 8
  %t7 = trunc i32 8 to i8
  %t8 = call i64 @"?Left@@YA_K_K0E@Z"(i64 %t5, i64 %t6, i8 %t7)
  %t9 = icmp eq i64 %t8, 2541551405711093758
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load i64, ptr %v44, align 8
  %t12 = load i64, ptr %v43, align 8
  %t13 = trunc i32 72 to i8
  %t14 = call i64 @"?Right@@YA_K_K0E@Z"(i64 %t11, i64 %t12, i8 %t13)
  %t15 = icmp eq i64 %t14, 17293502313129202738
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  %t17 = zext i1 %t16 to i8
  store i8 %t17, ptr %v45, align 1
  %t18 = load i8, ptr %v45, align 1
  %t19 = trunc i8 %t18 to i1
  br i1 %t19, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t20 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t20
}

declare i64 @llvm.fshr.i64(i64, i64, i64)

declare i64 @llvm.fshl.i64(i64, i64, i64)

declare i64 @llvm.x86.rdtsc()

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

