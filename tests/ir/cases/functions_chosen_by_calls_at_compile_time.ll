target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?B@n0@@3MA" = dso_local global [4 x i8] c"\00\00@@", align 4

@"?arr@n0@@3PAHA" = dso_local global [6 x i32] zeroinitializer, align 4

@"?t@n5@@3UT@1@B" = internal global [1 x i8] zeroinitializer, align 1

@"?a@n7@@3PAHA" = dso_local global [32 x i32] zeroinitializer, align 4

@"?a@n8@@3UA@n@1@B" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"?v@n10@@3HA" = dso_local global i32 772744, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?f@n11@@YAHXZ"()
  store i32 %t0, ptr @"?v@n11@@3HA", align 4
  ret void
}

@"?v@n11@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?v@n12@@3HA" = dso_local global i32 12441008, align 4

@"?v@n13@@3HA" = dso_local global i32 1607, align 4

@"?v@n14@@3HA" = dso_local global i32 1253, align 4

@"?F@n15@@3HA" = dso_local global i32 11399, align 4

@"?v@n16@@3HA" = dso_local global i32 335, align 4

@"?A@n17@@3U?$Arr@H$04@1@B" = internal constant [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"?B@n17@@3U?$Arr@H$04@1@B" = internal constant [20 x i8] c"\05\00\00\00\04\00\00\00\03\00\00\00\02\00\00\00\01\00\00\00", align 4

@"?F@n22@@3HA" = dso_local global i32 177055, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = load float, ptr @"?B@n0@@3MA", align 4
  %t1 = fadd float 0x4066800000000000, %t0
  %t2 = fpext float %t1 to double
  %t3 = fadd double %t2, 0x4018000000000000
  %t4 = fpext float 0x4010000000000000 to double
  %t5 = fadd double %t3, %t4
  %t6 = fpext float 0x4014000000000000 to double
  %t7 = fadd double %t5, %t6
  %t8 = fptosi double %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t9, 24
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 4, 1000
  %t1 = mul nsw i32 4294967293, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 200
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = add nsw i32 11145211, 53
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  ret i32 21121321
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  ret i32 123111
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  ret i32 408326
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %t0 = sitofp i32 1000 to float
  %t1 = fmul float 0x404F65DC20000000, %t0
  %t2 = fptosi float %t1 to i32
  %t3 = sitofp i32 3 to float
  %t4 = sitofp i32 4 to float
  %t5 = call ptr @"??0V@n6@@QEAA@MM@Z"(ptr %m0, float %t3, float %t4)
  %t6 = load i64, ptr %m0, align 4
  %t7 = sitofp i32 2 to float
  %t8 = sitofp i32 1 to float
  %t9 = call ptr @"??0V@n6@@QEAA@MM@Z"(ptr %m1, float %t8, float %t7)
  %t10 = load i64, ptr %m1, align 4
  %t11 = call float @"?dot@n6@@YAMUV@1@0@Z"(i64 %t10, i64 %t6)
  %t12 = fptosi float %t11 to i32
  %t13 = mul nsw i32 %t12, 1000000
  %t14 = add nsw i32 %t2, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  switch i32 27, label %L1 [
    i32 27, label %L2
  ]
L2:
  %t0 = sext i32 16 to i64
  %t1 = add i64 128, %t0
  %t2 = sext i32 27 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
L1:
  ret i32 0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  ret i32 63207
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  ret i32 761239
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n10@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n11@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n12@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n13@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n14@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?F@n15@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@n16@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %t0 = call ptr @"??A?$Arr@H$04@n17@@QEBAAEBHH@Z"(ptr @"?A@n17@@3U?$Arr@H$04@1@B", i32 0)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??A?$Arr@H$04@n17@@QEBAAEBHH@Z"(ptr @"?B@n17@@3U?$Arr@H$04@1@B", i32 1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??A?$Arr@H$04@n17@@QEBAAEBHH@Z"(ptr @"?B@n17@@3U?$Arr@H$04@1@B", i32 4)
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 60, 100
  %t1 = urem i32 440920331, 97
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %t0 = sitofp i32 100 to float
  %t1 = fdiv float 0x4130CAD100000000, %t0
  %t2 = fptosi float %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  ret i32 11399
}

