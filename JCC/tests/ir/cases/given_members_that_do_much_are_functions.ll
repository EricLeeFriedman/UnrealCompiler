target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum@@3IA" = dso_local global i32 1, align 4

@"?live@@3HA" = dso_local global i32 0, align 4

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?sum@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?sum@@3IA", align 4
  ret void
}

define dso_local void @"?show@@YAXAEBUBig@@@Z"(ptr %a0) {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 72
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v103, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 64
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = load ptr, ptr %v103, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 48
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v103, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 44
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %v103, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 40
  %t18 = load atomic volatile i32, ptr %t17 acquire, align 4
  %t19 = load ptr, ptr %v103, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 80
  %t21 = load i32, ptr %t20, align 4
  %t22 = load ptr, ptr %v103, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 52
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = load ptr, ptr %v103, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 52
  %t30 = sext i32 0 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = load ptr, ptr %v103, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 36
  %t36 = load i32, ptr %t35, align 4
  %t37 = load ptr, ptr %v103, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 32
  %t39 = load i32, ptr %t38, align 4
  %t40 = load ptr, ptr %v103, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 28
  %t42 = getelementptr inbounds i8, ptr %t41, i64 2
  %t43 = load i8, ptr %t42, align 1
  %t44 = load ptr, ptr %v103, align 8
  %t45 = getelementptr inbounds i8, ptr %t44, i64 28
  %t46 = load i16, ptr %t45, align 2
  %t47 = load ptr, ptr %v103, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 16
  %t49 = sext i32 2 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load float, ptr %t51, align 4
  %t53 = load ptr, ptr %v103, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 16
  %t55 = sext i32 0 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = load float, ptr %t57, align 4
  %t59 = load ptr, ptr %v103, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 8
  %t61 = load i40, ptr %t60, align 1
  %t62 = zext i40 %t61 to i64
  %t63 = trunc i64 %t62 to i32
  %t64 = load ptr, ptr %v103, align 8
  %t65 = getelementptr inbounds i8, ptr %t64, i64 1
  %t66 = load i16, ptr %t65, align 1
  %t67 = trunc i16 %t66 to i9
  %t68 = zext i9 %t67 to i32
  %t69 = load ptr, ptr %v103, align 8
  %t70 = load i8, ptr %t69, align 1
  %t71 = lshr i8 %t70, 1
  %t72 = trunc i8 %t71 to i3
  %t73 = zext i3 %t72 to i32
  %t74 = load ptr, ptr %v103, align 8
  %t75 = load i8, ptr %t74, align 1
  %t76 = trunc i8 %t75 to i1
  %t77 = zext i1 %t76 to i32
  call void @"??$add@IIIHMMFDHHHHHHHHDH@@YAXIIIHMMFDHHHHHHHHDH@Z"(i32 %t77, i32 %t73, i32 %t68, i32 %t63, float %t58, float %t52, i16 %t46, i8 %t43, i32 %t39, i32 %t36, i32 %t33, i32 %t27, i32 %t21, i32 %t18, i32 %t15, i32 %t12, i8 %t9, i32 %t3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v106 = alloca i32, align 4
  %v107 = alloca [88 x i8], align 8
  %v108 = alloca [88 x i8], align 8
  %v109 = alloca [88 x i8], align 8
  %v110 = alloca [20 x i8], align 4
  %v111 = alloca [20 x i8], align 4
  %v112 = alloca [32 x i8], align 8
  %v113 = alloca [32 x i8], align 8
  %v114 = alloca ptr, align 8
  %v115 = alloca [24 x i8], align 4
  %v116 = alloca [24 x i8], align 4
  store i32 5, ptr %v106, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v107, i8 0, i64 88, i1 false)
  %t0 = load i32, ptr %v107, align 1
  %t1 = and i32 %t0, -2
  %t2 = and i32 1, 1
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v107, align 1
  %t5 = load i32, ptr %v107, align 1
  %t6 = and i32 %t5, -15
  %t7 = and i32 5, 7
  %t8 = shl i32 %t7, 1
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v107, align 1
  %t10 = getelementptr inbounds i8, ptr %v107, i64 1
  %t11 = getelementptr inbounds i8, ptr %t10, i64 -1
  %t12 = load i32, ptr %t11, align 1
  %t13 = and i32 %t12, -130817
  %t14 = and i32 300, 511
  %t15 = shl i32 %t14, 8
  %t16 = or i32 %t13, %t15
  store i32 %t16, ptr %t11, align 1
  %t17 = getelementptr inbounds i8, ptr %v107, i64 8
  %t18 = sext i32 123456789 to i64
  %t19 = load i64, ptr %t17, align 1
  %t20 = and i64 %t19, -1099511627776
  %t21 = and i64 %t18, 1099511627775
  %t22 = shl i64 %t21, 0
  %t23 = or i64 %t20, %t22
  store i64 %t23, ptr %t17, align 1
  %t24 = getelementptr inbounds i8, ptr %v107, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t24, i8 0, i64 12, i1 false)
  %t25 = sitofp i32 1 to float
  store float %t25, ptr %t24, align 4
  %t26 = getelementptr inbounds i8, ptr %t24, i64 4
  %t27 = sitofp i32 2 to float
  store float %t27, ptr %t26, align 4
  %t28 = getelementptr inbounds i8, ptr %t24, i64 8
  %t29 = sitofp i32 3 to float
  store float %t29, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v107, i64 28
  call void @llvm.memset.p0.i64(ptr align 2 %t30, i8 0, i64 4, i1 false)
  %t31 = trunc i32 4 to i16
  store i16 %t31, ptr %t30, align 2
  %t32 = getelementptr inbounds i8, ptr %t30, i64 2
  %t33 = trunc i32 5 to i8
  store i8 %t33, ptr %t32, align 1
  %t34 = getelementptr inbounds i8, ptr %v107, i64 32
  %t35 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t34, i32 11)
  %t36 = getelementptr inbounds i8, ptr %v107, i64 36
  %t37 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t36, i32 12)
  %t38 = getelementptr inbounds i8, ptr %v107, i64 40
  store i32 13, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %v107, i64 44
  store i32 14, ptr %t39, align 4
  %t40 = getelementptr inbounds i8, ptr %v107, i64 48
  store i32 15, ptr %t40, align 4
  %t41 = getelementptr inbounds i8, ptr %v107, i64 52
  call void @llvm.memset.p0.i64(ptr align 4 %t41, i8 0, i64 8, i1 false)
  %t42 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t41, i32 16)
  %t43 = getelementptr inbounds i8, ptr %t41, i64 4
  %t44 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t43, i32 17)
  %t45 = getelementptr inbounds i8, ptr %v107, i64 64
  store ptr @.str.0, ptr %t45, align 8
  %t46 = getelementptr inbounds i8, ptr %v107, i64 72
  store ptr %v106, ptr %t46, align 8
  %t47 = getelementptr inbounds i8, ptr %v107, i64 80
  %t48 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t47, i32 18)
  %t49 = call ptr @"??0Big@@QEAA@AEBU0@@Z"(ptr %v108, ptr %v107)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v108)
  %t50 = call ptr @"??0Big@@QEAA@$$QEAU0@@Z"(ptr %v109, ptr %v107)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v109)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v107)
  %t51 = load i32, ptr @"?made@@3HA", align 4
  %t52 = load i32, ptr @"?live@@3HA", align 4
  call void @"??$add@HH@@YAXHH@Z"(i32 %t52, i32 %t51)
  call void @"??1Big@@QEAA@XZ"(ptr %v109)
  call void @"??1Big@@QEAA@XZ"(ptr %v108)
  call void @"??1Big@@QEAA@XZ"(ptr %v107)
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 20, i1 false)
  %t53 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v110, i32 1)
  %t54 = getelementptr inbounds i8, ptr %v110, i64 4
  %t55 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t54, i32 2)
  %t56 = getelementptr inbounds i8, ptr %v110, i64 8
  %t57 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t56, i32 3)
  %t58 = getelementptr inbounds i8, ptr %v110, i64 12
  %t59 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t58, i32 4)
  %t60 = getelementptr inbounds i8, ptr %v110, i64 16
  store i32 5, ptr %t60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 20, i1 false)
  %t61 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v111, i32 6)
  %t62 = getelementptr inbounds i8, ptr %v111, i64 4
  %t63 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t62, i32 7)
  %t64 = getelementptr inbounds i8, ptr %v111, i64 8
  %t65 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t64, i32 8)
  %t66 = getelementptr inbounds i8, ptr %v111, i64 12
  %t67 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t66, i32 9)
  %t68 = getelementptr inbounds i8, ptr %v111, i64 16
  store i32 10, ptr %t68, align 4
  %t69 = call ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@AEBU0@@Z"(ptr %v110, ptr %v111)
  %t70 = getelementptr inbounds i8, ptr %v110, i64 16
  %t71 = load i32, ptr %t70, align 4
  %t72 = getelementptr inbounds i8, ptr %v110, i64 12
  %t73 = load i32, ptr %t72, align 4
  %t74 = getelementptr inbounds i8, ptr %v110, i64 8
  %t75 = load i32, ptr %t74, align 4
  %t76 = getelementptr inbounds i8, ptr %v110, i64 4
  %t77 = load i32, ptr %t76, align 4
  %t78 = load i32, ptr %v110, align 4
  call void @"??$add@HHHHH@@YAXHHHHH@Z"(i32 %t78, i32 %t77, i32 %t75, i32 %t73, i32 %t71)
  %t79 = call ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v110, ptr %v111)
  %t80 = load i32, ptr %v111, align 4
  %t81 = getelementptr inbounds i8, ptr %v110, i64 16
  %t82 = load i32, ptr %t81, align 4
  %t83 = getelementptr inbounds i8, ptr %v110, i64 12
  %t84 = load i32, ptr %t83, align 4
  %t85 = getelementptr inbounds i8, ptr %v110, i64 8
  %t86 = load i32, ptr %t85, align 4
  %t87 = getelementptr inbounds i8, ptr %v110, i64 4
  %t88 = load i32, ptr %t87, align 4
  %t89 = load i32, ptr %v110, align 4
  call void @"??$add@HHHHHH@@YAXHHHHHH@Z"(i32 %t89, i32 %t88, i32 %t86, i32 %t84, i32 %t82, i32 %t80)
  %t90 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %v112, i32 20)
  %t91 = call ptr @"??0Derived@@QEAA@AEBU0@@Z"(ptr %v113, ptr %v112)
  store ptr %v113, ptr %v114, align 8
  %t92 = load ptr, ptr %v114, align 8
  %t93 = getelementptr inbounds i8, ptr %t92, i64 8
  %t94 = getelementptr inbounds i8, ptr %v112, i64 8
  %t95 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t93, ptr %t94)
  %t96 = getelementptr inbounds i8, ptr %t92, i64 12
  %t97 = getelementptr inbounds i8, ptr %v112, i64 12
  %t98 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t96, ptr %t97)
  %t99 = getelementptr inbounds i8, ptr %v113, i64 28
  %t100 = load i32, ptr %t99, align 4
  %t101 = getelementptr inbounds i8, ptr %v113, i64 24
  %t102 = load i32, ptr %t101, align 4
  %t103 = getelementptr inbounds i8, ptr %v113, i64 16
  %t104 = load i32, ptr %t103, align 4
  %t105 = getelementptr inbounds i8, ptr %v113, i64 12
  %t106 = load i32, ptr %t105, align 4
  %t107 = getelementptr inbounds i8, ptr %v113, i64 8
  %t108 = load i32, ptr %t107, align 4
  %t109 = load ptr, ptr %v114, align 8
  %t110 = load ptr, ptr %t109, align 8
  %t111 = getelementptr inbounds ptr, ptr %t110, i64 0
  %t112 = load ptr, ptr %t111, align 8
  %t113 = call i32 %t112(ptr %t109)
  call void @"??$add@HHHHHH@@YAXHHHHHH@Z"(i32 %t113, i32 %t108, i32 %t106, i32 %t104, i32 %t102, i32 %t100)
  %t114 = call ptr @"??4Derived@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v113, ptr %v112)
  %t115 = getelementptr inbounds i8, ptr %v113, i64 28
  %t116 = load i32, ptr %t115, align 4
  %t117 = getelementptr inbounds i8, ptr %v112, i64 20
  %t118 = load i32, ptr %t117, align 4
  %t119 = getelementptr inbounds i8, ptr %v113, i64 20
  %t120 = load i32, ptr %t119, align 4
  %t121 = getelementptr inbounds i8, ptr %v113, i64 12
  %t122 = load i32, ptr %t121, align 4
  call void @"??$add@HHHH@@YAXHHHH@Z"(i32 %t122, i32 %t120, i32 %t118, i32 %t116)
  %t123 = call ptr @"??0Changes@@QEAA@H@Z"(ptr %v115, i32 3)
  %t124 = call ptr @"??0Changes@@QEAA@AEAU0@@Z"(ptr %v116, ptr %v115)
  %t125 = getelementptr inbounds i8, ptr %v116, i64 12
  %t126 = load i32, ptr %t125, align 4
  %t127 = getelementptr inbounds i8, ptr %v115, i64 20
  %t128 = load i32, ptr %t127, align 4
  %t129 = getelementptr inbounds i8, ptr %v116, i64 20
  %t130 = load i32, ptr %t129, align 4
  call void @"??$add@HHH@@YAXHHH@Z"(i32 %t130, i32 %t128, i32 %t126)
  call void @"??1Changes@@QEAA@XZ"(ptr %v116)
  call void @"??1Changes@@QEAA@XZ"(ptr %v115)
  call void @"??1Derived@@UEAA@XZ"(ptr %v113)
  call void @"??1Derived@@UEAA@XZ"(ptr %v112)
  call void @"??1?$Holds@UPart@@@@QEAA@XZ"(ptr %v111)
  call void @"??1?$Holds@UPart@@@@QEAA@XZ"(ptr %v110)
  %t131 = load i32, ptr @"?live@@3HA", align 4
  call void @"?add@@YAXH@Z"(i32 %t131)
  %t132 = load i32, ptr @"?sum@@3IA", align 4
  ret i32 %t132
}

