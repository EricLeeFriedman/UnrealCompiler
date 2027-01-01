target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$$QEA_N@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_m@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_n@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@AEBQEAH@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  store i32 0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v69, align 4
  %t4 = load i32, ptr %v69, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_m@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v69, align 4
  %t8 = load i32, ptr %v69, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_n@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v69, align 4
  %t12 = load i32, ptr %v69, align 4
  %t13 = and i32 %t12, 2147483647
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$r@$$QEA_N@@YAHXZ"() comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 16
  %t2 = call i32 @"??$q@$$QEA_N$$BY02H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul nsw i32 %t4, 16
  %t6 = call i32 @"??$q@$$QEA_NPEAH@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul nsw i32 %t8, 16
  %t10 = call i32 @"??$q@$$QEA_N$$A6AHXZ@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul nsw i32 %t12, 16
  %t14 = call i32 @"??$q@$$QEA_N$$T@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul nsw i32 %t16, 16
  %t18 = call i32 @"??$q@$$QEA_NPEAX@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul nsw i32 %t20, 16
  %t22 = call i32 @"??$q@$$QEA_NW4S@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul nsw i32 %t24, 16
  %t26 = call i32 @"??$q@$$QEA_NW4E@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v64, align 4
  %t28 = load i32, ptr %v64, align 4
  ret i32 %t28
}

$"??$r@$$QEA_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@H@@YAHXZ"() comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 16
  %t2 = call i32 @"??$q@H$$BY02H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul nsw i32 %t4, 16
  %t6 = call i32 @"??$q@HPEAH@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul nsw i32 %t8, 16
  %t10 = call i32 @"??$q@H$$A6AHXZ@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul nsw i32 %t12, 16
  %t14 = call i32 @"??$q@H$$T@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul nsw i32 %t16, 16
  %t18 = call i32 @"??$q@HPEAX@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul nsw i32 %t20, 16
  %t22 = call i32 @"??$q@HW4S@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul nsw i32 %t24, 16
  %t26 = call i32 @"??$q@HW4E@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v64, align 4
  %t28 = load i32, ptr %v64, align 4
  ret i32 %t28
}

$"??$r@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@AEBQEAH@@YAHXZ"() comdat {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 16
  %t2 = call i32 @"??$q@AEBQEAH$$BY02H@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul nsw i32 %t4, 16
  %t6 = call i32 @"??$q@AEBQEAHPEAH@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul nsw i32 %t8, 16
  %t10 = call i32 @"??$q@AEBQEAH$$A6AHXZ@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul nsw i32 %t12, 16
  %t14 = call i32 @"??$q@AEBQEAH$$T@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul nsw i32 %t16, 16
  %t18 = call i32 @"??$q@AEBQEAHPEAX@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul nsw i32 %t20, 16
  %t22 = call i32 @"??$q@AEBQEAHW4S@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul nsw i32 %t24, 16
  %t26 = call i32 @"??$q@AEBQEAHW4E@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v64, align 4
  %t28 = load i32, ptr %v64, align 4
  ret i32 %t28
}

$"??$r@AEBQEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_N$$BY02H@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_N$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_NPEAH@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_NPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_N$$A6AHXZ@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_N$$A6AHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_N$$T@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_N$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_NPEAX@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_NPEAX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_NW4S@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_NW4S@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$$QEA_NW4E@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@$$QEA_NW4E@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$$BY02H@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@H$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@HPEAH@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@HPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$$A6AHXZ@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@H$$A6AHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$$T@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@H$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@HPEAX@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@HPEAX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@HW4S@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@HW4S@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@HW4E@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@HW4E@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAH$$BY02H@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAH$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAHPEAH@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAHPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAH$$A6AHXZ@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAH$$A6AHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAH$$T@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAH$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAHPEAX@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAHPEAX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAHW4S@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAHW4S@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBQEAHW4E@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 2, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 8, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 1 to i64
  %t14 = icmp eq i64 8, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 8, %t15
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

$"??$q@AEBQEAHW4E@@@@YAHXZ" = comdat any

