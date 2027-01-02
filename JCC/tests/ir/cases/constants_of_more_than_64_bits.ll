target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  store i32 0, ptr %v21, align 4
  %t0 = sext i32 0 to i128
  %t1 = icmp sgt i128 9223372036854775808, %t0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v21, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v21, align 4
  br label %L2
L2:
  %t4 = sext i32 0 to i128
  %t5 = icmp sgt i128 18446744073709551614, %t4
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v21, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v21, align 4
  br label %L4
L4:
  %t8 = sext i32 0 to i128
  %t9 = icmp sgt i128 9223372036854775808, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v21, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v21, align 4
  br label %L6
L6:
  %t12 = sext i32 64 to i128
  %t13 = lshr i128 340282366920938463463374607431768211455, %t12
  %t14 = sext i32 0 to i128
  %t15 = icmp ne i128 %t13, %t14
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = load i32, ptr %v21, align 4
  %t17 = or i32 %t16, 8
  store i32 %t17, ptr %v21, align 4
  br label %L8
L8:
  %t18 = sext i32 90 to i128
  %t19 = ashr i128 1267650600228229401496703205376, %t18
  %t20 = sext i32 1024 to i128
  %t21 = icmp eq i128 %t19, %t20
  br i1 %t21, label %L9, label %L10
L9:
  %t22 = load i32, ptr %v21, align 4
  %t23 = or i32 %t22, 16
  store i32 %t23, ptr %v21, align 4
  br label %L10
L10:
  %t24 = sext i32 0 to i128
  %t25 = icmp sgt i128 18446744073709551615, %t24
  br i1 %t25, label %L11, label %L12
L11:
  %t26 = load i32, ptr %v21, align 4
  %t27 = or i32 %t26, 32
  store i32 %t27, ptr %v21, align 4
  br label %L12
L12:
  br i1 true, label %L13, label %L14
L13:
  %t28 = load i32, ptr %v21, align 4
  %t29 = or i32 %t28, 64
  store i32 %t29, ptr %v21, align 4
  br label %L14
L14:
  br i1 false, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v21, align 4
  %t31 = or i32 %t30, 128
  store i32 %t31, ptr %v21, align 4
  br label %L16
L16:
  br i1 true, label %L17, label %L18
L17:
  %t32 = load i32, ptr %v21, align 4
  %t33 = or i32 %t32, 256
  store i32 %t33, ptr %v21, align 4
  br label %L18
L18:
  %t34 = load i128, ptr @"static.22.0", align 16
  %t35 = icmp sgt i128 %t34, 9223372036854775808
  br i1 %t35, label %L19, label %L20
L19:
  %t36 = shl i32 1, 13
  %t37 = load i32, ptr %v21, align 4
  %t38 = or i32 %t37, %t36
  store i32 %t38, ptr %v21, align 4
  br label %L20
L20:
  %t39 = load i32, ptr %v21, align 4
  ret i32 %t39
}

@"static.22.0" = internal constant i128 18446744073709551616, align 16

