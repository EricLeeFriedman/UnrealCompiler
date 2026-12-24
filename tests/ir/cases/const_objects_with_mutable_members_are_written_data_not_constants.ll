target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?X@@3ULazy@@B" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?C@@3UCounter@@B" = internal global [4 x i8] c"\00\00\00\00", align 4

@"?Z@Tabs@@3ULazy@@B" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Resolve@Lazy@@QEBAHXZ"(ptr @"?X@@3ULazy@@B")
  %t1 = call i32 @"?Get@Counter@@QEBAHXZ"(ptr @"?C@@3UCounter@@B")
  %t2 = call i32 @"?Resolve@Lazy@@QEBAHXZ"(ptr @"?X@@3ULazy@@B")
  %t3 = call i32 @"?Resolve@Lazy@@QEBAHXZ"(ptr @"?Z@Tabs@@3ULazy@@B")
  %t4 = mul nsw i32 %t3, 0
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?Resolve@Lazy@@QEBAHXZ"(ptr @"?W@Holder@@2ULazy@@B")
  %t7 = mul nsw i32 %t6, 0
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?Get@Counter@@QEBAHXZ"(ptr @"?C@@3UCounter@@B")
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr @"?X@@3ULazy@@B", i64 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = zext i8 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?Resolve@Lazy@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 63 to i64
  %t3 = lshr i64 %t1, %t2
  %t4 = icmp ne i64 %t3, 0
  %t5 = xor i1 %t4, true
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = sext i32 63 to i64
  %t7 = shl i64 1, %t6
  %t8 = sext i32 42 to i64
  %t9 = or i64 %t7, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  store i64 %t9, ptr %t10, align 8
  br label %L2
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i64, ptr %t11, align 8
  %t13 = sext i32 255 to i64
  %t14 = and i64 %t12, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

$"?Resolve@Lazy@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@Counter@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"?Get@Counter@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [5 x i16] [i16 102, i16 103, i16 104, i16 105, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i16] [i16 106, i16 107, i16 0], align 2

@.str.3 = private unnamed_addr constant [3 x i16] [i16 106, i16 107, i16 0], align 2

$"?W@Holder@@2ULazy@@B" = comdat any

@"?W@Holder@@2ULazy@@B" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @.str.3, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 8

