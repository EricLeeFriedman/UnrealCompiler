target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v137 = alloca [1 x i8], align 1
  %v138 = alloca [1 x i8], align 1
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  %t0 = call i32 @"?stricter@?$Members@H@@QEBAHXZ"(ptr %v137)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?stricter@?$Members@D@@QEBAHXZ"(ptr %v138)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v139, align 4
  %t4 = load i32, ptr %v139, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call i32 @"?denied@?$Members@H@@QEBAHXZ"(ptr %v137)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v139, align 4
  %t8 = load i32, ptr %v139, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = call i32 @"?asked@?$Members@H@@QEBAHXZ"(ptr %v137)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v139, align 4
  %t12 = load i32, ptr %v139, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = call i32 @"?twice@?$Members@H@@QEBAHXZ"(ptr %v137)
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v139, align 4
  %t16 = load i32, ptr %v139, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = call i32 @"?written_out@?$Members@H@@QEAAHXZ"(ptr %v137)
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v139, align 4
  %t20 = load i32, ptr %v139, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = call i32 @"?written_out@?$Members@D@@QEAAHXZ"(ptr %v138)
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v139, align 4
  %t24 = load i32, ptr %v139, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = call ptr @"??0?$Made@H@@QEAA@D@Z"(ptr %m0, i8 97)
  %t27 = load i32, ptr %m0, align 4
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v139, align 4
  %t29 = load i32, ptr %v139, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = call ptr @"??0?$Made@D@@QEAA@D@Z"(ptr %m1, i8 97)
  %t32 = load i32, ptr %m1, align 4
  %t33 = add nsw i32 %t30, %t32
  store i32 %t33, ptr %v139, align 4
  %t34 = mul nsw i32 2, 10
  %t35 = add nsw i32 %t34, 1
  store i32 %t35, ptr %v140, align 4
  %t36 = load i32, ptr %v140, align 4
  %t37 = mul nsw i32 %t36, 10
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %v140, align 4
  %t39 = load i32, ptr %v140, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t40, 2
  store i32 %t41, ptr %v140, align 4
  %t42 = load i32, ptr %v140, align 4
  %t43 = mul nsw i32 %t42, 10
  %t44 = call i32 @"?asked@?$Members@UX@@@@QEBAHXZ"(ptr %m2)
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v140, align 4
  %t46 = call i32 @"??$possible@H@@YAHXZ"()
  store i32 %t46, ptr %v141, align 4
  %t47 = load i32, ptr %v141, align 4
  %t48 = mul i32 %t47, 31
  %t49 = call i32 @"??$possible@D@@YAHXZ"()
  %t50 = add i32 %t48, %t49
  store i32 %t50, ptr %v141, align 4
  %t51 = load i32, ptr %v141, align 4
  %t52 = mul i32 %t51, 31
  %t53 = call i32 @"??$possible@UX@@@@YAHXZ"()
  %t54 = add i32 %t52, %t53
  store i32 %t54, ptr %v141, align 4
  %t55 = load i32, ptr %v141, align 4
  %t56 = mul i32 %t55, 31
  %t57 = call i32 @"??$possible@ULarge@@@@YAHXZ"()
  %t58 = add i32 %t56, %t57
  store i32 %t58, ptr %v141, align 4
  %t59 = load i32, ptr %v141, align 4
  %t60 = mul i32 %t59, 31
  %t61 = call i32 @"??$possible@J@@YAHXZ"()
  %t62 = add i32 %t60, %t61
  store i32 %t62, ptr %v141, align 4
  %t63 = load i32, ptr %v141, align 4
  %t64 = mul i32 %t63, 31
  %t65 = load i32, ptr %v139, align 4
  %t66 = add i32 %t64, %t65
  %t67 = mul i32 %t66, 31
  %t68 = load i32, ptr %v140, align 4
  %t69 = add i32 %t67, %t68
  %t70 = ashr i32 %t69, 1
  ret i32 %t70
}

define linkonce_odr dso_local i32 @"?stricter@?$Members@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?stricter@?$Members@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?stricter@?$Members@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?stricter@?$Members@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?denied@?$Members@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?denied@?$Members@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?asked@?$Members@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?asked@?$Members@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Members@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?twice@?$Members@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?written_out@?$Members@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?written_out@?$Members@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?written_out@?$Members@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?written_out@?$Members@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Made@H@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v66, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Made@H@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Made@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v64, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Made@D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local i32 @"?asked@?$Members@UX@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?asked@?$Members@UX@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$possible@H@@YAHXZ"() comdat {
L0:
  %v121 = alloca i32, align 4
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v121, align 4
  %t1 = load i32, ptr %v121, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v121, align 4
  %t5 = load i32, ptr %v121, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v121, align 4
  %t9 = load i32, ptr %v121, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 true to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v121, align 4
  %t13 = load i32, ptr %v121, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v121, align 4
  %t17 = load i32, ptr %v121, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v121, align 4
  %t21 = load i32, ptr %v121, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v121, align 4
  %t25 = load i32, ptr %v121, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 false to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = load i32, ptr %v121, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v121, align 4
  %t33 = load i32, ptr %v121, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = zext i1 false to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v121, align 4
  %t37 = load i32, ptr %v121, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = zext i1 true to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v121, align 4
  %t41 = load i32, ptr %v121, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = zext i1 false to i32
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v121, align 4
  %t45 = load i32, ptr %v121, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = zext i1 true to i32
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v121, align 4
  %t49 = load i32, ptr %v121, align 4
  ret i32 %t49
}

