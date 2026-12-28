target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?glob@@3HA" = dso_local global i32 4, align 4

@"?g1@@3HA" = dso_local global i32 7, align 4

@"?g2@@3HA" = internal global i32 8, align 4

@"?g3@@3HA" = internal global i32 9, align 4

@"?g4@N@@3HA" = dso_local global i32 10, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v63 = alloca i32, align 4
  store i32 15, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca [3 x i32], align 4
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  %v64 = alloca [8 x i8], align 4
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store i32 2, ptr %v35, align 4
  store i32 0, ptr %v36, align 4
  store ptr %v35, ptr %v37, align 8
  store i32 5, ptr %v38, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v36, align 4
  store i32 6, ptr %v39, align 4
  store i32 7, ptr %v40, align 4
  %t4 = load i32, ptr %v36, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = load i32, ptr %v39, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v40, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v36, align 4
  store i32 1, ptr %v41, align 4
  %t10 = load i32, ptr %v36, align 4
  %t11 = mul nsw i32 %t10, 31
  %t12 = load i32, ptr %v41, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v36, align 4
  %t14 = load i32, ptr %v35, align 4
  store i32 %t14, ptr %v42, align 4
  %t15 = load i32, ptr %v42, align 4
  %t16 = icmp ne i32 %t15, 0
  br i1 %t16, label %L1, label %L2
L1:
  %t17 = load i32, ptr %v42, align 4
  %t18 = load i32, ptr %v36, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v36, align 4
  br label %L2
L2:
  store i32 0, ptr %v43, align 4
  br label %L3
L3:
  %t20 = load i32, ptr %v43, align 4
  %t21 = icmp slt i32 %t20, 3
  br i1 %t21, label %L4, label %L6
L4:
  %t22 = load i32, ptr %v43, align 4
  %t23 = load i32, ptr %v36, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v36, align 4
  br label %L5
L5:
  %t25 = load i32, ptr %v43, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v43, align 4
  br label %L3
L6:
  store ptr %v35, ptr %v44, align 8
  store i32 3, ptr %v45, align 4
  %t27 = load i32, ptr %v36, align 4
  %t28 = mul nsw i32 %t27, 31
  %t29 = load ptr, ptr %v44, align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v45, align 4
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v36, align 4
  store i32 8, ptr %v46, align 4
  %t34 = load i32, ptr %v36, align 4
  %t35 = mul nsw i32 %t34, 31
  %t36 = load i32, ptr %v46, align 4
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v36, align 4
  store i32 9, ptr %v47, align 4
  %t38 = load i32, ptr %v36, align 4
  %t39 = mul nsw i32 %t38, 31
  %t40 = load i32, ptr %v47, align 4
  %t41 = add nsw i32 %t39, %t40
  store i32 %t41, ptr %v36, align 4
  store ptr %v35, ptr %v48, align 8
  %t42 = load ptr, ptr %v48, align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t43, 1
  store i32 %t44, ptr %t42, align 4
  %t45 = load i32, ptr %v36, align 4
  %t46 = mul nsw i32 %t45, 31
  %t47 = load i32, ptr %v35, align 4
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v36, align 4
  store i32 5, ptr %v49, align 4
  store i32 6, ptr %v50, align 4
  %t49 = load i32, ptr %v36, align 4
  %t50 = mul nsw i32 %t49, 31
  %t51 = load i32, ptr %v49, align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = load i32, ptr %v50, align 4
  %t54 = add nsw i32 %t52, %t53
  store i32 %t54, ptr %v36, align 4
  %t55 = load ptr, ptr %v37, align 8
  store ptr %t55, ptr %v51, align 8
  %t56 = load ptr, ptr %v51, align 8
  %t57 = load i32, ptr %t56, align 4
  %t58 = load i32, ptr %v36, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v36, align 4
  store i32 1, ptr %v52, align 4
  store i32 2, ptr %v53, align 4
  %t60 = load i32, ptr %v36, align 4
  %t61 = mul nsw i32 %t60, 31
  %t62 = load i32, ptr %v52, align 4
  %t63 = add nsw i32 %t61, %t62
  %t64 = load i32, ptr %v53, align 4
  %t65 = add nsw i32 %t63, %t64
  store i32 %t65, ptr %v36, align 4
  store i32 1, ptr %v54, align 4
  store i32 2, ptr %v55, align 4
  %t66 = load i32, ptr %v36, align 4
  %t67 = mul nsw i32 %t66, 31
  %t68 = load i32, ptr %v54, align 4
  %t69 = add nsw i32 %t67, %t68
  %t70 = load i32, ptr %v55, align 4
  %t71 = add nsw i32 %t69, %t70
  store i32 %t71, ptr %v36, align 4
  %t72 = load i32, ptr %v36, align 4
  %t73 = mul nsw i32 %t72, 31
  %t74 = load i32, ptr @"static.56.0", align 4
  %t75 = add nsw i32 %t73, %t74
  store i32 %t75, ptr %v36, align 4
  %t76 = load i32, ptr %v35, align 4
  store i32 %t76, ptr %v57, align 4
  %t77 = load i32, ptr %v57, align 4
  switch i32 %t77, label %L9 [
    i32 3, label %L8
  ]
