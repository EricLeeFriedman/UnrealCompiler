target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kind@@YAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  ret i32 1
}

define dso_local i32 @"?kind@@YAHI@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 2
}

define dso_local i32 @"?kind@@YAH_J@Z"(i64 %a0) {
L0:
  %v44 = alloca i64, align 8
  store i64 %a0, ptr %v44, align 8
  ret i32 3
}

define dso_local i32 @"?kind@@YAH_K@Z"(i64 %a0) {
L0:
  %v46 = alloca i64, align 8
  store i64 %a0, ptr %v46, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 4, %t1
  %t3 = sext i32 5 to i64
  %t4 = mul i64 8, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 7 to i64
  %t7 = mul i64 16, %t6
  %t8 = add i64 %t5, %t7
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %v49, align 4
  %t10 = load i32, ptr %v49, align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = call i64 @"?read@?$Holds@$0BAAAAAAAAAA@@@QEAA_KXZ"(ptr %m0)
  %t13 = sext i32 38 to i64
  %t14 = lshr i64 %t12, %t13
  %t15 = sext i32 %t11 to i64
  %t16 = add i64 %t15, %t14
  %t17 = call i64 @"?read@?$Holds@$0PPPPPPPP@@@QEAA_KXZ"(ptr %m1)
  %t18 = icmp eq i64 %t17, 4294967295
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 2
  %t21 = sext i32 %t20 to i64
  %t22 = add i64 %t16, %t21
  %t23 = trunc i64 %t22 to i32
  store i32 %t23, ptr %v49, align 4
  %t24 = load i32, ptr %v49, align 4
  %t25 = mul nsw i32 %t24, 5
  %t26 = call i32 @"?kind@@YAHI@Z"(i32 4294967295)
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"?kind@@YAH_K@Z"(i64 18446744073709551615)
  %t29 = add nsw i32 %t27, %t28
  %t30 = sext i32 %t29 to i64
  %t31 = add i64 %t30, 8
  %t32 = trunc i64 %t31 to i32
  store i32 %t32, ptr %v49, align 4
  %t33 = load i32, ptr %v49, align 4
  %t34 = mul nsw i32 %t33, 5
  %t35 = call i32 @"?kind@@YAHI@Z"(i32 4000000000)
  %t36 = add nsw i32 %t34, %t35
  %t37 = call i32 @"?kind@@YAH_J@Z"(i64 4000000000)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"?kind@@YAHI@Z"(i32 4294967295)
  %t40 = add nsw i32 %t38, %t39
  %t41 = call i32 @"?kind@@YAHH@Z"(i32 4294967295)
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v49, align 4
  %t43 = load i32, ptr %v49, align 4
  %t44 = mul nsw i32 %t43, 5
  %t45 = sext i32 %t44 to i64
  %t46 = add i64 %t45, 8
  %t47 = add i64 %t46, 4
  %t48 = trunc i64 %t47 to i32
  ret i32 %t48
}

define linkonce_odr dso_local i64 @"?read@?$Holds@$0BAAAAAAAAAA@@@QEAA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i64 1099511627776
}

$"?read@?$Holds@$0BAAAAAAAAAA@@@QEAA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?read@?$Holds@$0PPPPPPPP@@@QEAA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i32 4294967295 to i64
  ret i64 %t0
}

$"?read@?$Holds@$0PPPPPPPP@@@QEAA_KXZ" = comdat any

