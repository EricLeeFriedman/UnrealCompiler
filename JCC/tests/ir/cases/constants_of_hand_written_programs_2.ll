target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?told@@3IA" = dso_local global i32 0, align 4

define dso_local void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?told@@3IA", align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v12, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v12, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr @"?told@@3IA", align 4
  br label %L1
L3:
  ret void
}

define dso_local void @"?add@@YAXN@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load i32, ptr @"?told@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load double, ptr %v14, align 8
  %t3 = sitofp i32 8 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i64
  %t6 = trunc i64 %t5 to i32
  %t7 = add i32 %t1, %t6
  store i32 %t7, ptr @"?told@@3IA", align 4
  ret void
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  store i32 24241211, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call i32 @"?g@n1@@YAHXZ"()
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 124241211, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = call i32 @"?g@n2@@YAHXZ"()
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 2121211, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  call void @"??$tell@H@@YAXPEBDH@Z"(ptr @.str.0, i32 %t0)
  %t1 = load i32, ptr %v84, align 4
  %t2 = call i32 @"?g@n3@@YAHXZ"()
  %t3 = icmp eq i32 %t1, %t2
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v105 = alloca i32, align 4
  %t0 = call i32 @"?g@n4@@YAHXZ"()
  store i32 %t0, ptr %v105, align 4
  %t1 = load i32, ptr %v105, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  store i32 11211111, ptr %v119, align 4
  %t0 = load i32, ptr %v119, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v140 = alloca i32, align 4
  store i32 232321311, ptr %v140, align 4
  %t0 = load i32, ptr %v140, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v166 = alloca i32, align 4
  store i32 232321332, ptr %v166, align 4
  %t0 = load i32, ptr %v166, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %v193 = alloca i64, align 8
  store i64 5655142411, ptr %v193, align 8
  %t0 = load i64, ptr %v193, align 8
  call void @"??$tell@_J@@YAXPEBD_J@Z"(ptr @.str.1, i64 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v236 = alloca i32, align 4
  %v237 = alloca i32, align 4
  %t0 = call i32 @"?g@n9@@YAHXZ"()
  store i32 %t0, ptr %v236, align 4
  store i32 1121211, ptr %v237, align 4
  %t1 = load i32, ptr %v237, align 4
  %t2 = load i32, ptr %v236, align 4
  call void @"??$tell@HH@@YAXPEBDHH@Z"(ptr @.str.2, i32 %t2, i32 %t1)
  ret i32 0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %v258 = alloca i32, align 4
  store i32 112112112, ptr %v258, align 4
  %t0 = load i32, ptr %v258, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v282 = alloca i32, align 4
  %v283 = alloca i32, align 4
  store i32 123121233, ptr %v282, align 4
  store i32 31214, ptr %v283, align 4
  %t0 = load i32, ptr %v283, align 4
  %t1 = load i32, ptr %v282, align 4
  call void @"??$tell@HH@@YAXPEBDHH@Z"(ptr @.str.2, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v320 = alloca i32, align 4
  %t0 = call i32 @"?g@n12@@YAHXZ"()
  store i32 %t0, ptr %v320, align 4
  %t1 = load i32, ptr %v320, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v363 = alloca i32, align 4
  store i32 131121311, ptr %v363, align 4
  %t0 = load i32, ptr %v363, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v392 = alloca i32, align 4
  store i32 113321, ptr %v392, align 4
  %t0 = load i32, ptr %v392, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %v414 = alloca i32, align 4
  store i32 131132, ptr %v414, align 4
  %t0 = load i32, ptr %v414, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %v430 = alloca i32, align 4
  store i32 132, ptr %v430, align 4
  %t0 = load i32, ptr %v430, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %v453 = alloca i32, align 4
  store i32 132131, ptr %v453, align 4
  %t0 = load i32, ptr %v453, align 4
  ret i32 %t0
}

define dso_local i32 @"?f@n18@@YAHH@Z"(i32 %a0) {
L0:
  %v466 = alloca i32, align 4
  store i32 %a0, ptr %v466, align 4
  ret i32 0
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %v470 = alloca [8 x i8], align 4
  %v471 = alloca [8 x i8], align 4
  %v472 = alloca [16 x i8], align 8
  %v473 = alloca [16 x i8], align 8
  %v475 = alloca [16 x i8], align 8
  %v476 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v470, ptr align 4 @.const.0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v471, ptr align 4 @.const.1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v472, ptr align 8 @.const.2, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v473, ptr align 8 @.const.4, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v475, ptr align 8 @.const.5, i64 16, i1 false)
  %t0 = load i32, ptr %v470, align 4
  %t1 = load i32, ptr %v471, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load double, ptr %v472, align 8
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v473, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v475, align 8
  %t10 = call i32 %t9(i32 1)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %v494 = alloca [8 x i8], align 4
  %v495 = alloca [8 x i8], align 4
  %v496 = alloca [16 x i8], align 8
  %v497 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v494, ptr align 4 @.const.6, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v495, ptr align 4 @.const.7, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v496, ptr align 8 @.const.8, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v497, ptr align 4 @.const.9, i64 8, i1 false)
  %t0 = load i32, ptr %v494, align 4
  %t1 = load i32, ptr %v495, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i64, ptr %v496, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v497, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %v537 = alloca i32, align 4
  %v538 = alloca i32, align 4
  %v539 = alloca i32, align 4
  %v540 = alloca i32, align 4
  %v541 = alloca i32, align 4
  %v542 = alloca i32, align 4
  %v543 = alloca i32, align 4
  %v544 = alloca i32, align 4
  %v545 = alloca [8 x i8], align 4
  %v546 = alloca [8 x i8], align 4
  %v547 = alloca [8 x i8], align 4
  %v548 = alloca [8 x i8], align 4
  %v549 = alloca [8 x i8], align 4
  store i32 3, ptr %v537, align 4
  store i32 0, ptr %v538, align 4
  store i32 4, ptr %v539, align 4
  store i32 0, ptr %v540, align 4
  store i32 5, ptr %v541, align 4
  store i32 6, ptr %v542, align 4
  %t0 = call i32 @"??$lb@H$$V@n20@@YAHXZ"()
  store i32 %t0, ptr %v543, align 4
  store i32 7, ptr %v544, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v545, ptr align 4 @.const.10, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v546, ptr align 4 @.const.11, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v547, ptr align 4 @.const.12, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v548, ptr align 4 @.const.13, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v549, ptr align 4 @.const.14, i64 8, i1 false)
  %t1 = load i32, ptr %v537, align 4
  %t2 = load i32, ptr %v538, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v539, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v540, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v541, align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v542, align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v543, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v544, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v545, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = load i32, ptr %v546, align 4
  %t23 = mul nsw i32 %t22, 11
  %t24 = add nsw i32 %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v547, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 13
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v548, align 4
  %t30 = mul nsw i32 %t29, 17
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr %v549, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 19
  %t35 = add nsw i32 %t31, %t34
  ret i32 %t35
}

