target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Test@?A0x7FC3D3CA@@YAHXZ"() {
L0:
  %t0 = call i32 @"strcmp"(ptr @.str.0, ptr @.str.1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"strcmp"(ptr @.str.2, ptr @.str.3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?T2@In@?A0x7FC3D3CA@@YAHXZ"() {
L0:
  %t0 = call i32 @"strcmp"(ptr @.str.4, ptr @.str.5)
  ret i32 %t0
}

define dso_local i32 @"?T3@?A0x7FC3D3CA@N@@YAHXZ"() {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 29, %t0
  %t2 = call i32 @"strcmp"(ptr @.str.6, ptr @.str.7)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Test@?A0x7FC3D3CA@@YAHXZ"()
  %t1 = call i32 @"?m@C@?A0x7FC3D3CA@@QEAAHXZ"(ptr %v25)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?T2@In@?A0x7FC3D3CA@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?T3@?A0x7FC3D3CA@N@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?m@C@?A0x7FC3D3CA@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"strcmp"(ptr @.str.8, ptr @.str.9)
  ret i32 %t0
}

$"?m@C@?A0x7FC3D3CA@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::Test\00", align 1

@.str.1 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::Test\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"Test\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"Test\00", align 1

@.str.4 = private unnamed_addr constant [30 x i8] c"(anonymous namespace)::In::T2\00", align 1

@.str.5 = private unnamed_addr constant [30 x i8] c"(anonymous namespace)::In::T2\00", align 1

@.str.6 = private unnamed_addr constant [29 x i8] c"N::(anonymous namespace)::T3\00", align 1

@.str.7 = private unnamed_addr constant [29 x i8] c"N::(anonymous namespace)::T3\00", align 1

@.str.8 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::C::m\00", align 1

@.str.9 = private unnamed_addr constant [28 x i8] c"(anonymous namespace)::C::m\00", align 1

declare dso_local i32 @"strcmp"(ptr, ptr)

