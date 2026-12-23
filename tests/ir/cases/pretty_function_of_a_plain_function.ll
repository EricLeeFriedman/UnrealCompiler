target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?tag@S@@SAXPEAH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = call i32 @"?same@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.0)
  %t1 = load ptr, ptr %v22, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?v@S@@UEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?same@@YAHPEBD0@Z"(ptr @.str.3, ptr @.str.2)
  ret i32 %t0
}

define dso_local i32 @"?get@S@@QEBAHPEBDAEAU1@@Z"(ptr %this, ptr %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = call i32 @"?same@@YAHPEBD0@Z"(ptr @.str.5, ptr @.str.4)
  ret i32 %t0
}

define dso_local i64 @"?measure@N@@YA_KN@Z"(double %a0) {
L0:
  %v29 = alloca double, align 8
  store double %a0, ptr %v29, align 8
  %t0 = call i32 @"?same@@YAHPEBD0@Z"(ptr @.str.7, ptr @.str.6)
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca [8 x i8], align 8
  store i32 0, ptr %v32, align 4
  call void @"?tag@S@@SAXPEAH@Z"(ptr %v32)
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store ptr @"??_7S@@6B@", ptr %v33, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v33, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %v33)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t1, %t6
  %t8 = call i32 @"?get@S@@QEBAHPEBDAEAU1@@Z"(ptr %v33, ptr @.str.8, ptr %v33)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i64 @"?measure@N@@YA_KN@Z"(double 0x3FF0000000000000)
  %t12 = sext i32 %t10 to i64
  %t13 = add i64 %t12, %t11
  %t14 = trunc i64 %t13 to i32
  ret i32 %t14
}

define internal i32 @"?same@@YAHPEBD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v11, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %v12, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t4 to i32
  %t8 = sext i8 %t6 to i32
  %t9 = icmp eq i32 %t7, %t8
  br label %L5
L5:
  %t10 = phi i1 [ false, %L1 ], [ %t9, %L4 ]
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = load ptr, ptr %v11, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v11, align 8
  %t13 = load ptr, ptr %v12, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v12, align 8
  br label %L1
L3:
  %t15 = load ptr, ptr %v11, align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = load ptr, ptr %v12, align 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t16 to i32
  %t20 = sext i8 %t18 to i32
  %t21 = icmp eq i32 %t19, %t20
  %t22 = zext i1 %t21 to i32
  ret i32 %t22
}

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@S@@UEAAHXZ"], comdat, align 8

$"??_7S@@6B@" = comdat any

@.str.0 = private unnamed_addr constant [26 x i8] c"static void S::tag(int *)\00", align 1

@.str.1 = private unnamed_addr constant [26 x i8] c"static void S::tag(int *)\00", align 1

@.str.2 = private unnamed_addr constant [19 x i8] c"virtual int S::v()\00", align 1

@.str.3 = private unnamed_addr constant [19 x i8] c"virtual int S::v()\00", align 1

@.str.4 = private unnamed_addr constant [36 x i8] c"int S::get(const char *, S &) const\00", align 1

@.str.5 = private unnamed_addr constant [36 x i8] c"int S::get(const char *, S &) const\00", align 1

@.str.6 = private unnamed_addr constant [38 x i8] c"unsigned long long N::measure(double)\00", align 1

@.str.7 = private unnamed_addr constant [38 x i8] c"unsigned long long N::measure(double)\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"k\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

