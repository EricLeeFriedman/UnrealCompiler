target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

@"?gb@@3_NA" = dso_local global i8 0, align 1

@"?arr@@3PAHA" = dso_local global [6 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5, i32 6], align 16

@"?gp@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?arr@@3PAHA" }>, align 8

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?s@@YAHH@Z"(i32 %a0) {
L0:
  %v110 = alloca i32, align 4
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v110, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v112, align 4
  store i32 5, ptr @"?g@@3HA", align 4
  store ptr @"?arr@@3PAHA", ptr @"?gp@@3PEAHEA", align 8
  %t4 = zext i1 false to i8
  store i8 %t4, ptr @"?gb@@3_NA", align 1
  %t5 = load i32, ptr %v112, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [1 x i8], align 1
  %m19 = alloca [1 x i8], align 1
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [1 x i8], align 1
  %m22 = alloca [1 x i8], align 1
  %m23 = alloca [1 x i8], align 1
  %m24 = alloca [1 x i8], align 1
  %m25 = alloca [1 x i8], align 1
  %m26 = alloca [1 x i8], align 1
  %m27 = alloca [1 x i8], align 1
  %m28 = alloca [1 x i8], align 1
  %m29 = alloca [1 x i8], align 1
  %m30 = alloca [1 x i8], align 1
  %m31 = alloca [1 x i8], align 1
  %m32 = alloca [1 x i8], align 1
  %m33 = alloca [1 x i8], align 1
  %m34 = alloca [1 x i8], align 1
  %m35 = alloca [1 x i8], align 1
  %m36 = alloca [1 x i8], align 1
  %m37 = alloca [1 x i8], align 1
  %m38 = alloca [1 x i8], align 1
  %m39 = alloca [1 x i8], align 1
  %m40 = alloca [4 x i8], align 4
  %m41 = alloca [4 x i8], align 4
  %m42 = alloca [4 x i8], align 4
  %m43 = alloca [1 x i8], align 1
  %m44 = alloca [1 x i8], align 1
  %m45 = alloca [1 x i8], align 1
  %m46 = alloca [1 x i8], align 1
  %m47 = alloca [1 x i8], align 1
  %m48 = alloca [1 x i8], align 1
  %m49 = alloca [1 x i8], align 1
  %m50 = alloca [1 x i8], align 1
  %m51 = alloca [1 x i8], align 1
  %m52 = alloca [1 x i8], align 1
  %m53 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BR@@QEBAAEAHXZ"(ptr %m0)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = call i32 @"?s@@YAHH@Z"(i32 %t3)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??BI@@QEBAHXZ"(ptr %m1)
  %t6 = call ptr @"??BR@@QEBAAEAHXZ"(ptr %m2)
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = load i32, ptr %t6, align 4
  %t10 = call i32 @"?s@@YAHH@Z"(i32 %t9)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??BI@@QEBAHXZ"(ptr %m3)
  %t12 = call ptr @"??BR@@QEBAAEAHXZ"(ptr %m4)
  %t13 = load i32, ptr %t12, align 4
  %t14 = shl i32 %t13, %t11
  store i32 %t14, ptr %t12, align 4
  %t15 = load i32, ptr %t12, align 4
  %t16 = call i32 @"?s@@YAHH@Z"(i32 %t15)
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call ptr @"??BR@@QEBAAEAHXZ"(ptr %m5)
  %t18 = load i32, ptr %t17, align 4
  %t19 = sitofp i32 %t18 to double
  %t20 = fmul double %t19, 0x4004000000000000
  %t21 = fptosi double %t20 to i32
  store i32 %t21, ptr %t17, align 4
  %t22 = load i32, ptr %t17, align 4
  %t23 = call i32 @"?s@@YAHH@Z"(i32 %t22)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call ptr @"??BRP@@QEBAAEAPEAHXZ"(ptr %m6)
  %t25 = load ptr, ptr %t24, align 8
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  store ptr %t28, ptr %t24, align 8
  %t29 = load ptr, ptr %t24, align 8
  %t30 = ptrtoint ptr %t29 to i64
  %t31 = ptrtoint ptr @"?arr@@3PAHA" to i64
  %t32 = sub i64 %t30, %t31
  %t33 = sdiv exact i64 %t32, 4
  %t34 = trunc i64 %t33 to i32
  %t35 = call i32 @"?s@@YAHH@Z"(i32 %t34)
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call i32 @"??BI@@QEBAHXZ"(ptr %m7)
  %t37 = call ptr @"??BRP@@QEBAAEAPEAHXZ"(ptr %m8)
  %t38 = load ptr, ptr %t37, align 8
  %t39 = sext i32 %t36 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  store ptr %t41, ptr %t37, align 8
  %t42 = load ptr, ptr %t37, align 8
  %t43 = ptrtoint ptr %t42 to i64
  %t44 = ptrtoint ptr @"?arr@@3PAHA" to i64
  %t45 = sub i64 %t43, %t44
  %t46 = sdiv exact i64 %t45, 4
  %t47 = trunc i64 %t46 to i32
  %t48 = call i32 @"?s@@YAHH@Z"(i32 %t47)
  call void @"?told@@YAXH@Z"(i32 %t48)
  %t49 = load i8, ptr %m9, align 1
  %t50 = load i8, ptr %m10, align 1
  %t51 = call i32 @"??$pe@URP@@UFl@@@@YAHURP@@UFl@@@Z"(i8 %t50, i8 %t49)
  %t52 = call i32 @"?s@@YAHH@Z"(i32 %t51)
  call void @"?told@@YAXH@Z"(i32 %t52)
  %t53 = load i8, ptr %m11, align 1
  %t54 = call i32 @"??$pe@URP@@N@@YAHURP@@N@Z"(i8 %t53, double 0x3FF8000000000000)
  %t55 = call i32 @"?s@@YAHH@Z"(i32 %t54)
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = call ptr @"??BR@@QEBAAEAHXZ"(ptr %m12)
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t57, 1
  store i32 %t58, ptr %t56, align 4
  %t59 = load i32, ptr %t56, align 4
  %t60 = call i32 @"?s@@YAHH@Z"(i32 %t59)
  call void @"?told@@YAXH@Z"(i32 %t60)
  %t61 = call ptr @"??BRP@@QEBAAEAPEAHXZ"(ptr %m13)
  %t62 = load ptr, ptr %t61, align 8
  %t63 = mul i64 1, 4
  %t64 = getelementptr inbounds i8, ptr %t62, i64 %t63
  store ptr %t64, ptr %t61, align 8
  %t65 = load ptr, ptr %t61, align 8
  %t66 = load i32, ptr %t65, align 4
  %t67 = call i32 @"?s@@YAHH@Z"(i32 %t66)
  call void @"?told@@YAXH@Z"(i32 %t67)
  %t68 = load i8, ptr %m14, align 1
  %t69 = call i32 @"??$pp@URB@@@@YAHURB@@@Z"(i8 %t68)
  %t70 = call i32 @"?s@@YAHH@Z"(i32 %t69)
  call void @"?told@@YAXH@Z"(i32 %t70)
  %t71 = call ptr @"??BRB@@QEBAAEA_NXZ"(ptr %m15)
  %t72 = load i8, ptr %t71, align 1
  %t73 = trunc i8 %t72 to i1
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t74, 2
  %t76 = icmp ne i32 %t75, 0
  %t77 = zext i1 %t76 to i8
  store i8 %t77, ptr %t71, align 1
  %t78 = load i8, ptr %t71, align 1
  %t79 = trunc i8 %t78 to i1
  %t80 = zext i1 %t79 to i32
  %t81 = call i32 @"?s@@YAHH@Z"(i32 %t80)
  call void @"?told@@YAXH@Z"(i32 %t81)
  %t82 = load i8, ptr %m16, align 1
  %t83 = call i32 @"??$pp@UI@@@@YAHUI@@@Z"(i8 %t82)
  %t84 = call i32 @"?s@@YAHH@Z"(i32 %t83)
  call void @"?told@@YAXH@Z"(i32 %t84)
  %t85 = load i8, ptr %m17, align 1
  %t86 = load i8, ptr %m18, align 1
  %t87 = call i32 @"??$pe@UR@@UTC@@@@YAHUR@@UTC@@@Z"(i8 %t86, i8 %t85)
  %t88 = call i32 @"?s@@YAHH@Z"(i32 %t87)
  call void @"?told@@YAXH@Z"(i32 %t88)
  %t89 = load i8, ptr %m19, align 1
  %t90 = load i8, ptr %m20, align 1
  %t91 = call i32 @"??$pe@UR@@UIL@@@@YAHUR@@UIL@@@Z"(i8 %t90, i8 %t89)
  %t92 = call i32 @"?s@@YAHH@Z"(i32 %t91)
  call void @"?told@@YAXH@Z"(i32 %t92)
  %t93 = load i8, ptr %m21, align 1
  %t94 = call i32 @"??$pe@HUTP@@@@YAHHUTP@@@Z"(i32 1, i8 %t93)
  %t95 = call i32 @"?s@@YAHH@Z"(i32 %t94)
  call void @"?told@@YAXH@Z"(i32 %t95)
  %t96 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t97 = call i32 @"??$pe@_NPEAH@@YAH_NPEAH@Z"(i1 zeroext true, ptr %t96)
  %t98 = call i32 @"?s@@YAHH@Z"(i32 %t97)
  call void @"?told@@YAXH@Z"(i32 %t98)
  %t99 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t100 = call i32 @"??$pe@PEAHJ@@YAHPEAHJ@Z"(ptr %t99, i32 2)
  %t101 = call i32 @"?s@@YAHH@Z"(i32 %t100)
  call void @"?told@@YAXH@Z"(i32 %t101)
  %t102 = load i8, ptr %m22, align 1
  %t103 = load i8, ptr %m23, align 1
  %t104 = call i32 @"??$eq@UPC@@UPV@@@@YAHUPC@@UPV@@@Z"(i8 %t103, i8 %t102)
  call void @"?told@@YAXH@Z"(i32 %t104)
  %t105 = load i8, ptr %m24, align 1
  %t106 = load i8, ptr %m25, align 1
  %t107 = call i32 @"??$eq@UPV@@UPC@@@@YAHUPV@@UPC@@@Z"(i8 %t106, i8 %t105)
  call void @"?told@@YAXH@Z"(i32 %t107)
  %t108 = load i8, ptr %m26, align 1
  %t109 = call i32 @"??$eq@UPV@@PEBX@@YAHUPV@@PEBX@Z"(i8 %t108, ptr @"?arr@@3PAHA")
  call void @"?told@@YAXH@Z"(i32 %t109)
  %t110 = load i8, ptr %m27, align 1
  %t111 = call i32 @"??$eq@UTP@@PEAH@@YAHUTP@@PEAH@Z"(i8 %t110, ptr @"?arr@@3PAHA")
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = load i8, ptr %m28, align 1
  %t113 = call i32 @"??$eq@UTP@@PEAX@@YAHUTP@@PEAX@Z"(i8 %t112, ptr @"?arr@@3PAHA")
  call void @"?told@@YAXH@Z"(i32 %t113)
  %t114 = load i8, ptr %m29, align 1
  %t115 = call i32 @"??$eq@UTC@@H@@YAHUTC@@H@Z"(i8 %t114, i32 4)
  call void @"?told@@YAXH@Z"(i32 %t115)
  %t116 = load i8, ptr %m30, align 1
  %t117 = load i8, ptr %m31, align 1
  %t118 = call i32 @"??$eq@UTC@@UPC@@@@YAHUTC@@UPC@@@Z"(i8 %t117, i8 %t116)
  call void @"?told@@YAXH@Z"(i32 %t118)
  %t119 = load i8, ptr %m32, align 1
  %t120 = load i8, ptr %m33, align 1
  %t121 = call i32 @"??$eq@UN@@UPV@@@@YAHUN@@UPV@@@Z"(i8 %t120, i8 %t119)
  call void @"?told@@YAXH@Z"(i32 %t121)
  %t122 = load i8, ptr %m34, align 1
  %t123 = load i8, ptr %m35, align 1
  %t124 = call i32 @"??$eq@UN@@UTP@@@@YAHUN@@UTP@@@Z"(i8 %t123, i8 %t122)
  call void @"?told@@YAXH@Z"(i32 %t124)
  %t125 = load i8, ptr %m36, align 1
  %t126 = load i8, ptr %m37, align 1
  %t127 = call i32 @"??$eq@UTP@@UPV@@@@YAHUTP@@UPV@@@Z"(i8 %t126, i8 %t125)
  call void @"?told@@YAXH@Z"(i32 %t127)
  %t128 = load i8, ptr %m38, align 1
  %t129 = load i8, ptr %m39, align 1
  %t130 = call i32 @"??$eq@UI@@UTC@@@@YAHUI@@UTC@@@Z"(i8 %t129, i8 %t128)
  call void @"?told@@YAXH@Z"(i32 %t130)
  %t131 = call ptr @"??0F1@@QEAA@H@Z"(ptr %m40, i32 3)
  %t132 = call ptr @"??BF1@@QEAAAEAHXZ"(ptr %m40)
  %t133 = load i32, ptr %t132, align 4
  %t134 = add nsw i32 %t133, 4
  store i32 %t134, ptr %t132, align 4
  %t135 = load i32, ptr %t132, align 4
  call void @"?told@@YAXH@Z"(i32 %t135)
  %t136 = call ptr @"??0F1@@QEAA@H@Z"(ptr %m41, i32 1)
  %t137 = call ptr @"??BF1@@QEAAAEAHXZ"(ptr %m41)
  %t138 = load i32, ptr %t137, align 4
  %t139 = call ptr @"??0F1@@QEAA@H@Z"(ptr %m42, i32 3)
  %t140 = call ptr @"??BF1@@QEAAAEAHXZ"(ptr %m42)
  %t141 = load i32, ptr %t140, align 4
  %t142 = add nsw i32 %t141, %t138
  store i32 %t142, ptr %t140, align 4
  %t143 = load i32, ptr %t140, align 4
  call void @"?told@@YAXH@Z"(i32 %t143)
  %t144 = load i8, ptr %m43, align 1
  %t145 = call i32 @"??$pe@UF2@@H@@YAHUF2@@H@Z"(i8 %t144, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t145)
  %t146 = call i32 @"??YF2@@QEBAHJ@Z"(ptr %m44, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t146)
  %t147 = load i8, ptr %m45, align 1
  %t148 = call i32 @"??$pe@UF2@@N@@YAHUF2@@N@Z"(i8 %t147, double 0x3FF8000000000000)
  call void @"?told@@YAXH@Z"(i32 %t148)
  %t149 = load i8, ptr %m46, align 1
  %t150 = call i32 @"??H@YAHUQ@@N@Z"(i8 %t149, double 0x3FF0000000000000)
  call void @"?told@@YAXH@Z"(i32 %t150)
  %t151 = call i32 @"??BI@@QEBAHXZ"(ptr %m47)
  %t152 = call float @"??BFl@@QEBAMXZ"(ptr %m48)
  %t153 = sitofp i32 %t151 to float
  %t154 = fadd float %t153, %t152
  %t155 = fptosi float %t154 to i32
  call void @"?told@@YAXH@Z"(i32 %t155)
  %t156 = call i32 @"??BI@@QEBAHXZ"(ptr %m49)
  %t157 = call float @"??BFl@@QEBAMXZ"(ptr %m50)
  %t158 = sitofp i32 %t156 to float
  %t159 = fcmp oeq float %t158, %t157
  %t160 = zext i1 %t159 to i32
  call void @"?told@@YAXH@Z"(i32 %t160)
  %t161 = load i8, ptr %m51, align 1
  %t162 = call i32 @"??$an@UTC@@_N@@YAHUTC@@_N@Z"(i8 %t161, i1 zeroext true)
  call void @"?told@@YAXH@Z"(i32 %t162)
  %t163 = load i8, ptr %m52, align 1
  %t164 = call i32 @"??$an@UTP@@H@@YAHUTP@@H@Z"(i8 %t163, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t164)
  %t165 = load i8, ptr %m53, align 1
  %t166 = call i32 @"??$an@UIL@@H@@YAHUIL@@H@Z"(i8 %t165, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t166)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"??$an@UTC@@UIL@@@@YAHUTC@@UIL@@@Z"(i8 %t1, i8 %t0)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$lt@UPC@@$$T@@YAHUPC@@$$T@Z"(i8 %t3, ptr null)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = load i8, ptr %m3, align 1
  %t6 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t7 = call i32 @"??$lt@PEAHUN@@@@YAHPEAHUN@@@Z"(ptr %t6, i8 %t5)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = load i8, ptr %m4, align 1
  %t9 = load i8, ptr %m5, align 1
  %t10 = call i32 @"??$lt@UPC@@U1@@@YAHUPC@@0@Z"(i8 %t9, i8 %t8)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = load i8, ptr %m6, align 1
  %t12 = call i32 @"??$lt@UTC@@H@@YAHUTC@@H@Z"(i8 %t11, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t14 = load i8, ptr %m7, align 1
  %t15 = call i32 @"??$lt@UTC@@PEAH@@YAHUTC@@PEAH@Z"(i8 %t14, ptr %t13)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t17 = load i8, ptr %m8, align 1
  %t18 = call i32 @"??$lt@UTP@@PEAH@@YAHUTP@@PEAH@Z"(i8 %t17, ptr %t16)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %m9, align 1
  %t20 = load i8, ptr %m10, align 1
  %t21 = call i32 @"??$lt@UPC@@UPV@@@@YAHUPC@@UPV@@@Z"(i8 %t20, i8 %t19)
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %m11, align 1
  %t23 = load i8, ptr %m12, align 1
  %t24 = call i32 @"??$cm@UI@@UPC@@@@YAHUI@@UPC@@@Z"(i8 %t23, i8 %t22)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t26 = call i32 @"??$pe@HPEAH@@YAHHPEAH@Z"(i32 1, ptr %t25)
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$pe@H$$T@@YAHH$$T@Z"(i32 1, ptr null)
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t29 = load ptr, ptr @"?gp@@3PEAHEA", align 8
  %t30 = call i32 @"??$pe@PEAHPEAH@@YAHPEAH0@Z"(ptr %t29, ptr %t28)
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = load i8, ptr %m13, align 1
  %t32 = call i32 @"??$pe@UI@@H@@YAHUI@@H@Z"(i8 %t31, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t32)
  ret void
}