define dso_local i32 @"?run@n21@@YAHXZ"() {
L0:
  %v579 = alloca [8 x i8], align 4
  %v580 = alloca [8 x i8], align 4
  %v581 = alloca [12 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v579, ptr align 4 @.const.15, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v580, ptr align 4 @.const.16, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v581, ptr align 4 @.const.17, i64 12, i1 false)
  %t0 = load i32, ptr %v579, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v579, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v580, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v580, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v581, align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v581, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n22@@YAHXZ"() {
L0:
  %v596 = alloca i32, align 4
  store i32 134, ptr %v596, align 4
  %t0 = load i32, ptr %v596, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n23@@YAHXZ"() {
L0:
  %v628 = alloca i32, align 4
  store i32 85, ptr %v628, align 4
  %t0 = load i32, ptr %v628, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n24@@YAHXZ"() {
L0:
  %v646 = alloca i32, align 4
  %v647 = alloca i32, align 4
  store i32 35253, ptr %v646, align 4
  store i32 55051, ptr %v647, align 4
  %t0 = load i32, ptr %v646, align 4
  %t1 = load i32, ptr %v647, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n25@@YAHXZ"() {
L0:
  %v684 = alloca i32, align 4
  store i32 106, ptr %v684, align 4
  %t0 = load i32, ptr %v684, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n26@@YAHXZ"() {
L0:
  %v742 = alloca i32, align 4
  store i32 561, ptr %v742, align 4
  %t0 = load i32, ptr %v742, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v744 = alloca i32, align 4
  %v745 = alloca [26 x i32], align 4
  %v746 = alloca i32, align 4
  store i32 0, ptr %v744, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v745, i8 0, i64 104, i1 false)
  %t0 = call i32 @"?run@n1@@YAHXZ"()
  store i32 %t0, ptr %v745, align 4
  %t1 = getelementptr inbounds i8, ptr %v745, i64 4
  %t2 = call i32 @"?run@n2@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v745, i64 8
  %t4 = call i32 @"?run@n3@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v745, i64 12
  %t6 = call i32 @"?run@n4@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v745, i64 16
  %t8 = call i32 @"?run@n5@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v745, i64 20
  %t10 = call i32 @"?run@n6@@YAHXZ"()
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v745, i64 24
  %t12 = call i32 @"?run@n7@@YAHXZ"()
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v745, i64 28
  %t14 = call i32 @"?run@n8@@YAHXZ"()
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v745, i64 32
  %t16 = call i32 @"?run@n9@@YAHXZ"()
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v745, i64 36
  %t18 = call i32 @"?run@n10@@YAHXZ"()
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v745, i64 40
  %t20 = call i32 @"?run@n11@@YAHXZ"()
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v745, i64 44
  %t22 = call i32 @"?run@n12@@YAHXZ"()
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v745, i64 48
  %t24 = call i32 @"?run@n13@@YAHXZ"()
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v745, i64 52
  %t26 = call i32 @"?run@n14@@YAHXZ"()
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v745, i64 56
  %t28 = call i32 @"?run@n15@@YAHXZ"()
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v745, i64 60
  %t30 = call i32 @"?run@n16@@YAHXZ"()
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v745, i64 64
  %t32 = call i32 @"?run@n17@@YAHXZ"()
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v745, i64 68
  %t34 = call i32 @"?run@n18@@YAHXZ"()
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v745, i64 72
  %t36 = call i32 @"?run@n19@@YAHXZ"()
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v745, i64 76
  %t38 = call i32 @"?run@n20@@YAHXZ"()
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v745, i64 80
  %t40 = call i32 @"?run@n21@@YAHXZ"()
  store i32 %t40, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %v745, i64 84
  %t42 = call i32 @"?run@n22@@YAHXZ"()
  store i32 %t42, ptr %t41, align 4
  %t43 = getelementptr inbounds i8, ptr %v745, i64 88
  %t44 = call i32 @"?run@n23@@YAHXZ"()
  store i32 %t44, ptr %t43, align 4
  %t45 = getelementptr inbounds i8, ptr %v745, i64 92
  %t46 = call i32 @"?run@n24@@YAHXZ"()
  store i32 %t46, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v745, i64 96
  %t48 = call i32 @"?run@n25@@YAHXZ"()
  store i32 %t48, ptr %t47, align 4
  %t49 = getelementptr inbounds i8, ptr %v745, i64 100
  %t50 = call i32 @"?run@n26@@YAHXZ"()
  store i32 %t50, ptr %t49, align 4
  store ptr %v745, ptr %m0, align 8
  %t51 = getelementptr inbounds i8, ptr %v745, i64 104
  store ptr %t51, ptr %m1, align 8
  br label %L1
