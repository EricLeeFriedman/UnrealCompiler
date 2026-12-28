target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i8, align 1
  %v17 = alloca i64, align 8
  store i32 1000, ptr %v15, align 4
  %t0 = trunc i32 250 to i8
  store i8 %t0, ptr %v16, align 1
  %t1 = sext i32 40 to i64
  %t2 = shl i64 1, %t1
  store i64 %t2, ptr %v17, align 8
  %t3 = atomicrmw add ptr %v15, i32 7 seq_cst, align 4
  %t4 = add i32 %t3, 7
  %t5 = sext i32 %t4 to i64
  call void @"?take@@YAX_J@Z"(i64 %t5)
  %t6 = atomicrmw sub ptr %v15, i32 100 seq_cst, align 4
  %t7 = sub i32 %t6, 100
  %t8 = sext i32 %t7 to i64
  call void @"?take@@YAX_J@Z"(i64 %t8)
  %t9 = atomicrmw and ptr %v15, i32 4080 seq_cst, align 4
  %t10 = and i32 %t9, 4080
  %t11 = sext i32 %t10 to i64
  call void @"?take@@YAX_J@Z"(i64 %t11)
  %t12 = atomicrmw or ptr %v15, i32 5 seq_cst, align 4
  %t13 = or i32 %t12, 5
  %t14 = sext i32 %t13 to i64
  call void @"?take@@YAX_J@Z"(i64 %t14)
  %t15 = atomicrmw xor ptr %v15, i32 65535 seq_cst, align 4
  %t16 = xor i32 %t15, 65535
  %t17 = sext i32 %t16 to i64
  call void @"?take@@YAX_J@Z"(i64 %t17)
  %t18 = atomicrmw nand ptr %v15, i32 4660 seq_cst, align 4
  %t19 = and i32 %t18, 4660
  %t20 = xor i32 %t19, -1
  %t21 = sext i32 %t20 to i64
  call void @"?take@@YAX_J@Z"(i64 %t21)
  %t22 = atomicrmw nand ptr %v15, i32 119 seq_cst, align 4
  %t23 = sext i32 %t22 to i64
  call void @"?take@@YAX_J@Z"(i64 %t23)
  %t24 = trunc i32 10 to i8
  %t25 = atomicrmw add ptr %v16, i8 %t24 seq_cst, align 1
  %t26 = add i8 %t25, %t24
  %t27 = zext i8 %t26 to i64
  call void @"?take@@YAX_J@Z"(i64 %t27)
  %t28 = sext i32 1 to i64
  %t29 = atomicrmw sub ptr %v17, i64 %t28 seq_cst, align 8
  %t30 = sub i64 %t29, %t28
  call void @"?take@@YAX_J@Z"(i64 %t30)
  %t31 = load i32, ptr %v15, align 4
  %t32 = sext i32 %t31 to i64
  call void @"?take@@YAX_J@Z"(i64 %t32)
  %t33 = load i8, ptr %v16, align 1
  %t34 = zext i8 %t33 to i64
  call void @"?take@@YAX_J@Z"(i64 %t34)
  %t35 = load i64, ptr %v17, align 8
  call void @"?take@@YAX_J@Z"(i64 %t35)
  %t36 = load i32, ptr @"?sum@@3HA", align 4
  ret i32 %t36
}

define internal void @"?take@@YAX_J@Z"(i64 %a0) {
L0:
  %v12 = alloca i64, align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i64, ptr %v12, align 8
  %t3 = load i64, ptr %v12, align 8
  %t4 = sext i32 32 to i64
  %t5 = ashr i64 %t3, %t4
  %t6 = xor i64 %t2, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t1, %t7
  store i32 %t8, ptr @"?sum@@3HA", align 4
  ret void
}