define linkonce_odr dso_local ptr @"??0Big@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  %t1 = getelementptr inbounds i8, ptr %other, i64 32
  %t2 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 36
  %t4 = getelementptr inbounds i8, ptr %other, i64 36
  %t5 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %this, i64 40
  %t7 = getelementptr inbounds i8, ptr %other, i64 40
  %t8 = load atomic volatile i32, ptr %t7 acquire, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %this, i64 44
  %t10 = getelementptr inbounds i8, ptr %other, i64 44
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %t10, i64 8, i1 false)
  %t11 = getelementptr inbounds i8, ptr %this, i64 52
  %t12 = getelementptr inbounds i8, ptr %other, i64 52
  %t13 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %this, i64 64
  %t18 = getelementptr inbounds i8, ptr %other, i64 64
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t17, ptr align 8 %t18, i64 16, i1 false)
  %t19 = getelementptr inbounds i8, ptr %this, i64 80
  %t20 = getelementptr inbounds i8, ptr %other, i64 80
  %t21 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t19, ptr %t20)
  ret ptr %this
}

$"??0Big@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Big@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  %t1 = getelementptr inbounds i8, ptr %other, i64 32
  %t2 = call ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 36
  %t4 = getelementptr inbounds i8, ptr %other, i64 36
  %t5 = call ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %this, i64 40
  %t7 = getelementptr inbounds i8, ptr %other, i64 40
  %t8 = load atomic volatile i32, ptr %t7 acquire, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %this, i64 44
  %t10 = getelementptr inbounds i8, ptr %other, i64 44
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %t10, i64 8, i1 false)
  %t11 = getelementptr inbounds i8, ptr %this, i64 52
  %t12 = getelementptr inbounds i8, ptr %other, i64 52
  %t13 = call ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %this, i64 64
  %t18 = getelementptr inbounds i8, ptr %other, i64 64
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t17, ptr align 8 %t18, i64 16, i1 false)
  %t19 = getelementptr inbounds i8, ptr %this, i64 80
  %t20 = getelementptr inbounds i8, ptr %other, i64 80
  %t21 = call ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %t19, ptr %t20)
  ret ptr %this
}