L1:
  %t52 = load ptr, ptr %m0, align 8
  %t53 = load ptr, ptr %m1, align 8
  %t54 = icmp ne ptr %t52, %t53
  br i1 %t54, label %L2, label %L4
L2:
  %t55 = load ptr, ptr %m0, align 8
  %t56 = load i32, ptr %t55, align 4
  store i32 %t56, ptr %v746, align 4
  %t57 = load i32, ptr %v744, align 4
  %t58 = mul i32 %t57, 31
  %t59 = load i32, ptr %v746, align 4
  %t60 = add i32 %t58, %t59
  store i32 %t60, ptr %v744, align 4
  br label %L3
L3:
  %t61 = load ptr, ptr %m0, align 8
  %t62 = getelementptr inbounds i8, ptr %t61, i64 4
  store ptr %t62, ptr %m0, align 8
  br label %L1
L4:
  %t63 = load i32, ptr %v744, align 4
  %t64 = mul i32 %t63, 31
  %t65 = load i32, ptr @"?told@@3IA", align 4
  %t66 = add i32 %t64, %t65
  ret i32 %t66
}

define linkonce_odr dso_local i32 @"?g@n1@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca i32, align 4
  store i32 3, ptr %v37, align 4
  store ptr %v37, ptr %v38, align 8
  store i32 1, ptr %v39, align 4
  store i32 2, ptr %v40, align 4
  %t0 = call i32 @"??$f@AEAH@n1@@YAHAEAH@Z"(ptr %v37)
  %t1 = load ptr, ptr %v38, align 8
  %t2 = call i32 @"??$f@AEAH@n1@@YAHAEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  store i32 3, ptr %m0, align 4
  %t5 = call i32 @"??$f@H@n1@@YAH$$QEAH@Z"(ptr %m0)
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"?r@S@n1@@QEAAAEAHXZ"(ptr %v39)
  %t9 = call i32 @"??$f@AEAH@n1@@YAHAEAH@Z"(ptr %t8)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?c@S@n1@@QEAAAEBHXZ"(ptr %v39)
  %t13 = call i32 @"??$f@AEBH@n1@@YAHAEBH@Z"(ptr %t12)
  %t14 = mul nsw i32 10000, %t13
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"?v@S@n1@@QEAAHXZ"(ptr %v39)
  store i32 %t16, ptr %m1, align 4
  %t17 = call i32 @"??$f@H@n1@@YAH$$QEAH@Z"(ptr %m1)
  %t18 = mul nsw i32 100000, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call i32 @"??$f@AEBH@n1@@YAHAEBH@Z"(ptr %v40)
  %t21 = mul nsw i32 1000000, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$f@H@n1@@YAH$$QEAH@Z"(ptr %v37)
  %t24 = mul nsw i32 10000000, %t23
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

