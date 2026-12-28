target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %v66 = alloca [32 x i8], align 8
  %v67 = alloca [32 x i8], align 8
  %v68 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0Beside@@QEAA@XZ"(ptr %v66, i32 1)
  %t1 = call ptr @"??0Named@@QEAA@XZ"(ptr %v67, i32 1)
  %t2 = call ptr @"??0Three@@QEAA@XZ"(ptr %v68, i32 1)
  %t3 = call i32 @"?field@Beside@@QEAAHXZ"(ptr %v66)
  %t4 = call i32 @"?lambda@Beside@@QEAAHXZ"(ptr %v66)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?width@Beside@@QEAAHXZ"(ptr %v66)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?call@Named@@QEAAHXZ"(ptr %v67)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?call@Three@@QEAAHXZ"(ptr %v68)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v66, i64 16
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca [32 x i8], align 8
  %v71 = alloca [32 x i8], align 8
  %v72 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Last@@QEAA@XZ"(ptr %v70, i32 1)
  %t1 = call ptr @"??0First@@QEAA@XZ"(ptr %v71, i32 1)
  store i32 1, ptr %v72, align 4
  %t2 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?call@Last@@QEAAHXZ"(ptr %v70)
  %t4 = call i32 @"?through_this@Last@@QEAAHXZ"(ptr %v70)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?stat@Last@@QEAAHXZ"(ptr %v70)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?num@Last@@QEAAHXZ"(ptr %v70)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?field@Last@@QEAAHXZ"(ptr %v70)
  %t14 = add nsw i32 %t12, %t13
  %t15 = getelementptr inbounds i8, ptr %v70, i64 8
  %t16 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t15)
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v70, i64 16
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"?call@First@@QEAAHXZ"(ptr %v71)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?field@First@@QEAAHXZ"(ptr %v71)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?call@Under@@QEAAHXZ"(ptr %v72)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?s@Mid@@SAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = add nsw i32 %t28, 2
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Beside@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Beside@@7BOther@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Beside@@7B?$Temp@H@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0Other@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = call ptr @"??0?$Temp@H@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0Beside@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Named@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Named@@7BOther@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Named@@7BMid@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0Other@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = call ptr @"??0Mid@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0Named@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Three@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Three@@7BDeeper@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Three@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_8Three@@7BOther@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 32
  %t4 = call ptr @"??0Other@@QEAA@XZ"(ptr %t3, i32 0)
  br label %L2
L2:
  %t5 = call ptr @"??0Deeper@@QEAA@XZ"(ptr %this, i32 0)
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = call ptr @"??0Mid@@QEAA@XZ"(ptr %t6, i32 0)
  ret ptr %this
}

$"??0Three@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Last@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Last@@7BOther@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Last@@7BMid@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0Other@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = call ptr @"??0Mid@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0Last@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0First@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8First@@7BMid@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8First@@7BOther@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0Mid@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = call ptr @"??0Other@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0First@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Other@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0Other@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Temp@H@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8?$Temp@H@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 1, ptr %t0, align 4
  br label %L2
L2:
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t1, align 4
  ret ptr %this
}

$"??0?$Temp@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Mid@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 1, ptr %t0, align 4
  br label %L2
L2:
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t1, align 4
  ret ptr %this
}

$"??0Mid@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Deeper@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Deeper@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Deeper@@7BOther@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  %t3 = call ptr @"??0Other@@QEAA@XZ"(ptr %t2, i32 0)
  br label %L2
L2:
  ret ptr %this
}

$"??0Deeper@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?field@Beside@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?field@Beside@@QEAAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = call i32 @"?f@Base@@QEAAHXZ"(ptr %t8)
  %t10 = add nsw i32 %t2, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?lambda@Beside@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

$"?lambda@Beside@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?width@Beside@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?width@Beside@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@Named@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t1)
  ret i32 %t2
}

$"?call@Named@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@Three@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t5)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?call@Three@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@Last@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t1)
  ret i32 %t2
}

$"?call@Last@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?through_this@Last@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t1)
  ret i32 %t2
}

$"?through_this@Last@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?stat@Last@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?s@Mid@@SAHXZ"()
  ret i32 %t0
}

$"?stat@Last@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?num@Last@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?num@Last@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?field@Last@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?field@Last@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Mid@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@Mid@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@First@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?call@First@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?field@First@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?field@First@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@Under@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@Direct@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?call@Under@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@Mid@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?s@Mid@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@Base@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Direct@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@Direct@@QEAAHXZ" = comdat any

$"??_8Beside@@7BOther@@@" = comdat any

@"??_8Beside@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Beside@@7B?$Temp@H@@@" = comdat any

@"??_8Beside@@7B?$Temp@H@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Named@@7BOther@@@" = comdat any

@"??_8Named@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Named@@7BMid@@@" = comdat any

@"??_8Named@@7BMid@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Three@@7BDeeper@@@" = comdat any

@"??_8Three@@7BDeeper@@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 24, i32 32], comdat, align 4

$"??_8Three@@7B@" = comdat any

@"??_8Three@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Three@@7BOther@@@" = comdat any

@"??_8Three@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -8], comdat, align 4

$"??_8Last@@7BOther@@@" = comdat any

@"??_8Last@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Last@@7BMid@@@" = comdat any

@"??_8Last@@7BMid@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8First@@7BMid@@@" = comdat any

@"??_8First@@7BMid@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8First@@7BOther@@@" = comdat any

@"??_8First@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8Other@@7B@" = comdat any

@"??_8Other@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8?$Temp@H@@7B@" = comdat any

@"??_8?$Temp@H@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Mid@@7B@" = comdat any

@"??_8Mid@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Deeper@@7B0@@" = comdat any

@"??_8Deeper@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 8, i32 16], comdat, align 4

$"??_8Deeper@@7BOther@@@" = comdat any

@"??_8Deeper@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -8], comdat, align 4