$"??0Big@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Big@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 80
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 52
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t2)
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 36
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  call void @"??1Part@@QEAA@XZ"(ptr %t4)
  ret void
}

$"??1Big@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  ret ptr %this
}

$"??4?$Holds@UPart@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  ret ptr %this
}

$"??4?$Holds@UPart@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 12
  %t4 = getelementptr inbounds i8, ptr %other, i64 12
  %t5 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 16
  %t7 = getelementptr inbounds i8, ptr %other, i64 16
  %t8 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %this, i64 20
  %t10 = getelementptr inbounds i8, ptr %other, i64 20
  %t11 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t9, ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %this, i64 24
  %t13 = getelementptr inbounds i8, ptr %other, i64 24
  %t14 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t12, ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %this, i64 28
  %t16 = getelementptr inbounds i8, ptr %other, i64 28
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Derived@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Derived@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %this, i64 12
  %t4 = getelementptr inbounds i8, ptr %other, i64 12
  %t5 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %this, i64 16
  %t7 = getelementptr inbounds i8, ptr %other, i64 16
  %t8 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t6, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %this, i64 20
  %t10 = getelementptr inbounds i8, ptr %other, i64 20
  %t11 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t9, ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %this, i64 24
  %t13 = getelementptr inbounds i8, ptr %other, i64 24
  %t14 = call ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t12, ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %this, i64 28
  %t16 = getelementptr inbounds i8, ptr %other, i64 28
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  ret ptr %this
}

