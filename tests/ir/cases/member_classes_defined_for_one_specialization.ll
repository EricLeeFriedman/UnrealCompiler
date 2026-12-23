target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3HA" = dso_local global i32 8, align 4

@"?b@@3HA" = dso_local global i32 4, align 4

@"?c@@3HA" = dso_local global i32 4, align 4

@"?d@@3HA" = dso_local global i32 8, align 4

@"?e@@3HA" = dso_local global i32 1, align 4

@"?f@@3HA" = dso_local global i32 24, align 4

@"?g@@3HA" = dso_local global i32 1, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?f@I@?$In@H@Out@@QEAAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?h@@3HA", align 4
  ret void
}

@"?h@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?i@@3HA" = dso_local global i32 16, align 4

@"?j@@3HA" = dso_local global i32 4, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?a@@3HA", align 4
  %t1 = load i32, ptr @"?b@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?c@@3HA", align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?d@@3HA", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?e@@3HA", align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?f@@3HA", align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr @"?g@@3HA", align 4
  %t17 = mul nsw i32 %t16, 11
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr @"?h@@3HA", align 4
  %t20 = mul nsw i32 %t19, 13
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr @"?i@@3HA", align 4
  %t23 = mul nsw i32 %t22, 17
  %t24 = add nsw i32 %t21, %t23
  %t25 = load i32, ptr @"?j@@3HA", align 4
  %t26 = mul nsw i32 %t25, 19
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"?f@I@?$In@H@Out@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@I@?$In@H@Out@@QEAAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