$"??$possible@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$possible@D@@YAHXZ"() comdat {
L0:
  %v121 = alloca i32, align 4
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v121, align 4
  %t1 = load i32, ptr %v121, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v121, align 4
  %t5 = load i32, ptr %v121, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v121, align 4
  %t9 = load i32, ptr %v121, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v121, align 4
  %t13 = load i32, ptr %v121, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v121, align 4
  %t17 = load i32, ptr %v121, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v121, align 4
  %t21 = load i32, ptr %v121, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v121, align 4
  %t25 = load i32, ptr %v121, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 false to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = load i32, ptr %v121, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v121, align 4
  %t33 = load i32, ptr %v121, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = zext i1 false to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v121, align 4
  %t37 = load i32, ptr %v121, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = zext i1 true to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v121, align 4
  %t41 = load i32, ptr %v121, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = zext i1 false to i32
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v121, align 4
  %t45 = load i32, ptr %v121, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = zext i1 true to i32
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v121, align 4
  %t49 = load i32, ptr %v121, align 4
  ret i32 %t49
}

$"??$possible@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$possible@UX@@@@YAHXZ"() comdat {
L0:
  %v121 = alloca i32, align 4
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v121, align 4
  %t1 = load i32, ptr %v121, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v121, align 4
  %t5 = load i32, ptr %v121, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v121, align 4
  %t9 = load i32, ptr %v121, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v121, align 4
  %t13 = load i32, ptr %v121, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v121, align 4
  %t17 = load i32, ptr %v121, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v121, align 4
  %t21 = load i32, ptr %v121, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v121, align 4
  %t25 = load i32, ptr %v121, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 false to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = load i32, ptr %v121, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v121, align 4
  %t33 = load i32, ptr %v121, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = zext i1 false to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v121, align 4
  %t37 = load i32, ptr %v121, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = zext i1 true to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v121, align 4
  %t41 = load i32, ptr %v121, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = zext i1 false to i32
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v121, align 4
  %t45 = load i32, ptr %v121, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = zext i1 true to i32
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v121, align 4
  %t49 = load i32, ptr %v121, align 4
  ret i32 %t49
}

$"??$possible@UX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$possible@ULarge@@@@YAHXZ"() comdat {
L0:
  %v121 = alloca i32, align 4
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %v121, align 4
  %t1 = load i32, ptr %v121, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v121, align 4
  %t5 = load i32, ptr %v121, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v121, align 4
  %t9 = load i32, ptr %v121, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v121, align 4
  %t13 = load i32, ptr %v121, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v121, align 4
  %t17 = load i32, ptr %v121, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v121, align 4
  %t21 = load i32, ptr %v121, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v121, align 4
  %t25 = load i32, ptr %v121, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 true to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = load i32, ptr %v121, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v121, align 4
  %t33 = load i32, ptr %v121, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = zext i1 true to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v121, align 4
  %t37 = load i32, ptr %v121, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = zext i1 true to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v121, align 4
  %t41 = load i32, ptr %v121, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = zext i1 false to i32
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v121, align 4
  %t45 = load i32, ptr %v121, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = zext i1 true to i32
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v121, align 4
  %t49 = load i32, ptr %v121, align 4
  ret i32 %t49
}

$"??$possible@ULarge@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$possible@J@@YAHXZ"() comdat {
L0:
  %v121 = alloca i32, align 4
  %t0 = zext i1 false to i32
  store i32 %t0, ptr %v121, align 4
  %t1 = load i32, ptr %v121, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v121, align 4
  %t5 = load i32, ptr %v121, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 false to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v121, align 4
  %t9 = load i32, ptr %v121, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 true to i32
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v121, align 4
  %t13 = load i32, ptr %v121, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 true to i32
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v121, align 4
  %t17 = load i32, ptr %v121, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = zext i1 false to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v121, align 4
  %t21 = load i32, ptr %v121, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 true to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v121, align 4
  %t25 = load i32, ptr %v121, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = zext i1 false to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v121, align 4
  %t29 = load i32, ptr %v121, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = zext i1 true to i32
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v121, align 4
  %t33 = load i32, ptr %v121, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = zext i1 false to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v121, align 4
  %t37 = load i32, ptr %v121, align 4
  %t38 = mul nsw i32 %t37, 2
  %t39 = zext i1 true to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v121, align 4
  %t41 = load i32, ptr %v121, align 4
  %t42 = mul nsw i32 %t41, 2
  %t43 = zext i1 false to i32
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v121, align 4
  %t45 = load i32, ptr %v121, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = zext i1 true to i32
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v121, align 4
  %t49 = load i32, ptr %v121, align 4
  ret i32 %t49
}

$"??$possible@J@@YAHXZ" = comdat any

