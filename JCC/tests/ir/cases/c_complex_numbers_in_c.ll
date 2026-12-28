target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"constant_part" = dso_local global [16 x i8] c"\00\00\00\00\00\00\F0?\00\00\00\00\00\00\00@", align 8

@"zero_float" = dso_local global { float, float } zeroinitializer, align 4

define dso_local void @"scale"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, double %a1) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca double, align 8
  store ptr %a0, ptr %v13, align 8
  store double %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = load double, ptr %v14, align 8
  %t3 = extractvalue { double, double } %t1, 0
  %t4 = extractvalue { double, double } %t1, 1
  %t5 = fmul double %t3, %t2
  %t6 = fmul double %t4, %t2
  %t7 = insertvalue { double, double } poison, double %t5, 0
  %t8 = insertvalue { double, double } %t7, double %t6, 1
  %t9 = extractvalue { double, double } %t8, 0
  %t10 = extractvalue { double, double } %t8, 1
  %t11 = fadd double %t9, 0x3FF0000000000000
  %t12 = insertvalue { double, double } poison, double %t11, 0
  %t13 = insertvalue { double, double } %t12, double %t10, 1
  store { double, double } %t13, ptr %ret, align 8
  ret void
}

define dso_local i64 @"quotient"(i64 %a0, i64 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v16 = alloca [8 x i8], align 4
  %v17 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v16, align 4
  store i64 %a1, ptr %v17, align 4
  %t0 = load { float, float }, ptr %v16, align 4
  %t1 = load { float, float }, ptr %v17, align 4
  %t2 = extractvalue { float, float } %t0, 0
  %t3 = extractvalue { float, float } %t0, 1
  %t4 = extractvalue { float, float } %t1, 0
  %t5 = extractvalue { float, float } %t1, 1
  %t6 = fneg float %t4
  %t7 = fcmp olt float %t4, 0.0
  %t8 = select i1 %t7, float %t6, float %t4
  %t9 = fneg float %t5
  %t10 = fcmp olt float %t5, 0.0
  %t11 = select i1 %t10, float %t9, float %t5
  %t12 = fsub float %t8, %t11
  %t13 = fcmp oge float %t12, 0.0
  %t14 = fdiv float %t5, %t4
  %t15 = fmul float %t5, %t14
  %t16 = fadd float %t4, %t15
  %t17 = fmul float %t3, %t14
  %t18 = fadd float %t2, %t17
  %t19 = fdiv float %t18, %t16
  %t20 = fmul float %t2, %t14
  %t21 = fsub float %t3, %t20
  %t22 = fdiv float %t21, %t16
  %t23 = fdiv float %t4, %t5
  %t24 = fmul float %t4, %t23
  %t25 = fadd float %t24, %t5
  %t26 = fmul float %t2, %t23
  %t27 = fadd float %t26, %t3
  %t28 = fdiv float %t27, %t25
  %t29 = fmul float %t3, %t23
  %t30 = fsub float %t29, %t2
  %t31 = fdiv float %t30, %t25
  %t32 = select i1 %t13, float %t19, float %t28
  %t33 = select i1 %t13, float %t22, float %t31
  %t34 = insertvalue { float, float } poison, float %t32, 0
  %t35 = insertvalue { float, float } %t34, float %t33, 1
  %t36 = load { float, float }, ptr %v16, align 4
  %t37 = extractvalue { float, float } %t35, 0
  %t38 = extractvalue { float, float } %t35, 1
  %t39 = extractvalue { float, float } %t36, 0
  %t40 = extractvalue { float, float } %t36, 1
  %t41 = fsub float %t37, %t39
  %t42 = fsub float %t38, %t40
  %t43 = insertvalue { float, float } poison, float %t41, 0
  %t44 = insertvalue { float, float } %t43, float %t42, 1
  store { float, float } %t44, ptr %m0, align 4
  %t45 = load i64, ptr %m0, align 4
  ret i64 %t45
}

