target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?as_b@@YAPEBUB@@PEBUC@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = select i1 %t1, ptr null, ptr %t2
  ret ptr %t3
}

define dso_local ptr @"?as_b_ref@@YAAEAUB@@AEAUC@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  ret ptr %t1
}

define dso_local ptr @"?same@@YAPEBUC@@PEBU1@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [40 x i8], align 8
  %v31 = alloca i32, align 4
  store ptr @"??_7A@@6B@", ptr %v30, align 8
  %t0 = getelementptr inbounds i8, ptr %v30, i64 16
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  store ptr @"??_7C@@6BA@@@", ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %v30, i64 16
  store ptr @"??_7C@@6BB@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 24
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 32
  store i32 30, ptr %t4, align 4
  %t5 = call ptr @"?as_b@@YAPEBUB@@PEBUC@@@Z"(ptr %v30)
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = call ptr @"?as_b_ref@@YAAEAUB@@AEAUC@@@Z"(ptr %v30)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t9, %t13
  store i32 %t14, ptr %v31, align 4
  %t15 = call ptr @"?as_b@@YAPEBUB@@PEBUC@@@Z"(ptr null)
  %t16 = icmp eq ptr %t15, null
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t18 = load i32, ptr %v31, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v31, align 4
  %t20 = call ptr @"?same@@YAPEBUC@@PEBU1@@Z"(ptr %v30)
  %t21 = icmp eq ptr %t20, %v30
  br i1 %t21, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t22 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t23 = load i32, ptr %v31, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v31, align 4
  %t25 = load i32, ptr %v31, align 4
  ret i32 %t25
}

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Get@A@@UEBAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Other@B@@UEBAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7C@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Get@A@@UEBAHXZ"], comdat, align 8

$"??_7C@@6BA@@@" = comdat any

@"??_7C@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Other@C@@UEBAHXZ"], comdat, align 8

$"??_7C@@6BB@@@" = comdat any

define linkonce_odr dso_local i32 @"?Get@A@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Get@A@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Other@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?Other@B@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Other@C@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Other@C@@UEBAHXZ" = comdat any