define dso_local i32 @"?run@n21@@YAHXZ"() {
L0:
  ret i32 9473
}

define dso_local i32 @"?run@n22@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?F@n22@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n23@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n23@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@n24@@YAHXZ"() {
L0:
  ret i32 23000
}

define dso_local i32 @"?run@n25@@YAHXZ"() {
L0:
  ret i32 1223
}

define dso_local i32 @"?run@n26@@YAHXZ"() {
L0:
  %v550 = alloca float, align 4
  %v551 = alloca ptr, align 8
  %t0 = fptrunc double 0x3FD99999A6666666 to float
  %t1 = fadd float 0x3FD3333340000000, %t0
  %t2 = fadd float %t1, 0x400AAAAAA0000000
  %t3 = fptrunc double 0x3FB999999999999A to float
  %t4 = fadd float %t2, %t3
  %t5 = fadd float %t4, 0x3FC99999A0000000
  %t6 = fadd float %t5, 0x3FD99999A0000000
  %t7 = fadd float %t6, 0x3FE3333340000000
  %t8 = fptrunc double 0x3FE3333340000000 to float
  %t9 = fadd float %t7, %t8
  %t10 = load float, ptr @"?c@S@n26@@2MB", align 4
  %t11 = fadd float %t9, %t10
  %t12 = load float, ptr @"?v@?$M@M@n26@@2MB", align 4
  %t13 = fadd float %t11, %t12
  %t14 = load double, ptr @"?v@?$M@N@n26@@2NB", align 8
  %t15 = fptrunc double %t14 to float
  %t16 = fadd float %t13, %t15
  store float %t16, ptr %v550, align 4
  store ptr @"?F@n26@@3MB", ptr %v551, align 8
  %t17 = load float, ptr %v550, align 4
  %t18 = sitofp i32 1000 to float
  %t19 = fmul float %t17, %t18
  %t20 = fptosi float %t19 to i32
  %t21 = fmul double 0x7E37E43C8800759C, 0x7E37E43C8800759C
  %t22 = fptrunc double %t21 to float
  %t23 = sitofp i32 1 to float
  %t24 = fcmp ogt float %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t20, %t25
  %t27 = fneg float 0x0000000000000000
  %t28 = sitofp i32 1 to float
  %t29 = fdiv float %t28, %t27
  %t30 = sitofp i32 0 to float
  %t31 = fcmp olt float %t29, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 2
  %t34 = add nsw i32 %t26, %t33
  %t35 = sitofp i32 1 to double
  %t36 = fdiv double %t35, 0x4008000000000000
  %t37 = sitofp i32 100 to double
  %t38 = fmul double %t36, %t37
  %t39 = fptosi double %t38 to i32
  %t40 = add nsw i32 %t34, %t39
  %t41 = sitofp i32 0 to float
  %t42 = fcmp ogt float 0x37A16C2000000000, %t41
  %t43 = zext i1 %t42 to i32
  %t44 = mul nsw i32 %t43, 7
  %t45 = add nsw i32 %t40, %t44
  %t46 = load ptr, ptr %v551, align 8
  %t47 = load float, ptr %t46, align 4
  %t48 = fcmp oeq float %t47, 0x3FD3333340000000
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 9
  %t51 = add nsw i32 %t45, %t50
  %t52 = call float @"fabsf"(float 0x3FD3333340000000)
  %t53 = sitofp i32 100 to float
  %t54 = fmul float %t52, %t53
  %t55 = fptosi float %t54 to i32
  %t56 = add nsw i32 %t51, %t55
  ret i32 %t56
}

