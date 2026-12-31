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
  %t0 = trunc i32 1 to i8
  %t1 = load i8, ptr %v107, align 1
  %t2 = and i8 %t1, -2
  %t3 = and i8 %t0, 1
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v107, align 1
  %t6 = trunc i32 5 to i8
  %t7 = load i8, ptr %v107, align 1
  %t8 = and i8 %t7, -15
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 1
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v107, align 1
  %t12 = getelementptr inbounds i8, ptr %v107, i64 1
  %t13 = trunc i32 300 to i16
  %t14 = load i16, ptr %t12, align 1
  %t15 = and i16 %t14, -512
  %t16 = and i16 %t13, 511
  %t17 = shl i16 %t16, 0
  %t18 = or i16 %t15, %t17
  store i16 %t18, ptr %t12, align 1
  %t19 = getelementptr inbounds i8, ptr %v107, i64 8
  %t20 = sext i32 123456789 to i64
  %t21 = trunc i64 %t20 to i40
  %t22 = load i40, ptr %t19, align 1
  %t23 = and i40 %t22, -1099511627776
  %t24 = and i40 %t21, 1099511627775
  %t25 = shl i40 %t24, 0
  %t26 = or i40 %t23, %t25
  store i40 %t26, ptr %t19, align 1
  %t27 = getelementptr inbounds i8, ptr %v107, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t27, i8 0, i64 12, i1 false)
  %t28 = sitofp i32 1 to float
  store float %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %t27, i64 4
  %t30 = sitofp i32 2 to float
  store float %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %t27, i64 8
  %t32 = sitofp i32 3 to float
  store float %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v107, i64 28
  call void @llvm.memset.p0.i64(ptr align 2 %t33, i8 0, i64 4, i1 false)
  %t34 = trunc i32 4 to i16
  store i16 %t34, ptr %t33, align 2
  %t35 = getelementptr inbounds i8, ptr %t33, i64 2
  %t36 = trunc i32 5 to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v107, i64 32
  %t38 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t37, i32 11)
  %t39 = getelementptr inbounds i8, ptr %v107, i64 36
  %t40 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t39, i32 12)
  %t41 = getelementptr inbounds i8, ptr %v107, i64 40
  store i32 13, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr %v107, i64 44
  store i32 14, ptr %t42, align 4
  %t43 = getelementptr inbounds i8, ptr %v107, i64 48
  store i32 15, ptr %t43, align 4
  %t44 = getelementptr inbounds i8, ptr %v107, i64 52
  call void @llvm.memset.p0.i64(ptr align 4 %t44, i8 0, i64 8, i1 false)
  %t45 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t44, i32 16)
  %t46 = getelementptr inbounds i8, ptr %t44, i64 4
  %t47 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t46, i32 17)
  %t48 = getelementptr inbounds i8, ptr %v107, i64 64
  store ptr @.str.0, ptr %t48, align 8
  %t49 = getelementptr inbounds i8, ptr %v107, i64 72
  store ptr %v106, ptr %t49, align 8
  %t50 = getelementptr inbounds i8, ptr %v107, i64 80
  %t51 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t50, i32 18)
  %t52 = call ptr @"??0Big@@QEAA@AEBU0@@Z"(ptr %v108, ptr %v107)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v108)
  %t53 = call ptr @"??0Big@@QEAA@$$QEAU0@@Z"(ptr %v109, ptr %v107)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v109)
  call void @"?show@@YAXAEBUBig@@@Z"(ptr %v107)
  %t54 = load i32, ptr @"?made@@3HA", align 4
  %t55 = load i32, ptr @"?live@@3HA", align 4
  call void @"??$add@HH@@YAXHH@Z"(i32 %t55, i32 %t54)
  call void @"??1Big@@QEAA@XZ"(ptr %v109)
  call void @"??1Big@@QEAA@XZ"(ptr %v108)
  call void @"??1Big@@QEAA@XZ"(ptr %v107)
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 20, i1 false)
  %t56 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v110, i32 1)
  %t57 = getelementptr inbounds i8, ptr %v110, i64 4
  %t58 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t57, i32 2)
  %t59 = getelementptr inbounds i8, ptr %v110, i64 8
  %t60 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t59, i32 3)
  %t61 = getelementptr inbounds i8, ptr %v110, i64 12
  %t62 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t61, i32 4)
  %t63 = getelementptr inbounds i8, ptr %v110, i64 16
  store i32 5, ptr %t63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v111, i8 0, i64 20, i1 false)
  %t64 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v111, i32 6)
  %t65 = getelementptr inbounds i8, ptr %v111, i64 4
  %t66 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t65, i32 7)
  %t67 = getelementptr inbounds i8, ptr %v111, i64 8
  %t68 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t67, i32 8)
  %t69 = getelementptr inbounds i8, ptr %v111, i64 12
  %t70 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t69, i32 9)
  %t71 = getelementptr inbounds i8, ptr %v111, i64 16
  store i32 10, ptr %t71, align 4
  %t72 = call ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@AEBU0@@Z"(ptr %v110, ptr %v111)
  %t73 = getelementptr inbounds i8, ptr %v110, i64 16
  %t74 = load i32, ptr %t73, align 4
  %t75 = getelementptr inbounds i8, ptr %v110, i64 12
  %t76 = load i32, ptr %t75, align 4
  %t77 = getelementptr inbounds i8, ptr %v110, i64 8
  %t78 = load i32, ptr %t77, align 4
  %t79 = getelementptr inbounds i8, ptr %v110, i64 4
  %t80 = load i32, ptr %t79, align 4
  %t81 = load i32, ptr %v110, align 4
  call void @"??$add@HHHHH@@YAXHHHHH@Z"(i32 %t81, i32 %t80, i32 %t78, i32 %t76, i32 %t74)
  %t82 = call ptr @"??4?$Holds@UPart@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v110, ptr %v111)
  %t83 = load i32, ptr %v111, align 4
  %t84 = getelementptr inbounds i8, ptr %v110, i64 16
  %t85 = load i32, ptr %t84, align 4
  %t86 = getelementptr inbounds i8, ptr %v110, i64 12
  %t87 = load i32, ptr %t86, align 4
  %t88 = getelementptr inbounds i8, ptr %v110, i64 8
  %t89 = load i32, ptr %t88, align 4
  %t90 = getelementptr inbounds i8, ptr %v110, i64 4
  %t91 = load i32, ptr %t90, align 4
  %t92 = load i32, ptr %v110, align 4
  call void @"??$add@HHHHHH@@YAXHHHHHH@Z"(i32 %t92, i32 %t91, i32 %t89, i32 %t87, i32 %t85, i32 %t83)
  %t93 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %v112, i32 20)
  %t94 = call ptr @"??0Derived@@QEAA@AEBU0@@Z"(ptr %v113, ptr %v112)
  store ptr %v113, ptr %v114, align 8
  %t95 = load ptr, ptr %v114, align 8
  %t96 = getelementptr inbounds i8, ptr %t95, i64 8
  %t97 = getelementptr inbounds i8, ptr %v112, i64 8
  %t98 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t96, ptr %t97)
  %t99 = getelementptr inbounds i8, ptr %t95, i64 12
  %t100 = getelementptr inbounds i8, ptr %v112, i64 12
  %t101 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t99, ptr %t100)
  %t102 = getelementptr inbounds i8, ptr %v113, i64 28
  %t103 = load i32, ptr %t102, align 4
  %t104 = getelementptr inbounds i8, ptr %v113, i64 24
  %t105 = load i32, ptr %t104, align 4
  %t106 = getelementptr inbounds i8, ptr %v113, i64 16
  %t107 = load i32, ptr %t106, align 4
  %t108 = getelementptr inbounds i8, ptr %v113, i64 12
  %t109 = load i32, ptr %t108, align 4
  %t110 = getelementptr inbounds i8, ptr %v113, i64 8
  %t111 = load i32, ptr %t110, align 4
  %t112 = load ptr, ptr %v114, align 8
  %t113 = load ptr, ptr %t112, align 8
  %t114 = getelementptr inbounds ptr, ptr %t113, i64 0
  %t115 = load ptr, ptr %t114, align 8
  %t116 = call i32 %t115(ptr %t112)
  call void @"??$add@HHHHHH@@YAXHHHHHH@Z"(i32 %t116, i32 %t111, i32 %t109, i32 %t107, i32 %t105, i32 %t103)
  %t117 = call ptr @"??4Derived@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v113, ptr %v112)
  %t118 = getelementptr inbounds i8, ptr %v113, i64 28
  %t119 = load i32, ptr %t118, align 4
  %t120 = getelementptr inbounds i8, ptr %v112, i64 20
  %t121 = load i32, ptr %t120, align 4
  %t122 = getelementptr inbounds i8, ptr %v113, i64 20
  %t123 = load i32, ptr %t122, align 4
  %t124 = getelementptr inbounds i8, ptr %v113, i64 12
  %t125 = load i32, ptr %t124, align 4
  call void @"??$add@HHHH@@YAXHHHH@Z"(i32 %t125, i32 %t123, i32 %t121, i32 %t119)
  %t126 = call ptr @"??0Changes@@QEAA@H@Z"(ptr %v115, i32 3)
  %t127 = call ptr @"??0Changes@@QEAA@AEAU0@@Z"(ptr %v116, ptr %v115)
  %t128 = getelementptr inbounds i8, ptr %v116, i64 12
  %t129 = load i32, ptr %t128, align 4
  %t130 = getelementptr inbounds i8, ptr %v115, i64 20
  %t131 = load i32, ptr %t130, align 4
  %t132 = getelementptr inbounds i8, ptr %v116, i64 20
  %t133 = load i32, ptr %t132, align 4
  call void @"??$add@HHH@@YAXHHH@Z"(i32 %t133, i32 %t131, i32 %t129)
  call void @"??1Changes@@QEAA@XZ"(ptr %v116)
  call void @"??1Changes@@QEAA@XZ"(ptr %v115)
  call void @"??1Derived@@UEAA@XZ"(ptr %v113)
  call void @"??1Derived@@UEAA@XZ"(ptr %v112)
  call void @"??1?$Holds@UPart@@@@QEAA@XZ"(ptr %v111)
  call void @"??1?$Holds@UPart@@@@QEAA@XZ"(ptr %v110)
  %t134 = load i32, ptr @"?live@@3HA", align 4
  call void @"?add@@YAXH@Z"(i32 %t134)
  %t135 = load i32, ptr @"?sum@@3IA", align 4
  ret i32 %t135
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