define linkonce_odr dso_local ptr @"??BR@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g@@3HA"
}

$"??BR@@QEBAAEAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v114 = alloca i32, align 4
  store i32 %a0, ptr %v114, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v114, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??BI@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BI@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRP@@QEBAAEAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gp@@3PEAHEA"
}

$"??BRP@@QEBAAEAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pe@URP@@UFl@@@@YAHURP@@UFl@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v82, align 1
  store i8 %a1, ptr %v83, align 1
  ret i32 9
}

$"??$pe@URP@@UFl@@@@YAHURP@@UFl@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@URP@@N@@YAHURP@@N@Z"(i8 %a0, double %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca double, align 8
  store i8 %a0, ptr %v82, align 1
  store double %a1, ptr %v83, align 8
  ret i32 9
}

$"??$pe@URP@@N@@YAHURP@@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pp@URB@@@@YAHURB@@@Z"(i8 %a0) comdat {
L0:
  %v87 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v87, align 1
  ret i32 9
}

$"??$pp@URB@@@@YAHURB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BRB@@QEBAAEA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gb@@3_NA"
}

$"??BRB@@QEBAAEA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pp@UI@@@@YAHUI@@@Z"(i8 %a0) comdat {
L0:
  %v87 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v87, align 1
  ret i32 9
}