define dso_local i32 @"?run@n27@@YAHXZ"() {
L0:
  %t0 = call double @"??$w@$02@?$M@N@n27@@SANXZ"()
  %t1 = sitofp i32 1000 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n28@@YAHXZ"() {
L0:
  %t0 = load float, ptr @"?v@?$M@M@n28@@2MB", align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = mul nsw i32 2, 100
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v575 = alloca i32, align 4
  store i32 0, ptr %v575, align 4
  %t0 = load i32, ptr %v575, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v575, align 4
  %t4 = load i32, ptr %v575, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v575, align 4
  %t8 = load i32, ptr %v575, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v575, align 4
  %t12 = load i32, ptr %v575, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v575, align 4
  %t16 = load i32, ptr %v575, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v575, align 4
  %t20 = load i32, ptr %v575, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v575, align 4
  %t24 = load i32, ptr %v575, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v575, align 4
  %t28 = load i32, ptr %v575, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v575, align 4
  %t32 = load i32, ptr %v575, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v575, align 4
  %t36 = load i32, ptr %v575, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v575, align 4
  %t40 = load i32, ptr %v575, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v575, align 4
  %t44 = load i32, ptr %v575, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v575, align 4
  %t48 = load i32, ptr %v575, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v575, align 4
  %t52 = load i32, ptr %v575, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v575, align 4
  %t56 = load i32, ptr %v575, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v575, align 4
  %t60 = load i32, ptr %v575, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v575, align 4
  %t64 = load i32, ptr %v575, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v575, align 4
  %t68 = load i32, ptr %v575, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v575, align 4
  %t72 = load i32, ptr %v575, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v575, align 4
  %t76 = load i32, ptr %v575, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?run@n19@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v575, align 4
  %t80 = load i32, ptr %v575, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?run@n20@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v575, align 4
  %t84 = load i32, ptr %v575, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?run@n21@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v575, align 4
  %t88 = load i32, ptr %v575, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?run@n22@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v575, align 4
  %t92 = load i32, ptr %v575, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?run@n23@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v575, align 4
  %t96 = load i32, ptr %v575, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?run@n24@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v575, align 4
  %t100 = load i32, ptr %v575, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?run@n25@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v575, align 4
  %t104 = load i32, ptr %v575, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?run@n26@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v575, align 4
  %t108 = load i32, ptr %v575, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?run@n27@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v575, align 4
  %t112 = load i32, ptr %v575, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?run@n28@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v575, align 4
  %t116 = load i32, ptr %v575, align 4
  %t117 = urem i32 %t116, 1000003
  ret i32 %t117
}

