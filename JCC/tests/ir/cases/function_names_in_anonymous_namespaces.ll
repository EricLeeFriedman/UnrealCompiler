target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Test@?A0x74C3D617@@YAHXZ"()
  %t1 = call i32 @"?m@C@?A0x74C3D617@@QEAAHXZ"(ptr %v22)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?T2@In@?A0x74C3D617@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?T3@?A0x74C3D617@N@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?Test@?A0x74C3D617@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.0, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr @.str.1, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = icmp ne i8 %t9, 0
  %t11 = xor i1 %t10, true
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define internal i32 @"?m@C@?A0x74C3D617@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.2, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define internal i32 @"?T2@In@?A0x74C3D617@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.3, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define internal i32 @"?T3@?A0x74C3D617@N@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.4, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = icmp ne i8 %t2, 0
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

@.str.0 = private unnamed_addr constant [28 x i8] c"`anonymous-namespace'::Test\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"Test\00", align 1

@.str.2 = private unnamed_addr constant [28 x i8] c"`anonymous-namespace'::C::m\00", align 1

@.str.3 = private unnamed_addr constant [30 x i8] c"`anonymous-namespace'::In::T2\00", align 1

@.str.4 = private unnamed_addr constant [29 x i8] c"N::`anonymous-namespace'::T3\00", align 1