$"??$pp@UI@@@@YAHUI@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@UR@@UTC@@@@YAHUR@@UTC@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v82, align 1
  store i8 %a1, ptr %v83, align 1
  ret i32 9
}

$"??$pe@UR@@UTC@@@@YAHUR@@UTC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@UR@@UIL@@@@YAHUR@@UIL@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v82, align 1
  store i8 %a1, ptr %v83, align 1
  ret i32 9
}

$"??$pe@UR@@UIL@@@@YAHUR@@UIL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@HUTP@@@@YAHHUTP@@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v82, align 4
  store i8 %a1, ptr %v83, align 1
  ret i32 9
}

$"??$pe@HUTP@@@@YAHHUTP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@_NPEAH@@YAH_NPEAH@Z"(i1 zeroext %a0, ptr %a1) comdat {
L0:
  %v82 = alloca i8, align 1
  %v83 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v82, align 1
  store ptr %a1, ptr %v83, align 8
  %t1 = load ptr, ptr %v83, align 8
  %t2 = load i8, ptr %v82, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = icmp ne ptr %t6, null
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v82, align 1
  ret i32 1
}

$"??$pe@_NPEAH@@YAH_NPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@PEAHJ@@YAHPEAHJ@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr %a0, ptr %v82, align 8
  store i32 %a1, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = load ptr, ptr %v82, align 8
  %t2 = sext i32 %t0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %v82, align 8
  ret i32 1
}

