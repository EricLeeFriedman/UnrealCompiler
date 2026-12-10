target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHPEAUValue@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 0
  %t9 = load ptr, ptr %t8, align 8
  call void %t9(ptr %t6)
  %t10 = load ptr, ptr %v30, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 0
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13(ptr %t10, i32 3)
  %t15 = load ptr, ptr %v30, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %t16, i64 %t20
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = add nsw i32 %t14, %t25
  ret i32 %t26
}

define dso_local i32 @"?use_base@@YAHAEAUBase@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0)
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [64 x i8], align 8
  %v36 = alloca i32, align 4
  %v37 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0Impl@@QEAA@XZ"(ptr %v35, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v35, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 1, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v35, i64 16
  store i32 0, ptr %t8, align 4
  %t9 = call i32 @"?use@@YAHPEAUValue@@@Z"(ptr %v35)
  store i32 %t9, ptr %v36, align 4
  %t10 = getelementptr inbounds i8, ptr %v35, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  %t16 = call i32 @"?use_base@@YAHAEAUBase@@@Z"(ptr %t15)
  %t17 = mul nsw i32 %t16, 100
  %t18 = load i32, ptr %v36, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v36, align 4
  %t20 = call ptr @"??0Value@@QEAA@XZ"(ptr %v37, i32 1)
  %t21 = getelementptr inbounds i8, ptr %v37, i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t21, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  store i32 5, ptr %t27, align 4
  %t28 = call i32 @"?use@@YAHPEAUValue@@@Z"(ptr %v37)
  %t29 = mul nsw i32 %t28, 10000
  %t30 = load i32, ptr %v36, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v36, align 4
  %t32 = load i32, ptr %v36, align 4
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Impl@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Impl@@7BValue@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Impl@@7BOther@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_7Base@@6B@", ptr %t2, align 8
  br label %L2
L2:
  %t3 = call ptr @"??0Value@@QEAA@XZ"(ptr %this, i32 0)
  %t4 = getelementptr inbounds i8, ptr %this, i64 24
  %t5 = call ptr @"??0Other@@QEAA@XZ"(ptr %t4, i32 0)
  store ptr @"??_7Impl@@6BValue@@@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7Impl@@6BBase@@@", ptr %t11, align 8
  ret ptr %this
}

$"??0Impl@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Value@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Value@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  br label %L2
L2:
  store ptr @"??_7Value@@6B0@@", ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr @"??_7Value@@6BBase@@@", ptr %t7, align 8
  ret ptr %this
}

$"??0Value@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Other@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7Other@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0Other@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?AddRef@Base@@UEAAXXZ", ptr @"?Get@Base@@UEBAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Impl@@6BValue@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Set@Impl@@UEAAHH@Z"], comdat, align 8

$"??_7Impl@@6BValue@@@" = comdat any

@"??_7Impl@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?AddRef@Impl@@UEAAXXZ", ptr @"?Get@Base@@UEBAHXZ"], comdat, align 8

$"??_7Impl@@6BBase@@@" = comdat any

@"??_7Value@@6B0@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Set@Value@@UEAAHH@Z"], comdat, align 8

$"??_7Value@@6B0@@" = comdat any

@"??_7Value@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?AddRef@Base@@UEAAXXZ", ptr @"?Get@Base@@UEBAHXZ"], comdat, align 8

$"??_7Value@@6BBase@@@" = comdat any

@"??_7Other@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?AddRef@Base@@UEAAXXZ", ptr @"?Get@Base@@UEBAHXZ"], comdat, align 8

$"??_7Other@@6B@" = comdat any

define linkonce_odr dso_local void @"?AddRef@Base@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  ret void
}

$"?AddRef@Base@@UEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@Base@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Get@Base@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Set@Impl@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 %t1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?Set@Impl@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"?AddRef@Impl@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -48
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 10
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"?AddRef@Impl@@UEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?Set@Value@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 %t0, ptr %t2, align 4
  %t3 = load i32, ptr %v19, align 4
  ret i32 %t3
}

$"?Set@Value@@UEAAHH@Z" = comdat any

$"??_8Impl@@7BValue@@@" = comdat any

@"??_8Impl@@7BValue@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 40], comdat, align 4

$"??_8Impl@@7BOther@@@" = comdat any

@"??_8Impl@@7BOther@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Value@@7B@" = comdat any

@"??_8Value@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8Other@@7B@" = comdat any

@"??_8Other@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