$"??4Derived@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Changes@@QEAA@AEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = getelementptr inbounds i8, ptr %this, i64 20
  %t14 = getelementptr inbounds i8, ptr %other, i64 20
  %t15 = call ptr @"??0Taken@Changes@@QEAA@AEAU01@@Z"(ptr %t13, ptr %t14)
  ret ptr %this
}

$"??0Changes@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Changes@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t2)
  call void @"??1Part@@QEAA@XZ"(ptr %this)
  ret void
}

$"??1Changes@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 20
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t4)
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Holds@UPart@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t2)
  call void @"??1Part@@QEAA@XZ"(ptr %this)
  ret void
}

$"??1?$Holds@UPart@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$add@IIIHMMFDHHHHHHHHDH@@YAXIIIHMMFDHHHHHHHHDH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, float %a4, float %a5, i16 %a6, i8 %a7, i32 %a8, i32 %a9, i32 %a10, i32 %a11, i32 %a12, i32 %a13, i32 %a14, i32 %a15, i8 %a16, i32 %a17) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca float, align 4
  %v123 = alloca float, align 4
  %v124 = alloca i16, align 2
  %v125 = alloca i8, align 1
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  %v131 = alloca i32, align 4
  %v132 = alloca i32, align 4
  %v133 = alloca i32, align 4
  %v134 = alloca i8, align 1
  %v135 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  store i32 %a2, ptr %v120, align 4
  store i32 %a3, ptr %v121, align 4
  store float %a4, ptr %v122, align 4
  store float %a5, ptr %v123, align 4
  store i16 %a6, ptr %v124, align 2
  store i8 %a7, ptr %v125, align 1
  store i32 %a8, ptr %v126, align 4
  store i32 %a9, ptr %v127, align 4
  store i32 %a10, ptr %v128, align 4
  store i32 %a11, ptr %v129, align 4
  store i32 %a12, ptr %v130, align 4
  store i32 %a13, ptr %v131, align 4
  store i32 %a14, ptr %v132, align 4
  store i32 %a15, ptr %v133, align 4
  store i8 %a16, ptr %v134, align 1
  store i32 %a17, ptr %v135, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v120, align 4
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v121, align 4
  call void @"?add@@YAXH@Z"(i32 %t3)
  %t4 = load float, ptr %v122, align 4
  %t5 = fptosi float %t4 to i32
  call void @"?add@@YAXH@Z"(i32 %t5)
  %t6 = load float, ptr %v123, align 4
  %t7 = fptosi float %t6 to i32
  call void @"?add@@YAXH@Z"(i32 %t7)
  %t8 = load i16, ptr %v124, align 2
  %t9 = sext i16 %t8 to i32
  call void @"?add@@YAXH@Z"(i32 %t9)
  %t10 = load i8, ptr %v125, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?add@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v126, align 4
  call void @"?add@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v127, align 4
  call void @"?add@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr %v128, align 4
  call void @"?add@@YAXH@Z"(i32 %t14)
  %t15 = load i32, ptr %v129, align 4
  call void @"?add@@YAXH@Z"(i32 %t15)
  %t16 = load i32, ptr %v130, align 4
  call void @"?add@@YAXH@Z"(i32 %t16)
  %t17 = load i32, ptr %v131, align 4
  call void @"?add@@YAXH@Z"(i32 %t17)
  %t18 = load i32, ptr %v132, align 4
  call void @"?add@@YAXH@Z"(i32 %t18)
  %t19 = load i32, ptr %v133, align 4
  call void @"?add@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v134, align 1
  %t21 = sext i8 %t20 to i32
  call void @"?add@@YAXH@Z"(i32 %t21)
  %t22 = load i32, ptr %v135, align 4
  call void @"?add@@YAXH@Z"(i32 %t22)
  ret void
}