$"??$pe@PEAHJ@@YAHPEAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UPC@@UPV@@@@YAHUPC@@UPV@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  %t0 = call ptr @"??BPC@@QEBAPEBDXZ"(ptr %v76)
  %t1 = call ptr @"??BPV@@QEBAPEAXXZ"(ptr %v77)
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UPC@@UPV@@@@YAHUPC@@UPV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UPV@@UPC@@@@YAHUPV@@UPC@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  %t0 = call ptr @"??BPV@@QEBAPEAXXZ"(ptr %v76)
  %t1 = call ptr @"??BPC@@QEBAPEBDXZ"(ptr %v77)
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UPV@@UPC@@@@YAHUPV@@UPC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UPV@@PEBX@@YAHUPV@@PEBX@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca ptr, align 8
  store i8 %a0, ptr %v76, align 1
  store ptr %a1, ptr %v77, align 8
  %t0 = call ptr @"??BPV@@QEBAPEAXXZ"(ptr %v76)
  %t1 = load ptr, ptr %v77, align 8
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UPV@@PEBX@@YAHUPV@@PEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UTP@@PEAH@@YAHUTP@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca ptr, align 8
  store i8 %a0, ptr %v76, align 1
  store ptr %a1, ptr %v77, align 8
  %t0 = call ptr @"??$?BH@TP@@QEBAPEAHXZ"(ptr %v76)
  %t1 = load ptr, ptr %v77, align 8
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UTP@@PEAH@@YAHUTP@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UTP@@PEAX@@YAHUTP@@PEAX@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca ptr, align 8
  store i8 %a0, ptr %v76, align 1
  store ptr %a1, ptr %v77, align 8
  %t0 = call ptr @"??$?BX@TP@@QEBAPEAXXZ"(ptr %v76)
  %t1 = load ptr, ptr %v77, align 8
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UTP@@PEAX@@YAHUTP@@PEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UTC@@H@@YAHUTC@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca i32, align 4
  store i8 %a0, ptr %v76, align 1
  store i32 %a1, ptr %v77, align 4
  ret i32 9
}

