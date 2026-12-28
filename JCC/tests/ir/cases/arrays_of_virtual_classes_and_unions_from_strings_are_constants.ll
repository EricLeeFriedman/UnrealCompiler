target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?va@@3PAUV@@A", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 16
  %t9 = getelementptr inbounds i8, ptr @"?pa@@3PAY01UP@@A", i64 %t8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(ptr %t12)
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t6, %t17
  store i32 %t18, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?va@@3PAUV@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"??_7V@@6B@", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"??_7V@@6B@", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 16

@"?pa@@3PAY01UP@@A" = dso_local global <{ ptr, ptr, ptr, ptr }> <{ ptr @"??_7P@@6B@", ptr @"??_7P@@6B@", ptr @"??_7P@@6B@", ptr @"??_7P@@6B@" }>, align 16

@"?vb@@3PAUV@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @"??_7V@@6B@", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"??_7V@@6B@", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 16

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?vc@@3PAUV@@A", i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?vc@@3PAUV@@A", i8 0, i64 16, i1 false)
  store ptr @"??_7V@@6B@", ptr @"?vc@@3PAUV@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?vc@@3PAUV@@A", i64 8
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?vc@@3PAUV@@A", i64 16
  store ptr @"??_7V@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store ptr @"??_7V@@6B@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t4, align 4
  ret void
}

@"?vc@@3PAUV@@A" = dso_local global [48 x i8] zeroinitializer, align 16

@"?u@@3TU@@A" = dso_local global [4 x i8] c"abc\00", align 4

define internal void @"global.init.2"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @"?u2@@3TU@@A", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  store i8 %t2, ptr @"?early_c@@3DA", align 1
  ret void
}

@"?early_c@@3DA" = dso_local global [1 x i8] zeroinitializer, align 1

@"?u2@@3TU@@A" = dso_local global [4 x i8] c"xyz\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr @"?vb@@3PAUV@@A", i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t0, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr @"?vc@@3PAUV@@A", i64 %t11
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(ptr %t12)
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t9, %t17
  %t19 = sext i32 2 to i64
  %t20 = getelementptr inbounds i8, ptr @"?u@@3TU@@A", i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t18, %t23
  %t25 = load i8, ptr @"?early_c@@3DA", align 1
  %t26 = sext i8 %t25 to i32
  %t27 = mul nsw i32 %t26, 1000000
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@V@@UEBAHXZ", ptr @"??_GV@@UEAAPEAXI@Z"], comdat, align 8

$"??_7V@@6B@" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@P@@UEBAHXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GV@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GV@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@V@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@P@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?g@P@@UEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

