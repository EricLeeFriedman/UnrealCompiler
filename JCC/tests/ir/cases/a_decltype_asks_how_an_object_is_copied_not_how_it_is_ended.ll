target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v130 = alloca i32, align 4
  store i32 0, ptr %v130, align 4
  %t0 = call i32 @"??$answers@UCopied@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 511
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v130, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v130, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$answers@URefused@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 384
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v130, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v130, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$answers@UHoldsRefused@@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 384
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v130, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v130, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$answers@UHoldsNeverEnds@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 384
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v130, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v130, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$answers@UOnlyExplicit@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 508
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v130, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v130, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$answers@UPlain@@@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 255
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v130, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v130, align 4
  br label %L12
L12:
  %t24 = load i32, ptr %v130, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$answers@UCopied@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@UCopied@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@URefused@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@URefused@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsRefused@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@UHoldsRefused@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UHoldsNeverEnds@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@UHoldsNeverEnds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UOnlyExplicit@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@UOnlyExplicit@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@UPlain@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  ret i32 %t24
}

$"??$answers@UPlain@@@@YAHXZ" = comdat any