$"?g@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n2@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 3, ptr %v58, align 4
  store ptr %v58, ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store i32 2, ptr %v61, align 4
  store ptr %v58, ptr %v62, align 8
  %t0 = call i32 @"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z"(ptr %v58)
  %t1 = load ptr, ptr %v59, align 8
  %t2 = call i32 @"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z"(ptr %t1)
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t5 = call i32 @"??$f@UA@n2@@@n2@@YAH$$QEAUA@0@@Z"(ptr %m0)
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"?r@S@n2@@QEAAAEAUA@2@XZ"(ptr %v60)
  %t9 = call i32 @"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z"(ptr %t8)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?c@S@n2@@QEBAAEBUA@2@XZ"(ptr %v60)
  %t13 = call i32 @"??$f@AEBUA@n2@@@n2@@YAHAEBUA@0@@Z"(ptr %t12)
  %t14 = mul nsw i32 10000, %t13
  %t15 = add nsw i32 %t11, %t14
  call void @"?v@S@n2@@QEAA?AUA@2@XZ"(ptr %v60, ptr sret([4 x i8]) align 4 %m1)
  %t16 = call i32 @"??$f@UA@n2@@@n2@@YAH$$QEAUA@0@@Z"(ptr %m1)
  %t17 = mul nsw i32 100000, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$f@AEBUA@n2@@@n2@@YAHAEBUA@0@@Z"(ptr %v61)
  %t20 = mul nsw i32 1000000, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$f@UA@n2@@@n2@@YAH$$QEAUA@0@@Z"(ptr %v58)
  %t23 = mul nsw i32 10000000, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr %v62, align 8
  %t26 = call i32 @"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z"(ptr %t25)
  %t27 = mul nsw i32 100000000, %t26
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

