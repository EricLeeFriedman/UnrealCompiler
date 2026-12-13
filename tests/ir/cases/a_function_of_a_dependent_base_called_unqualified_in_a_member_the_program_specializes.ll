target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?Validate@?$Translator@UDigestBridge@@@@QEAA_NPEBUNode@@@Z"(ptr %this, ptr %a0) {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v54 = alloca i8, align 1
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v54, align 1
  %t1 = load ptr, ptr %v52, align 8
  call void @"?GetPins@DigestBridge@@SA?AU?$Arr@PEBUPin@@@@PEBUNode@@@Z"(ptr sret([32 x i8]) align 8 %m0, ptr %t1)
  %t2 = call ptr @"?begin@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ"(ptr %m0)
  store ptr %t2, ptr %m1, align 8
  %t3 = call ptr @"?end@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ"(ptr %m0)
  store ptr %t3, ptr %m2, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m1, align 8
  %t5 = load ptr, ptr %m2, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m1, align 8
  %t8 = load ptr, ptr %t7, align 8
  store ptr %t8, ptr %v55, align 8
  %t9 = load ptr, ptr %v55, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %v54, align 1
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t16 = load ptr, ptr %m1, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m1, align 8
  br label %L1
L4:
  %t18 = load i8, ptr %v54, align 1
  %t19 = trunc i8 %t18 to i1
  ret i1 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 0, ptr %t0, align 4
  store i32 0, ptr %v58, align 4
  %t1 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 0, ptr %v59, align 4
  %t2 = getelementptr inbounds i8, ptr %v59, i64 4
  %t3 = call zeroext i1 @"?Validate@?$Translator@UDigestBridge@@@@QEAA_NPEBUNode@@@Z"(ptr %v58, ptr %v57)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = load i32, ptr %v58, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call zeroext i1 @"?Validate@?$Translator@UOtherBridge@@@@QEAA_NPEBUNode@@@Z"(ptr %v59, ptr %v57)
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"?GetPins@DigestBridge@@SA?AU?$Arr@PEBUPin@@@@PEBUNode@@@Z"(ptr sret([32 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  %v31 = alloca [32 x i8], align 8
  store ptr %a0, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %v29, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v31, i64 %t5
  store ptr %t3, ptr %t6, align 8
  %t7 = load ptr, ptr %v29, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %v31, i64 %t12
  store ptr %t10, ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %v31, i64 24
  store i32 2, ptr %t14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v31, i64 32, i1 false)
  ret void
}

$"?GetPins@DigestBridge@@SA?AU?$Arr@PEBUPin@@@@PEBUNode@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  ret ptr %t6
}

$"?end@?$Arr@PEBUPin@@@@QEAAPEAPEBUPin@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Validate@?$Translator@UOtherBridge@@@@QEAA_NPEBUNode@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i1 true
}

$"?Validate@?$Translator@UOtherBridge@@@@QEAA_NPEBUNode@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