define dso_local void @"product"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load { double, double }, ptr %t2, align 8
  %t4 = extractvalue { double, double } %t1, 0
  %t5 = extractvalue { double, double } %t1, 1
  %t6 = extractvalue { double, double } %t3, 0
  %t7 = extractvalue { double, double } %t3, 1
  %t8 = fmul double %t4, %t6
  %t9 = fmul double %t5, %t7
  %t10 = fmul double %t4, %t7
  %t11 = fmul double %t5, %t6
  %t12 = fsub double %t8, %t9
  %t13 = fadd double %t10, %t11
  %t14 = insertvalue { double, double } poison, double %t12, 0
  %t15 = insertvalue { double, double } %t14, double %t13, 1
  store { double, double } %t15, ptr %ret, align 8
  ret void
}

define dso_local double @"parts"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = getelementptr inbounds { double, double }, ptr %t0, i32 0, i32 0
  %t2 = load double, ptr %t1, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = getelementptr inbounds { double, double }, ptr %t3, i32 0, i32 1
  %t5 = load double, ptr %t4, align 8
  %t6 = fsub double %t2, %t5
  ret double %t6
}

define dso_local i32 @"same"(ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load { double, double }, ptr %t2, align 8
  %t4 = extractvalue { double, double } %t1, 0
  %t5 = extractvalue { double, double } %t3, 0
  %t6 = extractvalue { double, double } %t1, 1
  %t7 = extractvalue { double, double } %t3, 1
  %t8 = fcmp oeq double %t4, %t5
  %t9 = fcmp oeq double %t6, %t7
  %t10 = and i1 %t8, %t9
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load ptr, ptr %v24, align 8
  %t12 = load { double, double }, ptr %t11, align 8
  %t13 = load ptr, ptr %v25, align 8
  %t14 = load { double, double }, ptr %t13, align 8
  %t15 = extractvalue { double, double } %t12, 0
  %t16 = extractvalue { double, double } %t14, 0
  %t17 = extractvalue { double, double } %t12, 1
  %t18 = extractvalue { double, double } %t14, 1
  %t19 = fcmp une double %t15, %t16
  %t20 = fcmp une double %t17, %t18
  %t21 = or i1 %t19, %t20
  %t22 = xor i1 %t21, true
  br label %L2
L2:
  %t23 = phi i1 [ false, %L0 ], [ %t22, %L1 ]
  %t24 = zext i1 %t23 to i32
  ret i32 %t24
}

define dso_local void @"set_parts"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = getelementptr inbounds { double, double }, ptr %t0, i32 0, i32 0
  store double 0x4008000000000000, ptr %t1, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = getelementptr inbounds { double, double }, ptr %t2, i32 0, i32 1
  %t4 = load double, ptr %t3, align 8
  %t5 = fadd double %t4, 0x4010000000000000
  store double %t5, ptr %t3, align 8
  ret void
}