$"?g@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$tell@H@@YAXPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v748 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v748, align 4
  %t0 = load i32, ptr %v748, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t0)
  ret void
}

$"??$tell@H@@YAXPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n3@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca i32, align 4
  store i32 1, ptr %v81, align 4
  store i32 0, ptr %v82, align 4
  %t0 = call ptr @"?r@S@n3@@QEAAAEAHXZ"(ptr %v81)
  %t1 = call i32 @"??$f@H@n3@@YAHAEAH@Z"(ptr %t0)
  %t2 = call ptr @"?s@S@n3@@QEAAAEAU12@XZ"(ptr %v81)
  %t3 = call i32 @"??$f@US@n3@@@n3@@YAHAEAUS@0@@Z"(ptr %t2)
  %t4 = mul nsw i32 10, %t3
  %t5 = add nsw i32 %t1, %t4
  call void @"?t@S@n3@@QEAA?AU12@XZ"(ptr %v81, ptr sret([4 x i8]) align 4 %m0)
  %t6 = call i32 @"??$f@US@n3@@@n3@@YAH$$QEAUS@0@@Z"(ptr %m0)
  %t7 = mul nsw i32 100, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$f@H@n3@@YAHAEAH@Z"(ptr %v82)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t8, %t10
  store i32 1, ptr %m1, align 4
  %t12 = call i32 @"??$f@H@n3@@YAH$$QEAH@Z"(ptr %m1)
  %t13 = mul nsw i32 10000, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v82, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v82, align 4
  %t17 = call i32 @"??$f@H@n3@@YAHAEAH@Z"(ptr %v82)
  %t18 = mul nsw i32 100000, %t17
  %t19 = add nsw i32 %t14, %t18
  %t20 = load i32, ptr %v82, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v82, align 4
  store i32 %t20, ptr %m2, align 4
  %t22 = call i32 @"??$f@H@n3@@YAH$$QEAH@Z"(ptr %m2)
  %t23 = mul nsw i32 1000000, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

$"?g@n3@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n4@@YAHXZ"() comdat {
L0:
  %v103 = alloca [16 x i8], align 8
  store i32 1, ptr %v103, align 4
  %t0 = getelementptr inbounds i8, ptr %v103, i64 8
  %t1 = sext i32 5 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = call ptr @"?r@S@n4@@QEAAAEAHXZ"(ptr %v103)
  %t3 = call i32 @"??$f@H@n4@@YAHAEAH@Z"(ptr %t2)
  %t4 = call ptr @"?l@S@n4@@QEAAAEA_JXZ"(ptr %v103)
  %t5 = call i32 @"??$f@_J@n4@@YAHAEA_J@Z"(ptr %t4)
  %t6 = call ptr @"?l@S@n4@@QEAAAEA_JXZ"(ptr %v103)
  %t7 = call ptr @"?s@S@n4@@QEAAAEAU12@XZ"(ptr %v103)
  %t8 = call i32 @"??$h@US@n4@@@n4@@YAHAEAUS@0@AEA_J@Z"(ptr %t7, ptr %t6)
  %t9 = call ptr @"?s@S@n4@@QEAAAEAU12@XZ"(ptr %v103)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = call ptr @"?s@S@n4@@QEAAAEAU12@XZ"(ptr %v103)
  %t12 = call i32 @"??$h@US@n4@@@n4@@YAHAEAUS@0@AEA_J@Z"(ptr %t11, ptr %t10)
  %t13 = load i32, ptr %v103, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = getelementptr inbounds i8, ptr %v103, i64 8
  %t16 = load i64, ptr %t15, align 8
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

$"?g@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$tell@_J@@YAXPEBD_J@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v748 = alloca i64, align 8
  store ptr %a0, ptr %v21, align 8
  store i64 %a1, ptr %v748, align 8
  %t0 = load i64, ptr %v748, align 8
  call void @"??$add@_J@@YAX_J@Z"(i64 %t0)
  ret void
}