$"??$eq@UTC@@H@@YAHUTC@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UTC@@UPC@@@@YAHUTC@@UPC@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  %t0 = call ptr @"??$?BPEBD@TC@@QEBAPEBDXZ"(ptr %v76)
  %t1 = call ptr @"??BPC@@QEBAPEBDXZ"(ptr %v77)
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UTC@@UPC@@@@YAHUTC@@UPC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UN@@UPV@@@@YAHUN@@UPV@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  %t0 = call ptr @"??BN@@QEBA$$TXZ"(ptr %v76)
  %t1 = call ptr @"??BPV@@QEBAPEAXXZ"(ptr %v77)
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UN@@UPV@@@@YAHUN@@UPV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UN@@UTP@@@@YAHUN@@UTP@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  ret i32 9
}

$"??$eq@UN@@UTP@@@@YAHUN@@UTP@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UTP@@UPV@@@@YAHUTP@@UPV@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  %t0 = call ptr @"??$?BX@TP@@QEBAPEAXXZ"(ptr %v76)
  %t1 = call ptr @"??BPV@@QEBAPEAXXZ"(ptr %v77)
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$eq@UTP@@UPV@@@@YAHUTP@@UPV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@UI@@UTC@@@@YAHUI@@UTC@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  ret i32 9
}