define dso_local void @"negate_and_conjugate"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = extractvalue { double, double } %t1, 0
  %t3 = extractvalue { double, double } %t1, 1
  %t4 = fneg double %t2
  %t5 = fneg double %t3
  %t6 = insertvalue { double, double } poison, double %t4, 0
  %t7 = insertvalue { double, double } %t6, double %t5, 1
  %t8 = load ptr, ptr %v29, align 8
  %t9 = load { double, double }, ptr %t8, align 8
  %t10 = extractvalue { double, double } %t9, 0
  %t11 = extractvalue { double, double } %t9, 1
  %t12 = fneg double %t11
  %t13 = insertvalue { double, double } poison, double %t10, 0
  %t14 = insertvalue { double, double } %t13, double %t12, 1
  %t15 = extractvalue { double, double } %t7, 0
  %t16 = extractvalue { double, double } %t7, 1
  %t17 = extractvalue { double, double } %t14, 0
  %t18 = extractvalue { double, double } %t14, 1
  %t19 = fadd double %t15, %t17
  %t20 = fadd double %t16, %t18
  %t21 = insertvalue { double, double } poison, double %t19, 0
  %t22 = insertvalue { double, double } %t21, double %t20, 1
  %t23 = load ptr, ptr %v29, align 8
  %t24 = load { double, double }, ptr %t23, align 8
  %t26 = extractvalue { double, double } %t24, 1
  %t25 = fneg double %t26
  %t27 = extractvalue { double, double } %t24, 0
  %t28 = insertvalue { double, double } poison, double %t27, 0
  %t29 = insertvalue { double, double } %t28, double %t25, 1
  %t30 = extractvalue { double, double } %t22, 0
  %t31 = extractvalue { double, double } %t22, 1
  %t32 = extractvalue { double, double } %t29, 0
  %t33 = extractvalue { double, double } %t29, 1
  %t34 = fadd double %t30, %t32
  %t35 = fadd double %t31, %t33
  %t36 = insertvalue { double, double } poison, double %t34, 0
  %t37 = insertvalue { double, double } %t36, double %t35, 1
  store { double, double } %t37, ptr %ret, align 8
  ret void
}

