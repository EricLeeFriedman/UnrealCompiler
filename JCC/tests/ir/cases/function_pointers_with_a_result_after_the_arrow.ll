target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?none@@3P6AHH@ZEA" = dso_local global ptr null, align 8

@"?some@@3P6AHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"?twice@@YAHH@Z" }>, align 8

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store ptr null, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"?none@@3P6AHH@ZEA", align 8
  %t3 = icmp eq ptr %t2, null
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  store ptr @"?twice@@YAHH@Z", ptr %v23, align 8
  br label %L4
L4:
  %t5 = load ptr, ptr %v23, align 8
  store ptr %t5, ptr @"?none@@3P6AHH@ZEA", align 8
  store ptr null, ptr %v24, align 8
  store ptr null, ptr %v25, align 8
  %t6 = load ptr, ptr %v25, align 8
  %t7 = icmp eq ptr %t6, null
  %t8 = zext i1 %t7 to i32
  store i32 %t8, ptr %v26, align 4
  store ptr @"?get@S@@QEAAHXZ", ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 5, ptr %v27, align 4
  %t9 = load ptr, ptr %v23, align 8
  %t10 = call i32 %t9(i32 1)
  %t11 = load ptr, ptr @"?none@@3P6AHH@ZEA", align 8
  %t12 = call i32 %t11(i32 10)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr @"?some@@3P6AHH@ZEA", align 8
  %t15 = call i32 %t14(i32 100)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v26, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v25, align 8
  %t21 = call i32 %t20(ptr %v27)
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t19, %t22
  %t24 = sext i32 8 to i64
  %t25 = icmp eq i64 8, %t24
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"?get@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@S@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

