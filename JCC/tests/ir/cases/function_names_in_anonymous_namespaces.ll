target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?hash@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  %t11 = urem i32 %t10, 100003
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Test@?A0x74C3D617@@YAHXZ"()
  %t1 = call i32 @"?m@C@?A0x74C3D617@@QEAAHXZ"(ptr %v25)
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
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?m@C@?A0x74C3D617@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.2)
  ret i32 %t0
}

define internal i32 @"?T2@In@?A0x74C3D617@@YAHXZ"() {
L0:
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 %t0
}

define internal i32 @"?T3@?A0x74C3D617@N@@YAHXZ"() {
L0:
  %t0 = call i32 @"?hash@@YAHPEBD@Z"(ptr @.str.4)
  ret i32 %t0
}

@.str.0 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::Test\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"Test\00", align 1

@.str.2 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::C::m\00", align 1

@.str.3 = private unnamed_addr constant [30 x i8] c"(anonymous namespace)::In::T2\00", align 1

@.str.4 = private unnamed_addr constant [29 x i8] c"N::(anonymous namespace)::T3\00", align 1

