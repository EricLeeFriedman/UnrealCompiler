target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@M@@QEAAHXZ"(ptr %v61)
  %t1 = call i32 @"??$g@E@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$g@H@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = sext i16 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i16 2 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v49 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i8 0 to i32
  %t1 = zext i8 14 to i32
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = zext i8 5 to i32
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i8 2 to i32
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i8 1 to i32
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = mul nsw i32 8, 11
  %t14 = add nsw i32 %t12, %t13
  %t15 = mul nsw i32 4, 13
  %t16 = add nsw i32 %t14, %t15
  %t17 = mul nsw i32 1, 17
  %t18 = add nsw i32 %t16, %t17
  %t19 = mul nsw i32 28, 19
  %t20 = add nsw i32 %t18, %t19
  %t21 = mul nsw i32 1, 23
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"lambda.0"(ptr %v49)
  %t24 = mul nsw i32 %t23, 29
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?h@N@?1??f@M@@QEAAHXZ@QEAAHXZ"(ptr %m1)
  %t27 = mul nsw i32 %t26, 31
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

$"?f@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@E@@YAHXZ"() comdat {
L0:
  %t0 = zext i8 5 to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = zext i8 13 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i8 1 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i8 2 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$g@E@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 5, 1000
  %t1 = mul nsw i32 13, 100
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 4, 10
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"??$g@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@N@?1??f@M@@QEAAHXZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i8 2 to i32
  ret i32 %t0
}

$"?h@N@?1??f@M@@QEAAHXZ@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