$"??$eq@UI@@UTC@@@@YAHUI@@UTC@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v57, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BF1@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BF1@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pe@UF2@@H@@YAHUF2@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca i32, align 4
  store i8 %a0, ptr %v82, align 1
  store i32 %a1, ptr %v83, align 4
  ret i32 9
}

$"??$pe@UF2@@H@@YAHUF2@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??YF2@@QEBAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  ret i32 100
}

$"??YF2@@QEBAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@UF2@@N@@YAHUF2@@N@Z"(i8 %a0, double %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca double, align 8
  store i8 %a0, ptr %v82, align 1
  store double %a1, ptr %v83, align 8
  ret i32 9
}

$"??$pe@UF2@@N@@YAHUF2@@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??H@YAHUQ@@N@Z"(i8 %a0, double %a1) comdat {
L0:
  %v71 = alloca [1 x i8], align 1
  %v72 = alloca double, align 8
  store i8 %a0, ptr %v71, align 1
  store double %a1, ptr %v72, align 8
  ret i32 50
}

$"??H@YAHUQ@@N@Z" = comdat any

define linkonce_odr dso_local float @"??BFl@@QEBAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret float 0x4004000000000000
}

$"??BFl@@QEBAMXZ" = comdat any

define linkonce_odr dso_local i32 @"??$an@UTC@@_N@@YAHUTC@@_N@Z"(i8 %a0, i1 zeroext %a1) comdat {
L0:
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca i8, align 1
  store i8 %a0, ptr %v92, align 1
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v93, align 1
  %t1 = call zeroext i1 @"??$?B_N@TC@@QEBA_NXZ"(ptr %v92)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i8, ptr %v93, align 1
  %t3 = trunc i8 %t2 to i1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

$"??$an@UTC@@_N@@YAHUTC@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$an@UTP@@H@@YAHUTP@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca i32, align 4
  store i8 %a0, ptr %v92, align 1
  store i32 %a1, ptr %v93, align 4
  ret i32 9
}

