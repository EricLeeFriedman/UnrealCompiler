target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?over_an_object@@YAHXZ"()
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 11350075, i32 %t0)
  %t2 = call i32 @"?over_its_array@@YAHXZ"()
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 11350075, i32 %t2)
  %t4 = call i32 @"?of_braces@@YAHXZ"()
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 1135075, i32 %t4)
  %t6 = call i32 @"?of_a_temporary@@YAHXZ"()
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 13075, i32 %t6)
  ret i32 0
}

define linkonce_odr dso_local i32 @"?over_an_object@@YAHXZ"() comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store i32 0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m1, ptr %v25, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m0, ptr %v25, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  %t5 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %t4, ptr %v25, i32 3)
  call void @"??1Digit@@QEAA@XZ"(ptr %m1)
  %t6 = call ptr @"?begin@Two@@QEBAPEBUDigit@@XZ"(ptr %m0)
  store ptr %t6, ptr %m2, align 8
  %t7 = call ptr @"?end@Two@@QEBAPEBUDigit@@XZ"(ptr %m0)
  store ptr %t7, ptr %m3, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m2, align 8
  %t9 = load ptr, ptr %m3, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m2, align 8
  store ptr %t11, ptr %v26, align 8
  %t12 = load i32, ptr %v25, align 4
  %t13 = mul nsw i32 %t12, 10
  store i32 %t13, ptr %v25, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m2, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 16
  store ptr %t15, ptr %m2, align 8
  br label %L1
L4:
  %t16 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1Digit@@QEAA@XZ"(ptr %t16)
  call void @"??1Digit@@QEAA@XZ"(ptr %m0)
  %t17 = load i32, ptr %v25, align 4
  ret i32 %t17
}

$"?over_an_object@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?over_its_array@@YAHXZ"() comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 0, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m1, ptr %v28, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m0, ptr %v28, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  %t5 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %t4, ptr %v28, i32 3)
  call void @"??1Digit@@QEAA@XZ"(ptr %m1)
  store ptr %m0, ptr %m2, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 32
  store ptr %t6, ptr %m3, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m2, align 8
  %t8 = load ptr, ptr %m3, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m2, align 8
  store ptr %t10, ptr %v29, align 8
  %t11 = load i32, ptr %v28, align 4
  %t12 = mul nsw i32 %t11, 10
  store i32 %t12, ptr %v28, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  store ptr %t14, ptr %m2, align 8
  br label %L1
L4:
  %t15 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1Digit@@QEAA@XZ"(ptr %t15)
  call void @"??1Digit@@QEAA@XZ"(ptr %m0)
  %t16 = load i32, ptr %v28, align 4
  ret i32 %t16
}

$"?over_its_array@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of_braces@@YAHXZ"() comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  store i32 0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m1, ptr %v31, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m0, ptr %v31, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  %t5 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %t4, ptr %v31, i32 3)
  store ptr %m0, ptr %v32, align 8
  call void @"??1Digit@@QEAA@XZ"(ptr %m1)
  %t6 = load i32, ptr %v31, align 4
  %t7 = mul nsw i32 %t6, 10
  store i32 %t7, ptr %v31, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1Digit@@QEAA@XZ"(ptr %t8)
  call void @"??1Digit@@QEAA@XZ"(ptr %m0)
  %t9 = load i32, ptr %v31, align 4
  ret i32 %t9
}

$"?of_braces@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of_a_temporary@@YAHXZ"() comdat {
L0:
  %m0 = alloca [32 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %m0, ptr %v34, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = call ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %t1, ptr %v34, i32 3)
  store ptr %m0, ptr %v35, align 8
  %t3 = load i32, ptr %v34, align 4
  %t4 = mul nsw i32 %t3, 10
  store i32 %t4, ptr %v34, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @"??1Digit@@QEAA@XZ"(ptr %t5)
  call void @"??1Digit@@QEAA@XZ"(ptr %m0)
  %t6 = load i32, ptr %v34, align 4
  ret i32 %t6
}

$"?of_a_temporary@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Digit@@QEAA@AEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %t13, align 8
  store i32 %t12, ptr %t14, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Digit@@QEAA@AEAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1Digit@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = add nsw i32 %t7, 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %t9, align 8
  store i32 %t8, ptr %t10, align 4
  br label %L1
L1:
  %t11 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Digit@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Two@@QEBAPEBUDigit@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@Two@@QEBAPEBUDigit@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Two@@QEBAPEBUDigit@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@Two@@QEBAPEBUDigit@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

