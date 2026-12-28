target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a_@v1@@3PAHA" = dso_local global [56 x i32] zeroinitializer, align 16

@"?a_@b1@@3PAHA" = dso_local global [25 x i32] zeroinitializer, align 16

@"?a_@b2@@3PAHA" = dso_local global [25 x i32] zeroinitializer, align 16

@"?a_@c1@@3PAHA" = dso_local global [25 x i32] zeroinitializer, align 16

@"?a_@c2@@3PAHA" = dso_local global [257 x i32] zeroinitializer, align 16

@"?a_@c3@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 16

@"?a_@c4@@3PAHA" = dso_local global [173 x i32] zeroinitializer, align 16

@"?a_@c5@@3PAHA" = dso_local global [21 x i32] zeroinitializer, align 16

@"?a_@c6@@3PAHA" = dso_local global [72 x i32] zeroinitializer, align 16

@"?a_@h16@@3PAHA" = dso_local global [48808 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@v1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 224, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@b1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 100, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@b2@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 100, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 100, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 1028, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 20, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 692, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 84, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@c6@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 288, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@h16@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = udiv i64 48808, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v186 = alloca i32, align 4
  store i32 0, ptr %v186, align 4
  %t0 = load i32, ptr %v186, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@v1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v186, align 4
  %t4 = load i32, ptr %v186, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@b1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v186, align 4
  %t8 = load i32, ptr %v186, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@b2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v186, align 4
  %t12 = load i32, ptr %v186, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c1@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v186, align 4
  %t16 = load i32, ptr %v186, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v186, align 4
  %t20 = load i32, ptr %v186, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c3@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v186, align 4
  %t24 = load i32, ptr %v186, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c4@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v186, align 4
  %t28 = load i32, ptr %v186, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@c5@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v186, align 4
  %t32 = load i32, ptr %v186, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@c6@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v186, align 4
  %t36 = load i32, ptr %v186, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@h16@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v186, align 4
  %t40 = load i32, ptr %v186, align 4
  ret i32 %t40
}