define linkonce_odr dso_local i32 @"?f@n11@@YAHXZ"() comdat {
L0:
  %v228 = alloca [16 x i8], align 8
  store i32 2, ptr %v228, align 4
  %t0 = getelementptr inbounds i8, ptr %v228, i64 8
  store double 0x3FF8000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v228, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 1 to double
  %t4 = fadd double %t2, %t3
  store double %t4, ptr %t1, align 8
  %t5 = load double, ptr %t1, align 8
  %t6 = call ptr @"?d@S@n11@@QEBAAEBNXZ"(ptr %v228)
  %t7 = call double @"?two@n11@@YANAEBNN@Z"(ptr %t6, double %t5)
  %t8 = sitofp i32 100 to double
  %t9 = fmul double %t7, %t8
  %t10 = fptosi double %t9 to i32
  %t11 = load i32, ptr %v228, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v228, align 4
  %t13 = call ptr @"?k@S@n11@@QEBAAEBHXZ"(ptr %v228)
  %t14 = call i32 @"?ti@n11@@YAHAEBHH@Z"(ptr %t13, i32 %t11)
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i32, ptr %v228, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v228, align 4
  %t18 = load i32, ptr %v228, align 4
  %t19 = call ptr @"??BS@n11@@QEAAAEAHXZ"(ptr %v228)
  %t20 = call i32 @"?ti@n11@@YAHAEBHH@Z"(ptr %t19, i32 %t18)
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

$"?f@n11@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@n6@@QEAA@MM@Z"(ptr %this, float %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v135 = alloca float, align 4
  %v136 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v135, align 4
  store float %a1, ptr %v136, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v135, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load float, ptr %v136, align 4
  store float %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@n6@@QEAA@MM@Z" = comdat any

define linkonce_odr dso_local float @"?dot@n6@@YAMUV@1@0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v138 = alloca [8 x i8], align 4
  %v139 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v138, align 4
  store i64 %a1, ptr %v139, align 4
  %t0 = load float, ptr %v138, align 4
  %t1 = load float, ptr %v139, align 4
  %t2 = fmul float %t0, %t1
  %t3 = getelementptr inbounds i8, ptr %v138, i64 4
  %t4 = load float, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v139, i64 4
  %t6 = load float, ptr %t5, align 4
  %t7 = fmul float %t4, %t6
  %t8 = fadd float %t2, %t7
  ret float %t8
}

$"?dot@n6@@YAMUV@1@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$04@n17@@QEBAAEBHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v334 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v334, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v334, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@H$04@n17@@QEBAAEBHH@Z" = comdat any

define internal i32 @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v489 = alloca ptr, align 8
  %v490 = alloca i32, align 4
  store ptr %a0, ptr %v489, align 8
  store i32 %a1, ptr %v490, align 4
  %t0 = load i32, ptr %v490, align 4
  %t1 = load ptr, ptr %v489, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v489, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?f@n23@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v486 = alloca i32, align 4
  %v487 = alloca i32, align 4
  %v488 = alloca i32, align 4
  store i32 1, ptr %v486, align 4
  store i32 2, ptr %v487, align 4
  %t0 = load i32, ptr %v487, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v487, align 4
  %t2 = call i32 @"??$inv@UAd@n23@@AEAHAEAHAEAH@n23@@YA?A_T$$QEAUAd@0@AEAH11@Z"(ptr %m0, ptr %v486, ptr %v487, ptr %v487)
  store i32 %t2, ptr %v488, align 4
  %t3 = load i32, ptr %v488, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr %v486, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v486, align 4
  %t7 = call i32 @"??$inv@V<lambda_1>@?1??f@n23@@YAHXZ@AEAHAEAH@n23@@YA?A_T$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAH1@Z"(ptr %m1, ptr %v486, ptr %v486)
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v488, align 4
  %t9 = load i32, ptr %v488, align 4
  %t10 = load i32, ptr %v486, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

$"?f@n23@@YAHXZ" = comdat any

define linkonce_odr dso_local double @"??$w@$02@?$M@N@n27@@SANXZ"() comdat {
L0:
  %t0 = sitofp i32 3 to double
  %t1 = call double @"?h@?$M@N@n27@@SANN@Z"(double %t0)
  %t2 = load double, ptr @"?v@?$M@N@n27@@2NB", align 8
  %t3 = fadd double %t1, %t2
  ret double %t3
}

$"??$w@$02@?$M@N@n27@@SANXZ" = comdat any

define linkonce_odr dso_local ptr @"?d@S@n11@@QEBAAEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?d@S@n11@@QEBAAEBNXZ" = comdat any

define linkonce_odr dso_local double @"?two@n11@@YANAEBNN@Z"(ptr %a0, double %a1) comdat {
L0:
  %v221 = alloca ptr, align 8
  %v222 = alloca double, align 8
  store ptr %a0, ptr %v221, align 8
  store double %a1, ptr %v222, align 8
  %t0 = load ptr, ptr %v221, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = load double, ptr %v222, align 8
  %t5 = fadd double %t3, %t4
  ret double %t5
}

$"?two@n11@@YANAEBNN@Z" = comdat any

define linkonce_odr dso_local ptr @"?k@S@n11@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g@n11@@3HB"
}

$"?k@S@n11@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"?ti@n11@@YAHAEBHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v224 = alloca ptr, align 8
  %v225 = alloca i32, align 4
  store ptr %a0, ptr %v224, align 8
  store i32 %a1, ptr %v225, align 4
  %t0 = load ptr, ptr %v224, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v225, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?ti@n11@@YAHAEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BS@n11@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BS@n11@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$inv@UAd@n23@@AEAHAEAHAEAH@n23@@YA?A_T$$QEAUAd@0@AEAH11@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v475 = alloca ptr, align 8
  %v577 = alloca ptr, align 8
  %v578 = alloca ptr, align 8
  %v579 = alloca ptr, align 8
  store ptr %a0, ptr %v475, align 8
  store ptr %a1, ptr %v577, align 8
  store ptr %a2, ptr %v578, align 8
  store ptr %a3, ptr %v579, align 8
  %t0 = load ptr, ptr %v475, align 8
  %t1 = call ptr @"??$fwd@UAd@n23@@@n23@@YA$$QEAUAd@0@AEAU10@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v579, align 8
  %t3 = call ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v578, align 8
  %t6 = call ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %t5)
  %t7 = load ptr, ptr %v577, align 8
  %t8 = call ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %t7)
  %t9 = call i32 @"??RAd@n23@@QEBAHAEAHAEBHH@Z"(ptr %t1, ptr %t8, ptr %t6, i32 %t4)
  ret i32 %t9
}