define dso_local i32 @"nonzero"(i64 %a0) {
L0:
  %v31 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v31, align 4
  %t0 = load { float, float }, ptr %v31, align 4
  %t1 = extractvalue { float, float } %t0, 0
  %t2 = fcmp une float %t1, 0.0
  %t3 = extractvalue { float, float } %t0, 1
  %t4 = fcmp une float %t3, 0.0
  %t5 = or i1 %t2, %t4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define dso_local double @"as_real"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load { double, double }, ptr %t0, align 8
  %t2 = extractvalue { double, double } %t1, 0
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load { double, double }, ptr %t3, align 8
  %t5 = extractvalue { double, double } %t4, 1
  %t6 = fadd double %t2, %t5
  ret double %t6
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [8 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [16 x i8], align 8
  %v36 = alloca { double, double }, align 8
  %v37 = alloca { double, double }, align 8
  %v38 = alloca { double, double }, align 8
  %v39 = alloca { double, double }, align 8
  %v40 = alloca { double, double }, align 8
  %v41 = alloca { double, double }, align 8
  %v42 = alloca i32, align 4
  %t0 = insertvalue { double, double } poison, double 0.0, 0
  %t1 = insertvalue { double, double } %t0, double 0x4000000000000000, 1
  %t2 = extractvalue { double, double } %t1, 0
  %t3 = extractvalue { double, double } %t1, 1
  %t4 = fadd double 0x3FF0000000000000, %t2
  %t5 = insertvalue { double, double } poison, double %t4, 0
  %t6 = insertvalue { double, double } %t5, double %t3, 1
  store { double, double } %t6, ptr %v36, align 8
  %t7 = insertvalue { double, double } poison, double 0.0, 0
  %t8 = insertvalue { double, double } %t7, double 0x3FF0000000000000, 1
  %t9 = extractvalue { double, double } %t8, 0
  %t10 = extractvalue { double, double } %t8, 1
  %t11 = fsub double 0x4008000000000000, %t9
  %t12 = fneg double %t10
  %t13 = insertvalue { double, double } poison, double %t11, 0
  %t14 = insertvalue { double, double } %t13, double %t12, 1
  store { double, double } %t14, ptr %v37, align 8
  %t15 = load { double, double }, ptr %v37, align 8
  store { double, double } %t15, ptr %m0, align 8
  %t16 = load { double, double }, ptr %v36, align 8
  store { double, double } %t16, ptr %m1, align 8
  call void @"product"(ptr sret([16 x i8]) align 8 %m2, ptr %m1, ptr %m0)
  %t17 = load { double, double }, ptr %m2, align 8
  store { double, double } %t17, ptr %v38, align 8
  %t18 = load { double, double }, ptr %v36, align 8
  store { double, double } %t18, ptr %m3, align 8
  call void @"scale"(ptr sret([16 x i8]) align 8 %m4, ptr %m3, double 0x4000000000000000)
  %t19 = load { double, double }, ptr %m4, align 8
  store { double, double } %t19, ptr %v39, align 8
  %t20 = sitofp i32 0 to double
  %t21 = insertvalue { double, double } poison, double %t20, 0
  %t22 = insertvalue { double, double } %t21, double 0.0, 1
  store { double, double } %t22, ptr %v40, align 8
  call void @"set_parts"(ptr %v40)
  %t23 = load { double, double }, ptr %v36, align 8
  store { double, double } %t23, ptr %m5, align 8
  call void @"negate_and_conjugate"(ptr sret([16 x i8]) align 8 %m6, ptr %m5)
  %t24 = load { double, double }, ptr %m6, align 8
  store { double, double } %t24, ptr %v41, align 8
  store i32 0, ptr %v42, align 4
  %t25 = getelementptr inbounds { double, double }, ptr %v38, i32 0, i32 0
  %t26 = load double, ptr %t25, align 8
  %t27 = fcmp oeq double %t26, 0x4014000000000000
  br i1 %t27, label %L1, label %L2
L1:
  %t28 = getelementptr inbounds { double, double }, ptr %v38, i32 0, i32 1
  %t29 = load double, ptr %t28, align 8
  %t30 = fcmp oeq double %t29, 0x4014000000000000
  br label %L2
L2:
  %t31 = phi i1 [ false, %L0 ], [ %t30, %L1 ]
  %t32 = load i32, ptr %v42, align 4
  %t33 = zext i1 %t31 to i32
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v42, align 4
  %t35 = load { double, double }, ptr %v39, align 8
  %t36 = insertvalue { double, double } poison, double 0.0, 0
  %t37 = insertvalue { double, double } %t36, double 0x4010000000000000, 1
  %t38 = extractvalue { double, double } %t37, 0
  %t39 = extractvalue { double, double } %t37, 1
  %t40 = fadd double 0x4008000000000000, %t38
  %t41 = insertvalue { double, double } poison, double %t40, 0
  %t42 = insertvalue { double, double } %t41, double %t39, 1
  %t43 = extractvalue { double, double } %t35, 0
  %t44 = extractvalue { double, double } %t42, 0
  %t45 = extractvalue { double, double } %t35, 1
  %t46 = extractvalue { double, double } %t42, 1
  %t47 = fcmp oeq double %t43, %t44
  %t48 = fcmp oeq double %t45, %t46
  %t49 = and i1 %t47, %t48
  %t50 = zext i1 %t49 to i32
  %t51 = mul nsw i32 %t50, 4
  %t52 = load i32, ptr %v42, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v42, align 4
  %t54 = load { double, double }, ptr %v40, align 8
  %t55 = insertvalue { double, double } poison, double 0.0, 0
  %t56 = insertvalue { double, double } %t55, double 0x4010000000000000, 1
  %t57 = extractvalue { double, double } %t56, 0
  %t58 = extractvalue { double, double } %t56, 1
  %t59 = fadd double 0x4008000000000000, %t57
  %t60 = insertvalue { double, double } poison, double %t59, 0
  %t61 = insertvalue { double, double } %t60, double %t58, 1
  %t62 = extractvalue { double, double } %t54, 0
  %t63 = extractvalue { double, double } %t61, 0
  %t64 = extractvalue { double, double } %t54, 1
  %t65 = extractvalue { double, double } %t61, 1
  %t66 = fcmp oeq double %t62, %t63
  %t67 = fcmp oeq double %t64, %t65
  %t68 = and i1 %t66, %t67
  %t69 = zext i1 %t68 to i32
  %t70 = mul nsw i32 %t69, 8
  %t71 = load i32, ptr %v42, align 4
  %t72 = add nsw i32 %t71, %t70
  store i32 %t72, ptr %v42, align 4
  %t73 = getelementptr inbounds { double, double }, ptr %v41, i32 0, i32 0
  %t74 = load double, ptr %t73, align 8
  %t75 = fcmp oeq double %t74, 0x3FF0000000000000
  br i1 %t75, label %L3, label %L4
L3:
  %t76 = getelementptr inbounds { double, double }, ptr %v41, i32 0, i32 1
  %t77 = load double, ptr %t76, align 8
  %t78 = fneg double 0x4018000000000000
  %t79 = fcmp oeq double %t77, %t78
  br label %L4
L4:
  %t80 = phi i1 [ false, %L2 ], [ %t79, %L3 ]
  %t81 = zext i1 %t80 to i32
  %t82 = mul nsw i32 %t81, 16
  %t83 = load i32, ptr %v42, align 4
  %t84 = add nsw i32 %t83, %t82
  store i32 %t84, ptr %v42, align 4
  %t85 = load { double, double }, ptr %v36, align 8
  store { double, double } %t85, ptr %m7, align 8
  %t86 = load { double, double }, ptr %v36, align 8
  store { double, double } %t86, ptr %m8, align 8
  %t87 = call i32 @"same"(ptr %m8, ptr %m7)
  %t88 = mul nsw i32 %t87, 32
  %t89 = load { double, double }, ptr %v37, align 8
  store { double, double } %t89, ptr %m9, align 8
  %t90 = load { double, double }, ptr %v36, align 8
  store { double, double } %t90, ptr %m10, align 8
  %t91 = call i32 @"same"(ptr %m10, ptr %m9)
  %t92 = mul nsw i32 %t91, 64
  %t93 = add nsw i32 %t88, %t92
  %t94 = load i32, ptr %v42, align 4
  %t95 = add nsw i32 %t94, %t93
  store i32 %t95, ptr %v42, align 4
  %t96 = load { float, float }, ptr @"zero_float", align 4
  store { float, float } %t96, ptr %m11, align 4
  %t97 = load i64, ptr %m11, align 4
  %t98 = call i32 @"nonzero"(i64 %t97)
  %t99 = mul nsw i32 %t98, 128
  %t100 = insertvalue { float, float } poison, float 0.0, 0
  %t101 = insertvalue { float, float } %t100, float 0x3FF0000000000000, 1
  store { float, float } %t101, ptr %m12, align 4
  %t102 = load i64, ptr %m12, align 4
  %t103 = call i32 @"nonzero"(i64 %t102)
  %t104 = mul nsw i32 %t103, 256
  %t105 = add nsw i32 %t99, %t104
  %t106 = load i32, ptr %v42, align 4
  %t107 = add nsw i32 %t106, %t105
  store i32 %t107, ptr %v42, align 4
  %t108 = load { double, double }, ptr @"constant_part", align 8
  store { double, double } %t108, ptr %m13, align 8
  %t109 = call double @"parts"(ptr %m13)
  %t110 = fneg double 0x3FF0000000000000
  %t111 = fcmp oeq double %t109, %t110
  %t112 = zext i1 %t111 to i32
  %t113 = mul nsw i32 %t112, 512
  %t114 = load i32, ptr %v42, align 4
  %t115 = add nsw i32 %t114, %t113
  store i32 %t115, ptr %v42, align 4
  %t116 = load { double, double }, ptr %v37, align 8
  store { double, double } %t116, ptr %m14, align 8
  %t117 = call double @"as_real"(ptr %m14)
  %t118 = fcmp oeq double %t117, 0x4000000000000000
  %t119 = zext i1 %t118 to i32
  %t120 = mul nsw i32 %t119, 1024
  %t121 = load i32, ptr %v42, align 4
  %t122 = add nsw i32 %t121, %t120
  store i32 %t122, ptr %v42, align 4
  %t123 = load i32, ptr %v42, align 4
  ret i32 %t123
}