$"??$tell@_J@@YAXPEBD_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n9@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v224 = alloca [1 x i8], align 1
  %v225 = alloca [8 x i8], align 4
  %v226 = alloca [4 x i8], align 4
  %v227 = alloca i32, align 4
  %v228 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v225, i8 0, i64 4, i1 false)
  store i32 1, ptr %v225, align 4
  %t0 = getelementptr inbounds i8, ptr %v225, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v226, i8 0, i64 4, i1 false)
  store i32 1, ptr %v226, align 4
  store i32 1, ptr %v227, align 4
  store i32 0, ptr %v228, align 4
  %t1 = load i32, ptr %v228, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??$?HAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %v224, ptr %v226)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v228, align 4
  %t5 = load i32, ptr %v228, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"?r@S@n9@@QEAAAEAUA@2@XZ"(ptr %v225)
  %t8 = call i32 @"??$?HAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %v224, ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v228, align 4
  %t10 = load i32, ptr %v228, align 4
  %t11 = mul nsw i32 %t10, 10
  call void @"?v@S@n9@@QEAA?AUA@2@XZ"(ptr %v225, ptr sret([4 x i8]) align 4 %m0)
  %t12 = call i32 @"??$?HUA@n9@@@W@n9@@QEBAH$$QEAUA@1@@Z"(ptr %v224, ptr %m0)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v228, align 4
  %t14 = load i32, ptr %v228, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = call i32 @"??$?HAEAH@W@n9@@QEBAHAEAH@Z"(ptr %v224, ptr %v227)
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v228, align 4
  %t18 = load i32, ptr %v228, align 4
  %t19 = mul nsw i32 %t18, 10
  store i32 3, ptr %m1, align 4
  %t20 = call i32 @"??$?HH@W@n9@@QEBAH$$QEAH@Z"(ptr %v224, ptr %m1)
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v228, align 4
  %t22 = load i32, ptr %v228, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = call i32 @"??$?AAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %v224, ptr %v226)
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v228, align 4
  %t26 = load i32, ptr %v228, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = call ptr @"?i@S@n9@@QEAAAEAHXZ"(ptr %v225)
  %t29 = call i32 @"??$?AAEAH@W@n9@@QEBAHAEAH@Z"(ptr %v224, ptr %t28)
  %t30 = add nsw i32 %t27, %t29
  store i32 %t30, ptr %v228, align 4
  %t31 = load i32, ptr %v228, align 4
  %t32 = mul nsw i32 %t31, 10
  store i32 4, ptr %m2, align 4
  %t33 = call i32 @"??$?AH@W@n9@@QEBAH$$QEAH@Z"(ptr %v224, ptr %m2)
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v228, align 4
  %t35 = load i32, ptr %v228, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = call ptr @"?r@S@n9@@QEAAAEAUA@2@XZ"(ptr %v225)
  %t38 = call i32 @"??$?RAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %v224, ptr %t37)
  %t39 = add nsw i32 %t36, %t38
  store i32 %t39, ptr %v228, align 4
  %t40 = load i32, ptr %v228, align 4
  ret i32 %t40
}

