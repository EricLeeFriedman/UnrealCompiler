target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@a@@YAHAEBUGlob@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 7
}

define dso_local i32 @"?f3@a@@YAHPEBUGlob@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 7
}

define dso_local i32 @"?f4@a@@YAHAEAUGlob@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 7
}

define dso_local i32 @"?later@a@@YAHAEBUA@1@@Z"(ptr %a0) {
L0:
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  ret i32 1
}

define dso_local i32 @"?g2@a@@YAHUA@1@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v96, align 4
  store i32 %a1, ptr %v97, align 4
  ret i32 2
}

define dso_local i32 @"?later@a@@YAHAEAUA@1@@Z"(ptr %a0) {
L0:
  %v139 = alloca ptr, align 8
  store ptr %a0, ptr %v139, align 8
  ret i32 2
}

define dso_local i32 @"?later@a@@YAH$$QEAUA@1@@Z"(ptr %a0) {
L0:
  %v141 = alloca ptr, align 8
  store ptr %a0, ptr %v141, align 8
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v144 = alloca i32, align 4
  store i32 0, ptr %v144, align 4
  %t0 = load i32, ptr %v144, align 4
  %t1 = mul i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v144, align 4
  %t4 = load i32, ptr %v144, align 4
  %t5 = mul i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v144, align 4
  %t8 = load i32, ptr %v144, align 4
  %t9 = mul i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v144, align 4
  %t12 = load i32, ptr %v144, align 4
  %t13 = mul i32 %t12, 2
  %t14 = zext i1 false to i32
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v144, align 4
  %t16 = load i32, ptr %v144, align 4
  %t17 = mul i32 %t16, 2
  %t18 = zext i1 true to i32
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v144, align 4
  %t20 = load i32, ptr %v144, align 4
  %t21 = mul i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v144, align 4
  %t24 = load i32, ptr %v144, align 4
  %t25 = mul i32 %t24, 2
  %t26 = zext i1 true to i32
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v144, align 4
  %t28 = load i32, ptr %v144, align 4
  %t29 = mul i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v144, align 4
  %t32 = load i32, ptr %v144, align 4
  %t33 = mul i32 %t32, 2
  %t34 = zext i1 false to i32
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v144, align 4
  %t36 = load i32, ptr %v144, align 4
  %t37 = mul i32 %t36, 2
  %t38 = zext i1 false to i32
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v144, align 4
  %t40 = load i32, ptr %v144, align 4
  %t41 = mul i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v144, align 4
  %t44 = load i32, ptr %v144, align 4
  %t45 = mul i32 %t44, 2
  %t46 = zext i1 true to i32
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v144, align 4
  %t48 = load i32, ptr %v144, align 4
  %t49 = mul i32 %t48, 2
  %t50 = zext i1 false to i32
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v144, align 4
  %t52 = load i32, ptr %v144, align 4
  %t53 = mul i32 %t52, 2
  %t54 = zext i1 true to i32
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v144, align 4
  %t56 = load i32, ptr %v144, align 4
  %t57 = mul i32 %t56, 2
  %t58 = zext i1 false to i32
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v144, align 4
  %t60 = load i32, ptr %v144, align 4
  %t61 = mul i32 %t60, 2
  %t62 = zext i1 true to i32
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v144, align 4
  %t64 = load i32, ptr %v144, align 4
  %t65 = mul i32 %t64, 2
  %t66 = zext i1 true to i32
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v144, align 4
  %t68 = load i32, ptr %v144, align 4
  %t69 = mul i32 %t68, 2
  %t70 = zext i1 true to i32
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v144, align 4
  %t72 = load i32, ptr %v144, align 4
  %t73 = mul i32 %t72, 2
  %t74 = zext i1 false to i32
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v144, align 4
  %t76 = load i32, ptr %v144, align 4
  %t77 = mul i32 %t76, 2
  %t78 = zext i1 true to i32
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v144, align 4
  %t80 = load i32, ptr %v144, align 4
  %t81 = mul i32 %t80, 2
  %t82 = call i32 (...) @"??$w@UA@a@@@@YAHZZ"(i32 0)
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v144, align 4
  %t84 = load i32, ptr %v144, align 4
  %t85 = mul i32 %t84, 2
  %t86 = call ptr @"??$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ"()
  %t87 = call i32 @"??$t@AEAU?$Fr@H@a@@@a@@YAHAEAU?$Fr@H@0@@Z"(ptr %t86)
  %t88 = add i32 %t85, %t87
  store i32 %t88, ptr %v144, align 4
  %t89 = load i32, ptr %v144, align 4
  %t90 = mul i32 %t89, 2
  %t91 = call ptr @"??$ref@UA@a@@@@YAAEAUA@a@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t91, i64 4, i1 false)
  %t92 = load i32, ptr %m0, align 4
  %t93 = call i32 @"??$n@$06UA@a@@@a@@YAHUA@0@@Z"(i32 %t92)
  %t94 = add i32 %t90, %t93
  store i32 %t94, ptr %v144, align 4
  %t95 = load i32, ptr %v144, align 4
  %t96 = mul i32 %t95, 2
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t97 = load i32, ptr %m1, align 4
  %t98 = call i32 @"??$plain@UA@a@@@@YAHUA@a@@@Z"(i32 %t97)
  %t99 = add i32 %t96, %t98
  store i32 %t99, ptr %v144, align 4
  %t100 = load i32, ptr %v144, align 4
  ret i32 %t100
}

define linkonce_odr dso_local i32 @"??$w@UA@a@@@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$w@UA@a@@@@YAHZZ" = comdat any

define linkonce_odr dso_local ptr @"??$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ@4PAU12@A", i64 %t1
  ret ptr %t2
}

$"??$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$t@AEAU?$Fr@H@a@@@a@@YAHAEAU?$Fr@H@0@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret i32 8
}

$"??$t@AEAU?$Fr@H@a@@@a@@YAHAEAU?$Fr@H@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$ref@UA@a@@@@YAAEAUA@a@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@UA@a@@@@YAAEAUA@a@@XZ@4PAU12@A", i64 %t1
  ret ptr %t2
}

$"??$ref@UA@a@@@@YAAEAUA@a@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@$06UA@a@@@a@@YAHUA@0@@Z"(i32 %a0) comdat {
L0:
  %v80 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v80, align 4
  ret i32 7
}

$"??$n@$06UA@a@@@a@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$plain@UA@a@@@@YAHUA@a@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v135 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v135, align 4
  %t0 = call ptr @"??$ref@UA@a@@@@YAAEAUA@a@@XZ"()
  %t1 = call i32 @"?later@a@@YAHAEBUA@1@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t3 = call i32 @"?later@a@@YAH$$QEAUA@1@@Z"(ptr %m0)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$plain@UA@a@@@@YAHUA@a@@@Z" = comdat any

$"?t@?1???$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ@4PAU12@A" = comdat any

@"?t@?1???$ref@U?$Fr@H@a@@@@YAAEAU?$Fr@H@a@@XZ@4PAU12@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?t@?1???$ref@UA@a@@@@YAAEAUA@a@@XZ@4PAU12@A" = comdat any

@"?t@?1???$ref@UA@a@@@@YAAEAUA@a@@XZ@4PAU12@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