$"??$inv@UAd@n23@@AEAHAEAHAEAH@n23@@YA?A_T$$QEAUAd@0@AEAH11@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inv@V<lambda_1>@?1??f@n23@@YAHXZ@AEAHAEAH@n23@@YA?A_T$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v475 = alloca ptr, align 8
  %v577 = alloca ptr, align 8
  %v578 = alloca ptr, align 8
  store ptr %a0, ptr %v475, align 8
  store ptr %a1, ptr %v577, align 8
  store ptr %a2, ptr %v578, align 8
  %t0 = load ptr, ptr %v475, align 8
  %t1 = call ptr @"??$fwd@V<lambda_1>@?1??f@n23@@YAHXZ@@n23@@YA$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAV1?1??20@YAHXZ@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v578, align 8
  %t3 = call ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v577, align 8
  %t6 = call ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %t5)
  %t7 = call i32 @"lambda.0"(ptr %t1, ptr %t6, i32 %t4)
  ret i32 %t7
}

$"??$inv@V<lambda_1>@?1??f@n23@@YAHXZ@AEAHAEAH@n23@@YA?A_T$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAH1@Z" = comdat any

define linkonce_odr dso_local double @"?h@?$M@N@n27@@SANN@Z"(double %a0) comdat {
L0:
  %v558 = alloca double, align 8
  store double %a0, ptr %v558, align 8
  %t0 = load double, ptr %v558, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fdiv double %t0, %t1
  ret double %t2
}

$"?h@?$M@N@n27@@SANN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@UAd@n23@@@n23@@YA$$QEAUAd@0@AEAU10@@Z"(ptr %a0) comdat {
L0:
  %v470 = alloca ptr, align 8
  store ptr %a0, ptr %v470, align 8
  %t0 = load ptr, ptr %v470, align 8
  ret ptr %t0
}

$"??$fwd@UAd@n23@@@n23@@YA$$QEAUAd@0@AEAU10@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAH@n23@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v470 = alloca ptr, align 8
  store ptr %a0, ptr %v470, align 8
  %t0 = load ptr, ptr %v470, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@n23@@YAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RAd@n23@@QEBAHAEAHAEBHH@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v481 = alloca ptr, align 8
  %v482 = alloca ptr, align 8
  %v483 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v481, align 8
  store ptr %a1, ptr %v482, align 8
  store i32 %a2, ptr %v483, align 4
  %t0 = load ptr, ptr %v482, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v481, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v481, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v482, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr %v483, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"??RAd@n23@@QEBAHAEAHAEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_1>@?1??f@n23@@YAHXZ@@n23@@YA$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAV1?1??20@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v470 = alloca ptr, align 8
  store ptr %a0, ptr %v470, align 8
  %t0 = load ptr, ptr %v470, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_1>@?1??f@n23@@YAHXZ@@n23@@YA$$QEAV<lambda_1>@?1??f@0@YAHXZ@AEAV1?1??20@YAHXZ@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?c@S@n26@@2MB" = comdat any

@"?c@S@n26@@2MB" = linkonce_odr dso_local constant [4 x i8] c"gff?", comdat, align 4

$"?v@?$M@M@n26@@2MB" = comdat any

@"?v@?$M@M@n26@@2MB" = linkonce_odr dso_local constant [4 x i8] c"333?", comdat, align 4

$"?v@?$M@N@n26@@2NB" = comdat any

@"?v@?$M@N@n26@@2NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00`ff\E6?", comdat, align 8

@"?F@n26@@3MB" = internal constant [4 x i8] c"\9A\99\99>", align 4

$"?v@?$M@M@n28@@2MB" = comdat any

@"?v@?$M@M@n28@@2MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00 @", comdat, align 4

$"?v@?$M@N@n27@@2NB" = comdat any

@"?v@?$M@N@n27@@2NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\04@", comdat, align 8

@"?g@n11@@3HB" = internal constant [4 x i8] c"\03\00\00\00", align 4

declare dso_local float @"fabsf"(float)