$"?g@n9@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$tell@HH@@YAXPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v748 = alloca i32, align 4
  %v749 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v748, align 4
  store i32 %a2, ptr %v749, align 4
  %t0 = load i32, ptr %v748, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v749, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t1)
  ret void
}

$"??$tell@HH@@YAXPEBDHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n12@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v312 = alloca i32, align 4
  %v313 = alloca i32, align 4
  %v314 = alloca [3 x i32], align 4
  %v315 = alloca ptr, align 8
  %v316 = alloca ptr, align 8
  %v317 = alloca i32, align 4
  %v318 = alloca [8 x i8], align 8
  store i32 1, ptr %v312, align 4
  store i32 2, ptr %v313, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v314, i8 0, i64 12, i1 false)
  store ptr %v314, ptr %v315, align 8
  %t0 = load ptr, ptr %v315, align 8
  store ptr %t0, ptr %v316, align 8
  %t1 = call i32 @"??$k@H@n12@@YAHAEAH@Z"(ptr %v312)
  store i32 %t1, ptr %v317, align 4
  %t2 = load i32, ptr %v317, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"??$k@$$CBH@n12@@YAHAEBH@Z"(ptr %v313)
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v317, align 4
  %t6 = load i32, ptr %v317, align 4
  %t7 = mul nsw i32 %t6, 10
  store i32 5, ptr %m0, align 4
  %t8 = call i32 @"??$k@H@n12@@YAH$$QEBH@Z"(ptr %m0)
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v317, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v318, i8 0, i64 8, i1 false)
  store ptr %v312, ptr %v318, align 8
  %t10 = load ptr, ptr %v318, align 8
  store i32 9, ptr %t10, align 4
  %t11 = load i32, ptr %v317, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v312, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"?g@n12@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$lb@H$$V@n20@@YAHXZ"() comdat {
L0:
  %v520 = alloca i32, align 4
  store i32 0, ptr %v520, align 4
  %t0 = load i32, ptr %v520, align 4
  ret i32 %t0
}

$"??$lb@H$$V@n20@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@n1@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEAH@n1@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n1@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@H@n1@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n1@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n1@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?c@S@n1@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?c@S@n1@@QEAAAEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEBH@n1@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEBH@n1@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?v@S@n1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?v@S@n1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEAUA@n2@@@n2@@YAHAEAUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n2@@@n2@@YAH$$QEAUA@0@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@UA@n2@@@n2@@YAH$$QEAUA@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n2@@QEAAAEAUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n2@@QEAAAEAUA@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?c@S@n2@@QEBAAEBUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?c@S@n2@@QEBAAEBUA@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEBUA@n2@@@n2@@YAHAEBUA@0@@Z"(ptr %a0) comdat {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEBUA@n2@@@n2@@YAHAEBUA@0@@Z" = comdat any

define linkonce_odr dso_local void @"?v@S@n2@@QEAA?AUA@2@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?v@S@n2@@QEAA?AUA@2@XZ" = comdat any

define linkonce_odr dso_local void @"??$add@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr @"?told@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v17, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?told@@3IA", align 4
  ret void
}

$"??$add@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n3@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n3@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n3@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 1
}

$"??$f@H@n3@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?s@S@n3@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?s@S@n3@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@n3@@@n3@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 1
}

$"??$f@US@n3@@@n3@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local void @"?t@S@n3@@QEAA?AU12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?t@S@n3@@QEAA?AU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@n3@@@n3@@YAH$$QEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  ret i32 2
}

$"??$f@US@n3@@@n3@@YAH$$QEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n3@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  ret i32 2
}

$"??$f@H@n3@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n4@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n4@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n4@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 1
}

$"??$f@H@n4@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?l@S@n4@@QEAAAEA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?l@S@n4@@QEAAAEA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J@n4@@YAHAEA_J@Z"(ptr %a0) comdat {
L0:
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %t0, align 8
  ret i32 1
}

