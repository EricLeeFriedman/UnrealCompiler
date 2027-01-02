target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?buf@@3PA_JA" = internal global [4 x i64] zeroinitializer, align 16

define dso_local i64 @"?c_0@@YA_KXZ"() {
L0:
  %v408 = alloca i64, align 8
  store i64 549755814399, ptr %v408, align 8
  %t0 = load i64, ptr %v408, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_1@@YA_KXZ"() {
L0:
  %v410 = alloca i64, align 8
  store i64 549755814399, ptr %v410, align 8
  %t0 = load i64, ptr %v410, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_2@@YA_KXZ"() {
L0:
  %v412 = alloca i64, align 8
  store i64 893218980351, ptr %v412, align 8
  %t0 = load i64, ptr %v412, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_3@@YA_KXZ"() {
L0:
  %v414 = alloca i64, align 8
  store i64 1099511627775, ptr %v414, align 8
  %t0 = load i64, ptr %v414, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_4@@YA_KXZ"() {
L0:
  %v416 = alloca i64, align 8
  store i64 0, ptr %v416, align 8
  %t0 = load i64, ptr %v416, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_5@@YA_KXZ"() {
L0:
  %v418 = alloca i64, align 8
  store i64 0, ptr %v418, align 8
  %t0 = load i64, ptr %v418, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_6@@YA_KXZ"() {
L0:
  %v420 = alloca i64, align 8
  store i64 0, ptr %v420, align 8
  %t0 = load i64, ptr %v420, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_7@@YA_KXZ"() {
L0:
  %v422 = alloca i64, align 8
  store i64 549756076031, ptr %v422, align 8
  %t0 = load i64, ptr %v422, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_8@@YA_KXZ"() {
L0:
  %v424 = alloca i64, align 8
  store i64 0, ptr %v424, align 8
  %t0 = load i64, ptr %v424, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_9@@YA_KXZ"() {
L0:
  %v426 = alloca i64, align 8
  store i64 782272429823, ptr %v426, align 8
  %t0 = load i64, ptr %v426, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_10@@YA_KXZ"() {
L0:
  %v428 = alloca i64, align 8
  store i64 1099511627775, ptr %v428, align 8
  %t0 = load i64, ptr %v428, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_12@@YA_KXZ"() {
L0:
  %v430 = alloca i64, align 8
  store i64 0, ptr %v430, align 8
  %t0 = load i64, ptr %v430, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_13@@YA_KXZ"() {
L0:
  %v432 = alloca i64, align 8
  store i64 0, ptr %v432, align 8
  %t0 = load i64, ptr %v432, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_14@@YA_KXZ"() {
L0:
  %v434 = alloca i64, align 8
  store i64 1099511627775, ptr %v434, align 8
  %t0 = load i64, ptr %v434, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_15@@YA_KXZ"() {
L0:
  %v436 = alloca i64, align 8
  store i64 549755813888, ptr %v436, align 8
  %t0 = load i64, ptr %v436, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_16@@YA_KXZ"() {
L0:
  %v438 = alloca i64, align 8
  store i64 0, ptr %v438, align 8
  %t0 = load i64, ptr %v438, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_17@@YA_KXZ"() {
L0:
  %v440 = alloca i64, align 8
  store i64 1099511627775, ptr %v440, align 8
  %t0 = load i64, ptr %v440, align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v442 = alloca i64, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v442, align 8
  %t1 = load i64, ptr %v442, align 8
  %t2 = sext i32 31 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = call i64 @"?c_0@@YA_KXZ"()
  %t5 = add i64 %t3, %t4
  store i64 %t5, ptr %v442, align 8
  %t6 = load i64, ptr %v442, align 8
  %t7 = sext i32 31 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = call i64 @"?c_1@@YA_KXZ"()
  %t10 = add i64 %t8, %t9
  store i64 %t10, ptr %v442, align 8
  %t11 = load i64, ptr %v442, align 8
  %t12 = sext i32 31 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = call i64 @"?c_2@@YA_KXZ"()
  %t15 = add i64 %t13, %t14
  store i64 %t15, ptr %v442, align 8
  %t16 = load i64, ptr %v442, align 8
  %t17 = sext i32 31 to i64
  %t18 = mul i64 %t16, %t17
  %t19 = call i64 @"?c_3@@YA_KXZ"()
  %t20 = add i64 %t18, %t19
  store i64 %t20, ptr %v442, align 8
  %t21 = load i64, ptr %v442, align 8
  %t22 = sext i32 31 to i64
  %t23 = mul i64 %t21, %t22
  %t24 = call i64 @"?c_4@@YA_KXZ"()
  %t25 = add i64 %t23, %t24
  store i64 %t25, ptr %v442, align 8
  %t26 = load i64, ptr %v442, align 8
  %t27 = sext i32 31 to i64
  %t28 = mul i64 %t26, %t27
  %t29 = call i64 @"?c_5@@YA_KXZ"()
  %t30 = add i64 %t28, %t29
  store i64 %t30, ptr %v442, align 8
  %t31 = load i64, ptr %v442, align 8
  %t32 = sext i32 31 to i64
  %t33 = mul i64 %t31, %t32
  %t34 = call i64 @"?c_6@@YA_KXZ"()
  %t35 = add i64 %t33, %t34
  store i64 %t35, ptr %v442, align 8
  %t36 = load i64, ptr %v442, align 8
  %t37 = sext i32 31 to i64
  %t38 = mul i64 %t36, %t37
  %t39 = call i64 @"?c_7@@YA_KXZ"()
  %t40 = add i64 %t38, %t39
  store i64 %t40, ptr %v442, align 8
  %t41 = load i64, ptr %v442, align 8
  %t42 = sext i32 31 to i64
  %t43 = mul i64 %t41, %t42
  %t44 = call i64 @"?c_8@@YA_KXZ"()
  %t45 = add i64 %t43, %t44
  store i64 %t45, ptr %v442, align 8
  %t46 = load i64, ptr %v442, align 8
  %t47 = sext i32 31 to i64
  %t48 = mul i64 %t46, %t47
  %t49 = call i64 @"?c_9@@YA_KXZ"()
  %t50 = add i64 %t48, %t49
  store i64 %t50, ptr %v442, align 8
  %t51 = load i64, ptr %v442, align 8
  %t52 = sext i32 31 to i64
  %t53 = mul i64 %t51, %t52
  %t54 = call i64 @"?c_10@@YA_KXZ"()
  %t55 = add i64 %t53, %t54
  store i64 %t55, ptr %v442, align 8
  %t56 = load i64, ptr %v442, align 8
  %t57 = sext i32 31 to i64
  %t58 = mul i64 %t56, %t57
  %t59 = call i64 @"?c_12@@YA_KXZ"()
  %t60 = add i64 %t58, %t59
  store i64 %t60, ptr %v442, align 8
  %t61 = load i64, ptr %v442, align 8
  %t62 = sext i32 31 to i64
  %t63 = mul i64 %t61, %t62
  %t64 = call i64 @"?c_13@@YA_KXZ"()
  %t65 = add i64 %t63, %t64
  store i64 %t65, ptr %v442, align 8
  %t66 = load i64, ptr %v442, align 8
  %t67 = sext i32 31 to i64
  %t68 = mul i64 %t66, %t67
  %t69 = call i64 @"?c_14@@YA_KXZ"()
  %t70 = add i64 %t68, %t69
  store i64 %t70, ptr %v442, align 8
  %t71 = load i64, ptr %v442, align 8
  %t72 = sext i32 31 to i64
  %t73 = mul i64 %t71, %t72
  %t74 = call i64 @"?c_15@@YA_KXZ"()
  %t75 = add i64 %t73, %t74
  store i64 %t75, ptr %v442, align 8
  %t76 = load i64, ptr %v442, align 8
  %t77 = sext i32 31 to i64
  %t78 = mul i64 %t76, %t77
  %t79 = call i64 @"?c_16@@YA_KXZ"()
  %t80 = add i64 %t78, %t79
  store i64 %t80, ptr %v442, align 8
  %t81 = load i64, ptr %v442, align 8
  %t82 = sext i32 31 to i64
  %t83 = mul i64 %t81, %t82
  %t84 = call i64 @"?c_17@@YA_KXZ"()
  %t85 = add i64 %t83, %t84
  store i64 %t85, ptr %v442, align 8
  %t86 = load i64, ptr %v442, align 8
  %t87 = sext i32 100003 to i64
  %t88 = urem i64 %t86, %t87
  %t89 = trunc i64 %t88 to i32
  ret i32 %t89
}

