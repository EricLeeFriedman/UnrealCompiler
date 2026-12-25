target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?h@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?k@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?v@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [8 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca [1 x i8], align 1
  %v94 = alloca [1 x i8], align 1
  %v95 = alloca [8 x i8], align 4
  %v96 = alloca [1 x i8], align 1
  %v97 = alloca [1 x i8], align 1
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca i32, align 4
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 8, i1 false)
  store i32 0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$f@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %v87)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v99, align 4
  %t4 = load i32, ptr %v99, align 4
  %t5 = mul nsw i32 %t4, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v92, i64 1, i1 false)
  %t6 = load i8, ptr %m0, align 1
  %t7 = call i32 (...) @"?f@@YAHZZ"(i8 %t6)
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v99, align 4
  %t9 = load i32, ptr %v99, align 4
  %t10 = mul nsw i32 %t9, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v93, i64 1, i1 false)
  %t11 = load i8, ptr %m1, align 1
  %t12 = call i32 (...) @"?f@@YAHZZ"(i8 %t11)
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v99, align 4
  %t14 = load i32, ptr %v99, align 4
  %t15 = mul nsw i32 %t14, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v94, i64 1, i1 false)
  %t16 = load i8, ptr %m2, align 1
  %t17 = call i32 (...) @"?f@@YAHZZ"(i8 %t16)
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v99, align 4
  %t19 = load i32, ptr %v99, align 4
  %t20 = mul nsw i32 %t19, 3
  %t21 = call i32 @"??$f@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %v91)
  %t22 = add nsw i32 %t20, %t21
  store i32 %t22, ptr %v99, align 4
  %t23 = load i32, ptr %v99, align 4
  %t24 = mul nsw i32 %t23, 3
  %t25 = call i32 @"??$f@UDerT@@H@@YAHAEBU?$DerT@H@@@Z"(ptr %v95)
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v99, align 4
  %t27 = load i32, ptr %v99, align 4
  %t28 = mul nsw i32 %t27, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v90, i64 1, i1 false)
  %t29 = load i8, ptr %m3, align 1
  %t30 = call i32 (...) @"?f@@YAHZZ"(i8 %t29)
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v99, align 4
  %t32 = load i32, ptr %v99, align 4
  %t33 = mul nsw i32 %t32, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %v89, i64 1, i1 false)
  %t34 = load i8, ptr %m4, align 1
  %t35 = call i32 (...) @"?f@@YAHZZ"(i8 %t34)
  %t36 = add nsw i32 %t33, %t35
  store i32 %t36, ptr %v99, align 4
  store i32 0, ptr %v100, align 4
  %t37 = load i32, ptr %v100, align 4
  %t38 = mul nsw i32 %t37, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v87, i64 4, i1 false)
  %t39 = load i32, ptr %m5, align 4
  %t40 = call i32 (...) @"?g@@YAHZZ"(i32 %t39)
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v100, align 4
  %t42 = load i32, ptr %v100, align 4
  %t43 = mul nsw i32 %t42, 3
  %t44 = call i32 @"??$g@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %v88)
  %t45 = add nsw i32 %t43, %t44
  store i32 %t45, ptr %v100, align 4
  %t46 = load i32, ptr %v100, align 4
  %t47 = mul nsw i32 %t46, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v93, i64 1, i1 false)
  %t48 = load i8, ptr %m6, align 1
  %t49 = call i32 (...) @"?g@@YAHZZ"(i8 %t48)
  %t50 = add nsw i32 %t47, %t49
  store i32 %t50, ptr %v100, align 4
  %t51 = load i32, ptr %v100, align 4
  %t52 = mul nsw i32 %t51, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v90, i64 1, i1 false)
  %t53 = load i8, ptr %m7, align 1
  %t54 = call i32 (...) @"?g@@YAHZZ"(i8 %t53)
  %t55 = add nsw i32 %t52, %t54
  store i32 %t55, ptr %v100, align 4
  %t56 = load i32, ptr %v100, align 4
  %t57 = mul nsw i32 %t56, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v92, i64 1, i1 false)
  %t58 = load i8, ptr %m8, align 1
  %t59 = call i32 (...) @"?g@@YAHZZ"(i8 %t58)
  %t60 = add nsw i32 %t57, %t59
  store i32 %t60, ptr %v100, align 4
  %t61 = load i32, ptr %v100, align 4
  %t62 = mul nsw i32 %t61, 3
  %t63 = call i32 @"??$h@UOne@@H@@YAHPEBU?$One@H@@@Z"(ptr %v91)
  %t64 = add nsw i32 %t62, %t63
  store i32 %t64, ptr %v100, align 4
  %t65 = load i32, ptr %v100, align 4
  %t66 = mul nsw i32 %t65, 3
  %t67 = call i32 (...) @"?h@@YAHZZ"(ptr %v93)
  %t68 = add nsw i32 %t66, %t67
  store i32 %t68, ptr %v100, align 4
  %t69 = load i32, ptr %v100, align 4
  %t70 = mul nsw i32 %t69, 3
  %t71 = call i32 (...) @"?h@@YAHZZ"(ptr %v92)
  %t72 = add nsw i32 %t70, %t71
  store i32 %t72, ptr %v100, align 4
  %t73 = load i32, ptr %v100, align 4
  %t74 = mul nsw i32 %t73, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m9, ptr align 1 %v97, i64 1, i1 false)
  %t75 = load i8, ptr %m9, align 1
  %t76 = call i32 (...) @"?f@@YAHZZ"(i8 %t75)
  %t77 = add nsw i32 %t74, %t76
  store i32 %t77, ptr %v100, align 4
  store i32 0, ptr %v101, align 4
  %t78 = load i32, ptr %v101, align 4
  %t79 = mul nsw i32 %t78, 3
  %t80 = call i32 @"??$k@UNum@@$02@@YAHAEBU?$Num@$02@@@Z"(ptr %v89)
  %t81 = add nsw i32 %t79, %t80
  store i32 %t81, ptr %v101, align 4
  %t82 = load i32, ptr %v101, align 4
  %t83 = mul nsw i32 %t82, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v87, i64 4, i1 false)
  %t84 = load i32, ptr %m10, align 4
  %t85 = call i32 (...) @"?k@@YAHZZ"(i32 %t84)
  %t86 = add nsw i32 %t83, %t85
  store i32 %t86, ptr %v101, align 4
  %t87 = load i32, ptr %v101, align 4
  %t88 = mul nsw i32 %t87, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m11, ptr align 1 %v90, i64 1, i1 false)
  %t89 = load i8, ptr %m11, align 1
  %t90 = call i32 (...) @"?k@@YAHZZ"(i8 %t89)
  %t91 = add nsw i32 %t88, %t90
  store i32 %t91, ptr %v101, align 4
  %t92 = load i32, ptr %v101, align 4
  %t93 = mul nsw i32 %t92, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m12, ptr align 1 %v93, i64 1, i1 false)
  %t94 = load i8, ptr %m12, align 1
  %t95 = call i32 (...) @"?k@@YAHZZ"(i8 %t94)
  %t96 = add nsw i32 %t93, %t95
  store i32 %t96, ptr %v101, align 4
  %t97 = load i32, ptr %v101, align 4
  %t98 = mul nsw i32 %t97, 3
  %t99 = call i32 @"??$v@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %v87)
  %t100 = add nsw i32 %t98, %t99
  store i32 %t100, ptr %v101, align 4
  %t101 = load i32, ptr %v101, align 4
  %t102 = mul nsw i32 %t101, 3
  %t103 = call i32 @"??$v@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %v88)
  %t104 = add nsw i32 %t102, %t103
  store i32 %t104, ptr %v101, align 4
  %t105 = load i32, ptr %v101, align 4
  %t106 = mul nsw i32 %t105, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m13, ptr align 1 %v90, i64 1, i1 false)
  %t107 = load i8, ptr %m13, align 1
  %t108 = call i32 (...) @"?v@@YAHZZ"(i8 %t107)
  %t109 = add nsw i32 %t106, %t108
  store i32 %t109, ptr %v101, align 4
  %t110 = load i32, ptr %v101, align 4
  %t111 = mul nsw i32 %t110, 3
  %t112 = call i32 @"??$v@UPk@@HD@@YAHAEBU?$Pk@HD@@@Z"(ptr %v97)
  %t113 = add nsw i32 %t111, %t112
  store i32 %t113, ptr %v101, align 4
  %t114 = load i32, ptr %v101, align 4
  %t115 = mul nsw i32 %t114, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m14, ptr align 1 %v93, i64 1, i1 false)
  %t116 = load i8, ptr %m14, align 1
  %t117 = call i32 (...) @"?v@@YAHZZ"(i8 %t116)
  %t118 = add nsw i32 %t115, %t117
  store i32 %t118, ptr %v101, align 4
  %t119 = load i32, ptr %v101, align 4
  %t120 = mul nsw i32 %t119, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m15, ptr align 1 %v98, i64 1, i1 false)
  %t121 = load i8, ptr %m15, align 1
  %t122 = call i32 (...) @"?f@@YAHZZ"(i8 %t121)
  %t123 = add nsw i32 %t120, %t122
  store i32 %t123, ptr %v101, align 4
  %t124 = load i32, ptr %v99, align 4
  %t125 = load i32, ptr %v100, align 4
  %t126 = mul nsw i32 %t125, 7
  %t127 = add nsw i32 %t124, %t126
  %t128 = load i32, ptr %v101, align 4
  %t129 = mul nsw i32 %t128, 101
  %t130 = add nsw i32 %t127, %t129
  ret i32 %t130
}

define linkonce_odr dso_local i32 @"??$f@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@UOne@@H@@YAHAEBU?$One@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UDerT@@H@@YAHAEBU?$DerT@H@@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@UDerT@@H@@YAHAEBU?$DerT@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 1
}

$"??$g@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@UOne@@H@@YAHPEBU?$One@H@@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 1
}

$"??$h@UOne@@H@@YAHPEBU?$One@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UNum@@$02@@YAHAEBU?$Num@$02@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 1
}

$"??$k@UNum@@$02@@YAHAEBU?$Num@$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$v@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 1
}

$"??$v@UOne@@H@@YAHAEBU?$One@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$v@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 1
}

$"??$v@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$v@UPk@@HD@@YAHAEBU?$Pk@HD@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 1
}

$"??$v@UPk@@HD@@YAHAEBU?$Pk@HD@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