$"??$f@_J@n4@@YAHAEA_J@Z" = comdat any

define linkonce_odr dso_local ptr @"?s@S@n4@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?s@S@n4@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@US@n4@@@n4@@YAHAEAUS@0@AEA_J@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  store ptr %a1, ptr %v99, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v99, align 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = sext i32 2 to i64
  %t6 = add nsw i64 %t4, %t5
  store i64 %t6, ptr %t3, align 8
  ret i32 1
}

$"??$h@US@n4@@@n4@@YAHAEAUS@0@AEA_J@Z" = comdat any

define linkonce_odr dso_local void @"??$add@_J@@YAX_J@Z"(i64 %a0) comdat {
L0:
  %v17 = alloca i64, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load i32, ptr @"?told@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i64, ptr %v17, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?told@@3IA", align 4
  ret void
}

$"??$add@_J@@YAX_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v201 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v201, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n9@@QEAAAEAUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n9@@QEAAAEAUA@2@XZ" = comdat any

define linkonce_odr dso_local void @"?v@S@n9@@QEAA?AUA@2@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?v@S@n9@@QEAA?AUA@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$?HUA@n9@@@W@n9@@QEBAH$$QEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v201 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v201, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HUA@n9@@@W@n9@@QEBAH$$QEAUA@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HAEAH@W@n9@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v201 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v201, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HAEAH@W@n9@@QEBAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@W@n9@@QEBAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v201 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v201, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HH@W@n9@@QEBAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?AAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v205 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v205, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"?i@S@n9@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?i@S@n9@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?AAEAH@W@n9@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v205 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v205, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AAEAH@W@n9@@QEBAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?AH@W@n9@@QEBAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v205 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v205, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AH@W@n9@@QEBAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v209 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v209, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?RAEAUA@n9@@@W@n9@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@n12@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v295 = alloca ptr, align 8
  store ptr %a0, ptr %v295, align 8
  ret i32 1
}

$"??$k@H@n12@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$CBH@n12@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v295 = alloca ptr, align 8
  store ptr %a0, ptr %v295, align 8
  ret i32 1
}

$"??$k@$$CBH@n12@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@n12@@YAH$$QEBH@Z"(ptr %a0) comdat {
L0:
  %v299 = alloca ptr, align 8
  store ptr %a0, ptr %v299, align 8
  ret i32 2
}

$"??$k@H@n12@@YAH$$QEBH@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"%d %d\00", align 1

@.const.0 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\01\00\00\00", align 4

@.const.1 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\02\00\00\00", align 4

@.const.2 = private unnamed_addr constant [16 x i8] c"\00\00\00\00\00\00\04@\03\00\00\00\00\00\00\00", align 8

@"?x@n18@@3HB" = internal constant [4 x i8] c"\07\00\00\00", align 4

@.const.4 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @"?x@n18@@3HB", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @"?f@n18@@YAHH@Z", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@.const.6 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\01\00\00\00", align 4

@.const.7 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\02\00\00\00", align 4

@.const.8 = private unnamed_addr constant [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@.const.9 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\03\00\00\00", align 4

@.const.10 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.const.11 = private unnamed_addr constant [8 x i8] c"\04\00\00\00\02\00\00\00", align 4

@.const.12 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

@.const.13 = private unnamed_addr constant [8 x i8] c"\07\00\00\00\02\00\00\00", align 4

@.const.14 = private unnamed_addr constant [8 x i8] c"\08\00\00\00\09\00\00\00", align 4

@.const.15 = private unnamed_addr constant [8 x i8] c"\0C\00\00\00\02\00\00\00", align 4

@.const.16 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\00\00\00\00", align 4

@.const.17 = private unnamed_addr constant [12 x i8] c"\04\00\00\00\05\00\00\00\01\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