$"??$add@IIIHMMFDHHHHHHHHDH@@YAXIIIHMMFDHHHHHHHHDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Part@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$add@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  ret void
}

$"??$add@HH@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??$add@HHHHH@@YAXHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  store i32 %a2, ptr %v120, align 4
  store i32 %a3, ptr %v121, align 4
  store i32 %a4, ptr %v122, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v120, align 4
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v121, align 4
  call void @"?add@@YAXH@Z"(i32 %t3)
  %t4 = load i32, ptr %v122, align 4
  call void @"?add@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$add@HHHHH@@YAXHHHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$add@HHHHHH@@YAXHHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  store i32 %a2, ptr %v120, align 4
  store i32 %a3, ptr %v121, align 4
  store i32 %a4, ptr %v122, align 4
  store i32 %a5, ptr %v123, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v120, align 4
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v121, align 4
  call void @"?add@@YAXH@Z"(i32 %t3)
  %t4 = load i32, ptr %v122, align 4
  call void @"?add@@YAXH@Z"(i32 %t4)
  %t5 = load i32, ptr %v123, align 4
  call void @"?add@@YAXH@Z"(i32 %t5)
  ret void
}

$"??$add@HHHHHH@@YAXHHHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %v69, align 4
  %t5 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t3, i32 %t4)
  %t6 = getelementptr inbounds i8, ptr %t2, i64 20
  %t7 = load i32, ptr %v69, align 4
  %t8 = add nsw i32 %t7, 1
  %t9 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t6, i32 %t8)
  %t10 = getelementptr inbounds i8, ptr %t2, i64 24
  %t11 = load i32, ptr %v69, align 4
  %t12 = add nsw i32 %t11, 2
  %t13 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t10, i32 %t12)
  %t14 = getelementptr inbounds i8, ptr %t2, i64 28
  %t15 = load i32, ptr %v69, align 4
  store i32 %t15, ptr %t14, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Part@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@HHHH@@YAXHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  store i32 %a2, ptr %v120, align 4
  store i32 %a3, ptr %v121, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v120, align 4
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v121, align 4
  call void @"?add@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$add@HHHH@@YAXHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Changes@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v92, align 4
  %t3 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v92, align 4
  %t6 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  %t8 = load i32, ptr %v92, align 4
  %t9 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t7, i32 %t8)
  %t10 = getelementptr inbounds i8, ptr %t1, i64 12
  %t11 = load i32, ptr %v92, align 4
  %t12 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t10, i32 %t11)
  %t13 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 7, ptr %t14, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Changes@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$add@HHH@@YAXHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v118 = alloca i32, align 4
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  store i32 %a0, ptr %v118, align 4
  store i32 %a1, ptr %v119, align 4
  store i32 %a2, ptr %v120, align 4
  %t0 = load i32, ptr %v118, align 4
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v119, align 4
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v120, align 4
  call void @"?add@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$add@HHH@@YAXHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?made@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Part@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v27, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 0, %t5
  %t7 = load ptr, ptr %v27, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load i32, ptr @"?live@@3HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?live@@3HA", align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Part@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Part@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %v31, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4Part@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Taken@Changes@@QEAA@AEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v83, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %v83, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Taken@Changes@@QEAA@AEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t2, i32 70)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  %t5 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t4, i32 71)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Base@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?kind@Base@@UEAAHXZ", ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?kind@Derived@@UEAAHXZ", ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?kind@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kind@Derived@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?kind@Derived@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"big\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

