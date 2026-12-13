target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?ReadEarly@@YAHXZ"()
  store i32 %t0, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?Enabled@Flags@@2U?$Atomic@_N@@A" = dso_local global [1 x i8] c"\01", align 1

@"?Count@@3U?$Atomic@H@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?Big@@3U?$Atomic@_J@@B" = internal constant [8 x i8] c"\00\00\00\00\00\01\00\00", align 8

define dso_local i32 @"?ReadEarly@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?load@?$Atomic@_N@@QEBA_NXZ"(ptr @"?Enabled@Flags@@2U?$Atomic@_N@@A")
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call i32 @"?load@?$Atomic@H@@QEBAHXZ"(ptr @"?Count@@3U?$Atomic@H@@A")
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i64 @"?load@?$Atomic@_J@@QEBA_JXZ"(ptr @"?Big@@3U?$Atomic@_J@@B")
  %t6 = sext i32 40 to i64
  %t7 = shl i64 1, %t6
  %t8 = icmp eq i64 %t5, %t7
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?twice@?$Integral@H@@QEBAHXZ"(ptr @"?Count@@3U?$Atomic@H@@A")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local zeroext i1 @"?load@?$Atomic@_N@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"?load@?$Atomic@_N@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?load@?$Atomic@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?load@?$Atomic@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?load@?$Atomic@_J@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?load@?$Atomic@_J@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Integral@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@?$Integral@H@@QEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

