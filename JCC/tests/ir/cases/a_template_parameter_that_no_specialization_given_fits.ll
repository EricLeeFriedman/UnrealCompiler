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
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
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
  %t29 = call i32 @"??$f@UMix@@H@@YAHAEBU?$Mix@H$00@@@Z"(ptr %v90)
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v99, align 4
  %t31 = load i32, ptr %v99, align 4
  %t32 = mul nsw i32 %t31, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v89, i64 1, i1 false)
  %t33 = load i8, ptr %m3, align 1
  %t34 = call i32 (...) @"?f@@YAHZZ"(i8 %t33)
  %t35 = add nsw i32 %t32, %t34
  store i32 %t35, ptr %v99, align 4
  store i32 0, ptr %v100, align 4
  %t36 = load i32, ptr %v100, align 4
  %t37 = mul nsw i32 %t36, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v87, i64 4, i1 false)
  %t38 = load i32, ptr %m4, align 4
  %t39 = call i32 (...) @"?g@@YAHZZ"(i32 %t38)
  %t40 = add nsw i32 %t37, %t39
  store i32 %t40, ptr %v100, align 4
  %t41 = load i32, ptr %v100, align 4
  %t42 = mul nsw i32 %t41, 3
  %t43 = call i32 @"??$g@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %v88)
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v100, align 4
  %t45 = load i32, ptr %v100, align 4
  %t46 = mul nsw i32 %t45, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v93, i64 1, i1 false)
  %t47 = load i8, ptr %m5, align 1
  %t48 = call i32 (...) @"?g@@YAHZZ"(i8 %t47)
  %t49 = add nsw i32 %t46, %t48
  store i32 %t49, ptr %v100, align 4
  %t50 = load i32, ptr %v100, align 4
  %t51 = mul nsw i32 %t50, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v90, i64 1, i1 false)
  %t52 = load i8, ptr %m6, align 1
  %t53 = call i32 (...) @"?g@@YAHZZ"(i8 %t52)
  %t54 = add nsw i32 %t51, %t53
  store i32 %t54, ptr %v100, align 4
  %t55 = load i32, ptr %v100, align 4
  %t56 = mul nsw i32 %t55, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v92, i64 1, i1 false)
  %t57 = load i8, ptr %m7, align 1
  %t58 = call i32 (...) @"?g@@YAHZZ"(i8 %t57)
  %t59 = add nsw i32 %t56, %t58
  store i32 %t59, ptr %v100, align 4
  %t60 = load i32, ptr %v100, align 4
  %t61 = mul nsw i32 %t60, 3
  %t62 = call i32 @"??$h@UOne@@H@@YAHPEBU?$One@H@@@Z"(ptr %v91)
  %t63 = add nsw i32 %t61, %t62
  store i32 %t63, ptr %v100, align 4
  %t64 = load i32, ptr %v100, align 4
  %t65 = mul nsw i32 %t64, 3
  %t66 = call i32 (...) @"?h@@YAHZZ"(ptr %v93)
  %t67 = add nsw i32 %t65, %t66
  store i32 %t67, ptr %v100, align 4
  %t68 = load i32, ptr %v100, align 4
  %t69 = mul nsw i32 %t68, 3
  %t70 = call i32 (...) @"?h@@YAHZZ"(ptr %v92)
  %t71 = add nsw i32 %t69, %t70
  store i32 %t71, ptr %v100, align 4
  %t72 = load i32, ptr %v100, align 4
  %t73 = mul nsw i32 %t72, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v97, i64 1, i1 false)
  %t74 = load i8, ptr %m8, align 1
  %t75 = call i32 (...) @"?f@@YAHZZ"(i8 %t74)
  %t76 = add nsw i32 %t73, %t75
  store i32 %t76, ptr %v100, align 4
  store i32 0, ptr %v101, align 4
  %t77 = load i32, ptr %v101, align 4
  %t78 = mul nsw i32 %t77, 3
  %t79 = call i32 @"??$k@UNum@@$02@@YAHAEBU?$Num@$02@@@Z"(ptr %v89)
  %t80 = add nsw i32 %t78, %t79
  store i32 %t80, ptr %v101, align 4
  %t81 = load i32, ptr %v101, align 4
  %t82 = mul nsw i32 %t81, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v87, i64 4, i1 false)
  %t83 = load i32, ptr %m9, align 4
  %t84 = call i32 (...) @"?k@@YAHZZ"(i32 %t83)
  %t85 = add nsw i32 %t82, %t84
  store i32 %t85, ptr %v101, align 4
  %t86 = load i32, ptr %v101, align 4
  %t87 = mul nsw i32 %t86, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m10, ptr align 1 %v90, i64 1, i1 false)
  %t88 = load i8, ptr %m10, align 1
  %t89 = call i32 (...) @"?k@@YAHZZ"(i8 %t88)
  %t90 = add nsw i32 %t87, %t89
  store i32 %t90, ptr %v101, align 4
  %t91 = load i32, ptr %v101, align 4
  %t92 = mul nsw i32 %t91, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m11, ptr align 1 %v93, i64 1, i1 false)
  %t93 = load i8, ptr %m11, align 1
  %t94 = call i32 (...) @"?k@@YAHZZ"(i8 %t93)
  %t95 = add nsw i32 %t92, %t94
  store i32 %t95, ptr %v101, align 4
  %t96 = load i32, ptr %v101, align 4
  %t97 = mul nsw i32 %t96, 3
  %t98 = call i32 @"??$v@UOne@@H@@YAHAEBU?$One@H@@@Z"(ptr %v87)
  %t99 = add nsw i32 %t97, %t98
  store i32 %t99, ptr %v101, align 4
  %t100 = load i32, ptr %v101, align 4
  %t101 = mul nsw i32 %t100, 3
  %t102 = call i32 @"??$v@UTwo@@HH@@YAHAEBU?$Two@HH@@@Z"(ptr %v88)
  %t103 = add nsw i32 %t101, %t102
  store i32 %t103, ptr %v101, align 4
  %t104 = load i32, ptr %v101, align 4
  %t105 = mul nsw i32 %t104, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m12, ptr align 1 %v90, i64 1, i1 false)
  %t106 = load i8, ptr %m12, align 1
  %t107 = call i32 (...) @"?v@@YAHZZ"(i8 %t106)
  %t108 = add nsw i32 %t105, %t107
  store i32 %t108, ptr %v101, align 4
  %t109 = load i32, ptr %v101, align 4
  %t110 = mul nsw i32 %t109, 3
  %t111 = call i32 @"??$v@UPk@@HD@@YAHAEBU?$Pk@HD@@@Z"(ptr %v97)
  %t112 = add nsw i32 %t110, %t111
  store i32 %t112, ptr %v101, align 4
  %t113 = load i32, ptr %v101, align 4
  %t114 = mul nsw i32 %t113, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m13, ptr align 1 %v93, i64 1, i1 false)
  %t115 = load i8, ptr %m13, align 1
  %t116 = call i32 (...) @"?v@@YAHZZ"(i8 %t115)
  %t117 = add nsw i32 %t114, %t116
  store i32 %t117, ptr %v101, align 4
  %t118 = load i32, ptr %v101, align 4
  %t119 = mul nsw i32 %t118, 3
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m14, ptr align 1 %v98, i64 1, i1 false)
  %t120 = load i8, ptr %m14, align 1
  %t121 = call i32 (...) @"?f@@YAHZZ"(i8 %t120)
  %t122 = add nsw i32 %t119, %t121
  store i32 %t122, ptr %v101, align 4
  %t123 = load i32, ptr %v99, align 4
  %t124 = load i32, ptr %v100, align 4
  %t125 = mul nsw i32 %t124, 7
  %t126 = add nsw i32 %t123, %t125
  %t127 = load i32, ptr %v101, align 4
  %t128 = mul nsw i32 %t127, 101
  %t129 = add nsw i32 %t126, %t128
  ret i32 %t129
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

define linkonce_odr dso_local i32 @"??$f@UMix@@H@@YAHAEBU?$Mix@H$00@@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 1
}

$"??$f@UMix@@H@@YAHAEBU?$Mix@H$00@@@Z" = comdat any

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