L8:
  %t78 = load i32, ptr %v36, align 4
  %t79 = add nsw i32 %t78, 100
  store i32 %t79, ptr %v36, align 4
  br label %L7
L9:
  %t80 = load i32, ptr %v36, align 4
  %t81 = add nsw i32 %t80, 200
  store i32 %t81, ptr %v36, align 4
  br label %L7
L7:
  br label %L10
L10:
  store i32 0, ptr %v58, align 4
  %t82 = load i32, ptr %v58, align 4
  %t83 = icmp ne i32 %t82, 0
  br i1 %t83, label %L11, label %L12
L11:
  br label %L10
L12:
  store i32 1, ptr %v59, align 4
  %t84 = load i32, ptr %v59, align 4
  %t85 = icmp ne i32 %t84, 0
  br i1 %t85, label %L13, label %L14
L13:
  %t86 = load i32, ptr %v59, align 4
  %t87 = load i32, ptr %v36, align 4
  %t88 = add nsw i32 %t87, %t86
  store i32 %t88, ptr %v36, align 4
  br label %L14
L14:
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 12, i1 false)
  store i32 1, ptr %v60, align 4
  %t89 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t89, align 4
  %t90 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 3, ptr %t90, align 4
  store ptr %v60, ptr %m0, align 8
  %t91 = getelementptr inbounds i8, ptr %v60, i64 12
  store ptr %t91, ptr %m1, align 8
  br label %L15
L15:
  %t92 = load ptr, ptr %m0, align 8
  %t93 = load ptr, ptr %m1, align 8
  %t94 = icmp ne ptr %t92, %t93
  br i1 %t94, label %L16, label %L18
L16:
  %t95 = load ptr, ptr %m0, align 8
  %t96 = load i32, ptr %t95, align 4
  store i32 %t96, ptr %v61, align 4
  %t97 = load i32, ptr %v61, align 4
  %t98 = load i32, ptr %v36, align 4
  %t99 = add nsw i32 %t98, %t97
  store i32 %t99, ptr %v36, align 4
  br label %L17
L17:
  %t100 = load ptr, ptr %m0, align 8
  %t101 = getelementptr inbounds i8, ptr %t100, i64 4
  store ptr %t101, ptr %m0, align 8
  br label %L15
L18:
  store ptr %v60, ptr %m2, align 8
  %t102 = getelementptr inbounds i8, ptr %v60, i64 12
  store ptr %t102, ptr %m3, align 8
  br label %L19
L19:
  %t103 = load ptr, ptr %m2, align 8
  %t104 = load ptr, ptr %m3, align 8
  %t105 = icmp ne ptr %t103, %t104
  br i1 %t105, label %L20, label %L22
L20:
  %t106 = load ptr, ptr %m2, align 8
  store ptr %t106, ptr %v62, align 8
  %t107 = load ptr, ptr %v62, align 8
  %t108 = load i32, ptr %t107, align 4
  %t109 = add nsw i32 %t108, 1
  store i32 %t109, ptr %t107, align 4
  br label %L21
L21:
  %t110 = load ptr, ptr %m2, align 8
  %t111 = getelementptr inbounds i8, ptr %t110, i64 4
  store ptr %t111, ptr %m2, align 8
  br label %L19
