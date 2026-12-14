target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [56 x i8], align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca [32 x i8], align 8
  %v31 = alloca ptr, align 8
  %t0 = call ptr @"??0Diamond@@QEAA@XZ"(ptr %v27, i32 1)
  %t1 = icmp eq ptr %v27, null
  %t2 = getelementptr inbounds i8, ptr %v27, i64 16
  %t3 = select i1 %t1, ptr null, ptr %t2
  store ptr %t3, ptr %v28, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %t9)
  store i32 %t13, ptr %v29, align 4
  %t14 = call ptr @"??0M1@@QEAA@XZ"(ptr %v30, i32 1)
  store ptr %v30, ptr %v31, align 8
  %t15 = load i32, ptr %v29, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = load ptr, ptr %v31, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t21
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds ptr, ptr %t23, i64 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = call i32 %t25(ptr %t22)
  %t27 = add nsw i32 %t16, %t26
  %t28 = getelementptr inbounds i8, ptr %v30, i64 16
  call void @"??1VB@@UEAA@XZ"(ptr %t28)
  %t29 = getelementptr inbounds i8, ptr %v27, i64 16
  %t30 = getelementptr inbounds i8, ptr %v27, i64 40
  call void @"??1VB@@UEAA@XZ"(ptr %t30)
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Diamond@@7BM2@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Diamond@@7BM1@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_7VB@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t2, align 4
  br label %L2
L2:
  %t3 = call ptr @"??0M2@@QEAA@XZ"(ptr %this, i32 0)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0M1@@QEAA@XZ"(ptr %t4, i32 0)
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7Diamond@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 9, ptr %t11, align 4
  ret ptr %this
}

$"??0Diamond@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M1@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M1@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7VB@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 7, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7M1@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t7, align 4
  ret ptr %this
}

$"??0M1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7VB@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 7, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7M2@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  %t8 = sext i32 2 to i64
  store i64 %t8, ptr %t7, align 8
  ret ptr %this
}

$"??0M2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1VB@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7VB@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1VB@@UEAA@XZ" = comdat any

@"??_7VB@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Q@VB@@UEAAHXZ", ptr @"??_GVB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7VB@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Q@M1@@W7EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call i32 @"?Q@M1@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?Q@M1@@W7EAAHXZ" = comdat any

@"??_7Diamond@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Q@M1@@W7EAAHXZ", ptr @"??_GDiamond@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Diamond@@6B@" = comdat any

@"??_7M1@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Q@M1@@UEAAHXZ", ptr @"??_GM1@@UEAAPEAXI@Z"], comdat, align 8

$"??_7M1@@6B@" = comdat any

@"??_7M2@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?Q@VB@@UEAAHXZ", ptr @"??_GM2@@UEAAPEAXI@Z"], comdat, align 8

$"??_7M2@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GVB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1VB@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDiamond@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  %t1 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1VB@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 56)
  br label %L2
L2:
  ret ptr %start
}

$"??_GDiamond@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GM1@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1VB@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GM1@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GM2@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1VB@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GM2@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Q@VB@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Q@VB@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Q@M1@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

$"?Q@M1@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8Diamond@@7BM2@@@" = comdat any

@"??_8Diamond@@7BM2@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8Diamond@@7BM1@@@" = comdat any

@"??_8Diamond@@7BM1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8M1@@7B@" = comdat any

@"??_8M1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8M2@@7B@" = comdat any

@"??_8M2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

