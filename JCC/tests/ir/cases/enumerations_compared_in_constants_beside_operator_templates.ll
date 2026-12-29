target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 0, ptr %v74, align 4
  store i32 0, ptr %v75, align 4
  store i32 0, ptr %v76, align 4
  store i32 0, ptr %v77, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 %t25, 512
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v75, align 4
  %t29 = load i32, ptr %v74, align 4
  %t30 = call zeroext i1 @"??8@YA_NW4E@?$S@H@@0@Z"(i32 %t29, i32 %t28)
  %t31 = load i32, ptr %v75, align 4
  %t32 = load i32, ptr %v74, align 4
  %t33 = call zeroext i1 @"??M@YA_NW4E@?$S@H@@0@Z"(i32 %t32, i32 %t31)
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 2
  %t36 = zext i1 %t30 to i32
  %t37 = add nsw i32 %t36, %t35
  %t38 = load i32, ptr %v76, align 4
  %t39 = load i32, ptr %v76, align 4
  %t40 = call zeroext i1 @"??9@YA_NW4C@?$S@H@@0@Z"(i32 %t39, i32 %t38)
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 4
  %t43 = add nsw i32 %t37, %t42
  %t44 = load i32, ptr %v77, align 4
  %t45 = load i32, ptr %v77, align 4
  %t46 = icmp eq i32 %t44, %t45
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 8
  %t49 = add nsw i32 %t43, %t48
  %t50 = load i32, ptr %v77, align 4
  %t51 = load i32, ptr %v77, align 4
  %t52 = icmp slt i32 %t50, %t51
  %t53 = zext i1 %t52 to i32
  %t54 = mul nsw i32 %t53, 16
  %t55 = add nsw i32 %t49, %t54
  %t56 = load i32, ptr %v77, align 4
  %t57 = load i8, ptr %m0, align 1
  %t58 = call zeroext i1 @"??$?8UM@n@@@n@@YA_NUM@0@W4G@0@@Z"(i8 %t57, i32 %t56)
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 %t59, 32
  %t61 = add nsw i32 %t55, %t60
  %t62 = load i32, ptr %v77, align 4
  %t63 = call zeroext i1 @"??$?8W4H@n@@@n@@YA_NW4H@0@W4G@0@@Z"(i32 0, i32 %t62)
  %t64 = zext i1 %t63 to i32
  %t65 = mul nsw i32 %t64, 64
  %t66 = add nsw i32 %t61, %t65
  %t67 = load i32, ptr %v77, align 4
  %t68 = load i32, ptr %v77, align 4
  %t69 = icmp sgt i32 %t67, %t68
  %t70 = zext i1 %t69 to i32
  %t71 = mul nsw i32 %t70, 128
  %t72 = add nsw i32 %t66, %t71
  %t73 = call zeroext i1 @"??$?MAEAUM@n@@AEAW4G@1@@n@@YA_NAEAUM@0@AEAW4G@0@@Z"(ptr %v78, ptr %v77)
  %t74 = zext i1 %t73 to i32
  %t75 = mul nsw i32 %t74, 256
  %t76 = add nsw i32 %t72, %t75
  %t77 = load i32, ptr %v77, align 4
  %t78 = icmp sle i32 %t77, 1
  %t79 = zext i1 %t78 to i32
  %t80 = mul nsw i32 %t79, 512
  %t81 = add nsw i32 %t76, %t80
  store i32 %t81, ptr %v80, align 4
  %t82 = load i32, ptr %v79, align 4
  %t83 = mul nsw i32 %t82, 1024
  %t84 = load i32, ptr %v80, align 4
  %t85 = add nsw i32 %t83, %t84
  ret i32 %t85
}

define linkonce_odr dso_local zeroext i1 @"??8@YA_NW4E@?$S@H@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  ret i1 false
}

$"??8@YA_NW4E@?$S@H@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??M@YA_NW4E@?$S@H@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  ret i1 true
}

$"??M@YA_NW4E@?$S@H@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NW4C@?$S@H@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  ret i1 true
}

$"??9@YA_NW4C@?$S@H@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UM@n@@@n@@YA_NUM@0@W4G@0@@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  store i8 %a0, ptr %v41, align 1
  store i32 %a1, ptr %v42, align 4
  ret i1 false
}

$"??$?8UM@n@@@n@@YA_NUM@0@W4G@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8W4H@n@@@n@@YA_NW4H@0@W4G@0@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  ret i1 false
}

$"??$?8W4H@n@@@n@@YA_NW4H@0@W4G@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?MAEAUM@n@@AEAW4G@1@@n@@YA_NAEAUM@0@AEAW4G@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  ret i1 true
}

$"??$?MAEAUM@n@@AEAW4G@1@@n@@YA_NAEAUM@0@AEAW4G@0@@Z" = comdat any

