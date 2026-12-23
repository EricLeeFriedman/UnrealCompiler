target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [32 x i8], align 8
  %v47 = alloca [32 x i8], align 8
  %v48 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Last@@QEAA@XZ"(ptr %v46, i32 1)
  %t1 = call ptr @"??0First@@QEAA@XZ"(ptr %v47, i32 1)
  store i32 1, ptr %v48, align 4
  %t2 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?call@Last@@QEAAHXZ"(ptr %v46)
  %t4 = call i32 @"?through_this@Last@@QEAAHXZ"(ptr %v46)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?stat@Last@@QEAAHXZ"(ptr %v46)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?num@Last@@QEAAHXZ"(ptr %v46)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?field@Last@@QEAAHXZ"(ptr %v46)
  %t14 = add nsw i32 %t12, %t13
  %t15 = getelementptr inbounds i8, ptr %v46, i64 8
  %t16 = call i32 @"?f@Mid@@QEAAHXZ"(ptr %t15)
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v46, i64 16
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"?call@First@@QEAAHXZ"(ptr %v47)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?field@First@@QEAAHXZ"(ptr %v47)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?call@Under@@QEAAHXZ"(ptr %v48)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?s@Mid@@SAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = add nsw i32 %t28, 2
  ret i32 %t29
}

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

define linkonce_odr dso_local i32 @"?f@Direct@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@Direct@@QEAAHXZ" = comdat any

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

$"??_8Mid@@7B@" = comdat any

@"??_8Mid@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