L22:
  %t112 = sext i32 2 to i64
  %t113 = mul i64 %t112, 4
  %t114 = getelementptr inbounds i8, ptr %v60, i64 %t113
  %t115 = load i32, ptr %t114, align 4
  %t116 = load i32, ptr %v36, align 4
  %t117 = add nsw i32 %t116, %t115
  store i32 %t117, ptr %v36, align 4
  %t118 = load i32, ptr %v36, align 4
  %t119 = mul nsw i32 %t118, 31
  %t120 = call i32 @"lambda.0"(ptr %m4)
  %t121 = add nsw i32 %t119, %t120
  store i32 %t121, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 8, i1 false)
  store i32 1, ptr %v64, align 4
  %t122 = getelementptr inbounds i8, ptr %v64, i64 4
  store i32 2, ptr %t122, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v65, ptr align 4 %v64, i64 8, i1 false)
  store ptr %v65, ptr %v66, align 8
  %t123 = getelementptr inbounds i8, ptr %v65, i64 4
  store ptr %t123, ptr %v67, align 8
  %t124 = load ptr, ptr %v66, align 8
  %t125 = load i32, ptr %t124, align 4
  %t126 = load ptr, ptr %v67, align 8
  %t127 = load i32, ptr %t126, align 4
  %t128 = add nsw i32 %t125, %t127
  store i32 %t128, ptr %v68, align 4
  %t129 = load i32, ptr %v36, align 4
  %t130 = mul nsw i32 %t129, 31
  %t131 = load i32, ptr %v68, align 4
  %t132 = add nsw i32 %t130, %t131
  store i32 %t132, ptr %v36, align 4
  %t133 = load i32, ptr %v36, align 4
  %t134 = mul nsw i32 %t133, 31
  %t135 = call i32 @"??$f@H@@YAHH@Z"(i32 3)
  %t136 = add nsw i32 %t134, %t135
  %t137 = call double @"??$f@N@@YANN@Z"(double 0x4004000000000000)
  %t138 = fptosi double %t137 to i32
  %t139 = add nsw i32 %t136, %t138
  store i32 %t139, ptr %v36, align 4
  %t140 = load i32, ptr %v36, align 4
  %t141 = mul nsw i32 %t140, 31
  %t142 = load i32, ptr @"?g1@@3HA", align 4
  %t143 = add nsw i32 %t141, %t142
  %t144 = load i32, ptr @"?g2@@3HA", align 4
  %t145 = add nsw i32 %t143, %t144
  %t146 = load i32, ptr @"?g3@@3HA", align 4
  %t147 = add nsw i32 %t145, %t146
  %t148 = load i32, ptr @"?g4@N@@3HA", align 4
  %t149 = add nsw i32 %t147, %t148
  %t150 = add nsw i32 %t149, 11
  %t151 = load i32, ptr @"?m@S@@2HA", align 4
  %t152 = add nsw i32 %t150, %t151
  %t153 = add nsw i32 %t152, 13
  store i32 %t153, ptr %v36, align 4
  %t154 = load i32, ptr %v36, align 4
  %t155 = mul nsw i32 %t154, 31
  %t156 = load i32, ptr %v35, align 4
  %t157 = add nsw i32 %t155, %t156
  store i32 %t157, ptr %v36, align 4
  store i32 5, ptr %v69, align 4
  store i32 6, ptr %v70, align 4
  %t158 = load i32, ptr %v36, align 4
  %t159 = mul nsw i32 %t158, 31
  %t160 = load i32, ptr %v69, align 4
  %t161 = add nsw i32 %t159, %t160
  %t162 = load i32, ptr %v70, align 4
  %t163 = add nsw i32 %t161, %t162
  store i32 %t163, ptr %v36, align 4
  store ptr @"?glob@@3HA", ptr %v71, align 8
  %t164 = load ptr, ptr %v71, align 8
  store ptr %t164, ptr %v72, align 8
  %t165 = load ptr, ptr %v72, align 8
  %t166 = load i32, ptr %t165, align 4
  %t167 = load i32, ptr %v36, align 4
  %t168 = add nsw i32 %t167, %t166
  store i32 %t168, ptr %v36, align 4
  %t169 = load i32, ptr %v36, align 4
  %t170 = srem i32 %t169, 251
  ret i32 %t170
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %v27, align 4
  store ptr %v27, ptr %v28, align 8
  store ptr %v27, ptr %v29, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v27, align 4
  %t5 = load ptr, ptr %v28, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local double @"??$f@N@@YANN@Z"(double %a0) comdat {
L0:
  %v24 = alloca double, align 8
  %v27 = alloca double, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load double, ptr %v24, align 8
  store double %t0, ptr %v27, align 8
  store ptr %v27, ptr %v28, align 8
  store ptr %v27, ptr %v29, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 1 to double
  %t4 = fadd double %t2, %t3
  store double %t4, ptr %t1, align 8
  %t5 = load double, ptr %v27, align 8
  %t6 = load ptr, ptr %v28, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fadd double %t5, %t7
  ret double %t8
}

$"??$f@N@@YANN@Z" = comdat any

@"static.56.0" = internal global i32 14, align 4

$"?m@S@@2HA" = comdat any

@"?m@S@@2HA" = linkonce_odr dso_local global [4 x i8] c"\0C\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