$"??$an@UTP@@H@@YAHUTP@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$an@UIL@@H@@YAHUIL@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca i32, align 4
  store i8 %a0, ptr %v92, align 1
  store i32 %a1, ptr %v93, align 4
  ret i32 9
}

$"??$an@UIL@@H@@YAHUIL@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$an@UTC@@UIL@@@@YAHUTC@@UIL@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v92, align 1
  store i8 %a1, ptr %v93, align 1
  ret i32 9
}

$"??$an@UTC@@UIL@@@@YAHUTC@@UIL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UPC@@$$T@@YAHUPC@@$$T@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca ptr, align 8
  store i8 %a0, ptr %v98, align 1
  store ptr %a1, ptr %v99, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UPC@@$$T@@YAHUPC@@$$T@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@PEAHUN@@@@YAHPEAHUN@@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v98 = alloca ptr, align 8
  %v99 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v98, align 8
  store i8 %a1, ptr %v99, align 1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@PEAHUN@@@@YAHPEAHUN@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UPC@@U1@@@YAHUPC@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v98, align 1
  store i8 %a1, ptr %v99, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UPC@@U1@@@YAHUPC@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UTC@@H@@YAHUTC@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca i32, align 4
  store i8 %a0, ptr %v98, align 1
  store i32 %a1, ptr %v99, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UTC@@H@@YAHUTC@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UTC@@PEAH@@YAHUTC@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca ptr, align 8
  store i8 %a0, ptr %v98, align 1
  store ptr %a1, ptr %v99, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UTC@@PEAH@@YAHUTC@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UTP@@PEAH@@YAHUTP@@PEAH@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca ptr, align 8
  store i8 %a0, ptr %v98, align 1
  store ptr %a1, ptr %v99, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UTP@@PEAH@@YAHUTP@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@UPC@@UPV@@@@YAHUPC@@UPV@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v98, align 1
  store i8 %a1, ptr %v99, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$lt@UPC@@UPV@@@@YAHUPC@@UPV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cm@UI@@UPC@@@@YAHUI@@UPC@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v104, align 1
  store i8 %a1, ptr %v105, align 1
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$cm@UI@@UPC@@@@YAHUI@@UPC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@HPEAH@@YAHHPEAH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca ptr, align 8
  store i32 %a0, ptr %v82, align 4
  store ptr %a1, ptr %v83, align 8
  ret i32 9
}

$"??$pe@HPEAH@@YAHHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@H$$T@@YAHH$$T@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca ptr, align 8
  store i32 %a0, ptr %v82, align 4
  store ptr %a1, ptr %v83, align 8
  ret i32 9
}

$"??$pe@H$$T@@YAHH$$T@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@PEAHPEAH@@YAHPEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v83, align 8
  ret i32 9
}

$"??$pe@PEAHPEAH@@YAHPEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pe@UI@@H@@YAHUI@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca i32, align 4
  store i8 %a0, ptr %v82, align 1
  store i32 %a1, ptr %v83, align 4
  ret i32 9
}

$"??$pe@UI@@H@@YAHUI@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BPC@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.0
}

$"??BPC@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPV@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??BPV@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@TP@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??$?BH@TP@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BX@TP@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??$?BX@TP@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BPEBD@TC@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = inttoptr i64 8 to ptr
  ret ptr %t0
}

$"??$?BPEBD@TC@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??BN@@QEBA$$TXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BN@@QEBA$$TXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@TC@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp ne i64 1, 0
  ret i1 %t0
}

$"??$?B_N@TC@@QEBA_NXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

