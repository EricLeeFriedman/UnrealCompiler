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
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca [16 x i64], align 8
  %v46 = alloca i64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 @.const.0, i64 128, i1 false)
  store ptr %v45, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %v45, i64 128
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i64, ptr %t4, align 8
  store i64 %t5, ptr %v46, align 8
  %t6 = load i64, ptr %v46, align 8
  call void @"??$tell@_J@@YAXPEBD_J@Z"(ptr @.str.0, i64 %t6)
  br label %L3
L3:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr %t8, ptr %m0, align 8
  br label %L1
L4:
  call void @"??$go@HHH@n1@@YAXHH@Z"(i32 5, i32 7)
  call void @"??$go@HHH@n1@@YAXHH@Z"(i32 2147483647, i32 2147483647)
  call void @"??$go@EHH@n1@@YAXHH@Z"(i32 200, i32 100)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?u@n2@@YAHXZ"()
  %t1 = icmp eq i32 1410069406, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 42, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v82 = alloca i32, align 4
  store i32 24241211, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = call i32 @"?g@n4@@YAHXZ"()
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v104 = alloca i32, align 4
  store i32 124241211, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = call i32 @"?g@n5@@YAHXZ"()
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v124 = alloca i32, align 4
  store i32 2121211, ptr %v124, align 4
  %t0 = load i32, ptr %v124, align 4
  call void @"??$tell@H@@YAXPEBDH@Z"(ptr @.str.1, i32 %t0)
  %t1 = load i32, ptr %v124, align 4
  %t2 = call i32 @"?g@n6@@YAHXZ"()
  %t3 = icmp eq i32 %t1, %t2
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v145 = alloca i32, align 4
  %t0 = call i32 @"?g@n7@@YAHXZ"()
  store i32 %t0, ptr %v145, align 4
  %t1 = load i32, ptr %v145, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %v159 = alloca i32, align 4
  store i32 11211111, ptr %v159, align 4
  %t0 = load i32, ptr %v159, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v180 = alloca i32, align 4
  store i32 232321311, ptr %v180, align 4
  %t0 = load i32, ptr %v180, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %v206 = alloca i32, align 4
  store i32 232321332, ptr %v206, align 4
  %t0 = load i32, ptr %v206, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v233 = alloca i64, align 8
  store i64 5655142411, ptr %v233, align 8
  %t0 = load i64, ptr %v233, align 8
  call void @"??$tell@_J@@YAXPEBD_J@Z"(ptr @.str.2, i64 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v276 = alloca i32, align 4
  %v277 = alloca i32, align 4
  %t0 = call i32 @"?g@n12@@YAHXZ"()
  store i32 %t0, ptr %v276, align 4
  store i32 1121211, ptr %v277, align 4
  %t1 = load i32, ptr %v277, align 4
  %t2 = load i32, ptr %v276, align 4
  call void @"??$tell@HH@@YAXPEBDHH@Z"(ptr @.str.3, i32 %t2, i32 %t1)
  ret i32 0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v298 = alloca i32, align 4
  store i32 112112112, ptr %v298, align 4
  %t0 = load i32, ptr %v298, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v322 = alloca i32, align 4
  %v323 = alloca i32, align 4
  store i32 123121233, ptr %v322, align 4
  store i32 31214, ptr %v323, align 4
  %t0 = load i32, ptr %v323, align 4
  %t1 = load i32, ptr %v322, align 4
  call void @"??$tell@HH@@YAXPEBDHH@Z"(ptr @.str.3, i32 %t1, i32 %t0)
  ret i32 0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %v360 = alloca i32, align 4
  %t0 = call i32 @"?g@n15@@YAHXZ"()
  store i32 %t0, ptr %v360, align 4
  %t1 = load i32, ptr %v360, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %v403 = alloca i32, align 4
  store i32 131121311, ptr %v403, align 4
  %t0 = load i32, ptr %v403, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %v432 = alloca i32, align 4
  store i32 113321, ptr %v432, align 4
  %t0 = load i32, ptr %v432, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %v454 = alloca i32, align 4
  store i32 131132, ptr %v454, align 4
  %t0 = load i32, ptr %v454, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %v470 = alloca i32, align 4
  store i32 132, ptr %v470, align 4
  %t0 = load i32, ptr %v470, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %v493 = alloca i32, align 4
  store i32 132131, ptr %v493, align 4
  %t0 = load i32, ptr %v493, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v495 = alloca i32, align 4
  %v496 = alloca [20 x i32], align 4
  %v497 = alloca i32, align 4
  store i32 0, ptr %v495, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v496, i8 0, i64 80, i1 false)
  %t0 = call i32 @"?run@n1@@YAHXZ"()
  store i32 %t0, ptr %v496, align 4
  %t1 = getelementptr inbounds i8, ptr %v496, i64 4
  %t2 = call i32 @"?run@n2@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v496, i64 8
  %t4 = call i32 @"?run@n3@@YAHXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v496, i64 12
  %t6 = call i32 @"?run@n4@@YAHXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v496, i64 16
  %t8 = call i32 @"?run@n5@@YAHXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v496, i64 20
  %t10 = call i32 @"?run@n6@@YAHXZ"()
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v496, i64 24
  %t12 = call i32 @"?run@n7@@YAHXZ"()
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v496, i64 28
  %t14 = call i32 @"?run@n8@@YAHXZ"()
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v496, i64 32
  %t16 = call i32 @"?run@n9@@YAHXZ"()
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v496, i64 36
  %t18 = call i32 @"?run@n10@@YAHXZ"()
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v496, i64 40
  %t20 = call i32 @"?run@n11@@YAHXZ"()
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v496, i64 44
  %t22 = call i32 @"?run@n12@@YAHXZ"()
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v496, i64 48
  %t24 = call i32 @"?run@n13@@YAHXZ"()
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v496, i64 52
  %t26 = call i32 @"?run@n14@@YAHXZ"()
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v496, i64 56
  %t28 = call i32 @"?run@n15@@YAHXZ"()
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v496, i64 60
  %t30 = call i32 @"?run@n16@@YAHXZ"()
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v496, i64 64
  %t32 = call i32 @"?run@n17@@YAHXZ"()
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v496, i64 68
  %t34 = call i32 @"?run@n18@@YAHXZ"()
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v496, i64 72
  %t36 = call i32 @"?run@n19@@YAHXZ"()
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v496, i64 76
  %t38 = call i32 @"?run@n20@@YAHXZ"()
  store i32 %t38, ptr %t37, align 4
  store ptr %v496, ptr %m0, align 8
  %t39 = getelementptr inbounds i8, ptr %v496, i64 80
  store ptr %t39, ptr %m1, align 8
  br label %L1
L1:
  %t40 = load ptr, ptr %m0, align 8
  %t41 = load ptr, ptr %m1, align 8
  %t42 = icmp ne ptr %t40, %t41
  br i1 %t42, label %L2, label %L4
L2:
  %t43 = load ptr, ptr %m0, align 8
  %t44 = load i32, ptr %t43, align 4
  store i32 %t44, ptr %v497, align 4
  %t45 = load i32, ptr %v495, align 4
  %t46 = mul i32 %t45, 31
  %t47 = load i32, ptr %v497, align 4
  %t48 = add i32 %t46, %t47
  store i32 %t48, ptr %v495, align 4
  br label %L3
L3:
  %t49 = load ptr, ptr %m0, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 4
  store ptr %t50, ptr %m0, align 8
  br label %L1
L4:
  %t51 = load i32, ptr %v495, align 4
  %t52 = mul i32 %t51, 31
  %t53 = load i32, ptr @"?told@@3IA", align 4
  %t54 = add i32 %t52, %t53
  ret i32 %t54
}

define linkonce_odr dso_local void @"??$tell@_J@@YAXPEBD_J@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v499 = alloca i64, align 8
  store ptr %a0, ptr %v21, align 8
  store i64 %a1, ptr %v499, align 8
  %t0 = load i64, ptr %v499, align 8
  call void @"??$add@_J@@YAX_J@Z"(i64 %t0)
  ret void
}

$"??$tell@_J@@YAXPEBD_J@Z" = comdat any

define linkonce_odr dso_local void @"??$go@HHH@n1@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v43, align 4
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = call i64 @"??$t@HHH@n1@@YA_JHHH@Z"(i32 %t4, i32 %t3, i32 %t2)
  call void @"??$tell@_J@@YAXPEBD_J@Z"(ptr @.str.0, i64 %t5)
  br label %L3
L3:
  %t6 = load i32, ptr %v43, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v43, align 4
  br label %L1
L4:
  ret void
}

$"??$go@HHH@n1@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??$go@EHH@n1@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v43, align 4
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v39, align 4
  %t5 = call i64 @"??$t@EHH@n1@@YA_JHHH@Z"(i32 %t4, i32 %t3, i32 %t2)
  call void @"??$tell@_J@@YAXPEBD_J@Z"(ptr @.str.0, i64 %t5)
  br label %L3
L3:
  %t6 = load i32, ptr %v43, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v43, align 4
  br label %L1
L4:
  ret void
}

$"??$go@EHH@n1@@YAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?u@n2@@YAHXZ"() comdat {
L0:
  %v49 = alloca [3 x i32], align 4
  %v50 = alloca i8, align 1
  %v51 = alloca i64, align 8
  %v52 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 %t1
  %t3 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 100000, i32 100000)
  %t4 = extractvalue { i32, i1 } %t3, 0
  store i32 %t4, ptr %t2, align 4
  %t5 = extractvalue { i32, i1 } %t3, 1
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v50, align 1
  %t7 = sext i32 0 to i64
  store i64 %t7, ptr %v51, align 8
  %t8 = xor i64 0, -1
  %t9 = sext i32 5 to i64
  %t10 = call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %t8, i64 %t9)
  %t11 = extractvalue { i64, i1 } %t10, 0
  store i64 %t11, ptr %v51, align 8
  %t12 = extractvalue { i64, i1 } %t10, 1
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load i8, ptr %v50, align 1
  %t14 = trunc i8 %t13 to i1
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  %t16 = zext i1 %t15 to i8
  store i8 %t16, ptr %v50, align 1
  store i32 0, ptr %v52, align 4
  %t17 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 3, i32 5)
  %t18 = extractvalue { i32, i1 } %t17, 0
  store i32 %t18, ptr %v52, align 4
  %t19 = extractvalue { i32, i1 } %t17, 1
  %t20 = xor i1 %t19, true
  br i1 %t20, label %L3, label %L4
L3:
  %t21 = load i8, ptr %v50, align 1
  %t22 = trunc i8 %t21 to i1
  br label %L4
L4:
  %t23 = phi i1 [ false, %L2 ], [ %t22, %L3 ]
  %t24 = zext i1 %t23 to i8
  store i8 %t24, ptr %v50, align 1
  %t25 = load i8, ptr %v50, align 1
  %t26 = trunc i8 %t25 to i1
  br i1 %t26, label %L5, label %L6
L5:
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %v49, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = load i64, ptr %v51, align 8
  %t32 = trunc i64 %t31 to i32
  %t33 = mul nsw i32 %t32, 1000
  %t34 = add nsw i32 %t30, %t33
  %t35 = load i32, ptr %v52, align 4
  %t36 = add nsw i32 %t34, %t35
  br label %L7
L6:
  %t37 = sub nsw i32 0, 1
  br label %L7
L7:
  %t38 = phi i32 [ %t36, %L5 ], [ %t37, %L6 ]
  ret i32 %t38
}

$"?u@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n4@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca ptr, align 8
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca i32, align 4
  store i32 3, ptr %v77, align 4
  store ptr %v77, ptr %v78, align 8
  store i32 1, ptr %v79, align 4
  store i32 2, ptr %v80, align 4
  %t0 = call i32 @"??$f@AEAH@n4@@YAHAEAH@Z"(ptr %v77)
  %t1 = load ptr, ptr %v78, align 8
  %t2 = call i32 @"??$f@AEAH@n4@@YAHAEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  store i32 3, ptr %m0, align 4
  %t5 = call i32 @"??$f@H@n4@@YAH$$QEAH@Z"(ptr %m0)
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"?r@S@n4@@QEAAAEAHXZ"(ptr %v79)
  %t9 = call i32 @"??$f@AEAH@n4@@YAHAEAH@Z"(ptr %t8)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?c@S@n4@@QEAAAEBHXZ"(ptr %v79)
  %t13 = call i32 @"??$f@AEBH@n4@@YAHAEBH@Z"(ptr %t12)
  %t14 = mul nsw i32 10000, %t13
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"?v@S@n4@@QEAAHXZ"(ptr %v79)
  store i32 %t16, ptr %m1, align 4
  %t17 = call i32 @"??$f@H@n4@@YAH$$QEAH@Z"(ptr %m1)
  %t18 = mul nsw i32 100000, %t17
  %t19 = add nsw i32 %t15, %t18
  %t20 = call i32 @"??$f@AEBH@n4@@YAHAEBH@Z"(ptr %v80)
  %t21 = mul nsw i32 1000000, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$f@H@n4@@YAH$$QEAH@Z"(ptr %v77)
  %t24 = mul nsw i32 10000000, %t23
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

$"?g@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n5@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca ptr, align 8
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca [4 x i8], align 4
  %v102 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 3, ptr %v98, align 4
  store ptr %v98, ptr %v99, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  store i32 1, ptr %v100, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 4, i1 false)
  store i32 2, ptr %v101, align 4
  store ptr %v98, ptr %v102, align 8
  %t0 = call i32 @"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z"(ptr %v98)
  %t1 = load ptr, ptr %v99, align 8
  %t2 = call i32 @"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z"(ptr %t1)
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t5 = call i32 @"??$f@UA@n5@@@n5@@YAH$$QEAUA@0@@Z"(ptr %m0)
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"?r@S@n5@@QEAAAEAUA@2@XZ"(ptr %v100)
  %t9 = call i32 @"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z"(ptr %t8)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?c@S@n5@@QEBAAEBUA@2@XZ"(ptr %v100)
  %t13 = call i32 @"??$f@AEBUA@n5@@@n5@@YAHAEBUA@0@@Z"(ptr %t12)
  %t14 = mul nsw i32 10000, %t13
  %t15 = add nsw i32 %t11, %t14
  call void @"?v@S@n5@@QEAA?AUA@2@XZ"(ptr %v100, ptr sret([4 x i8]) align 4 %m1)
  %t16 = call i32 @"??$f@UA@n5@@@n5@@YAH$$QEAUA@0@@Z"(ptr %m1)
  %t17 = mul nsw i32 100000, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$f@AEBUA@n5@@@n5@@YAHAEBUA@0@@Z"(ptr %v101)
  %t20 = mul nsw i32 1000000, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??$f@UA@n5@@@n5@@YAH$$QEAUA@0@@Z"(ptr %v98)
  %t23 = mul nsw i32 10000000, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr %v102, align 8
  %t26 = call i32 @"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z"(ptr %t25)
  %t27 = mul nsw i32 100000000, %t26
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

$"?g@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$tell@H@@YAXPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v499 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v499, align 4
  %t0 = load i32, ptr %v499, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t0)
  ret void
}

$"??$tell@H@@YAXPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n6@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v121 = alloca [4 x i8], align 4
  %v122 = alloca i32, align 4
  store i32 1, ptr %v121, align 4
  store i32 0, ptr %v122, align 4
  %t0 = call ptr @"?r@S@n6@@QEAAAEAHXZ"(ptr %v121)
  %t1 = call i32 @"??$f@H@n6@@YAHAEAH@Z"(ptr %t0)
  %t2 = call ptr @"?s@S@n6@@QEAAAEAU12@XZ"(ptr %v121)
  %t3 = call i32 @"??$f@US@n6@@@n6@@YAHAEAUS@0@@Z"(ptr %t2)
  %t4 = mul nsw i32 10, %t3
  %t5 = add nsw i32 %t1, %t4
  call void @"?t@S@n6@@QEAA?AU12@XZ"(ptr %v121, ptr sret([4 x i8]) align 4 %m0)
  %t6 = call i32 @"??$f@US@n6@@@n6@@YAH$$QEAUS@0@@Z"(ptr %m0)
  %t7 = mul nsw i32 100, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$f@H@n6@@YAHAEAH@Z"(ptr %v122)
  %t10 = mul nsw i32 1000, %t9
  %t11 = add nsw i32 %t8, %t10
  store i32 1, ptr %m1, align 4
  %t12 = call i32 @"??$f@H@n6@@YAH$$QEAH@Z"(ptr %m1)
  %t13 = mul nsw i32 10000, %t12
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v122, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v122, align 4
  %t17 = call i32 @"??$f@H@n6@@YAHAEAH@Z"(ptr %v122)
  %t18 = mul nsw i32 100000, %t17
  %t19 = add nsw i32 %t14, %t18
  %t20 = load i32, ptr %v122, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v122, align 4
  store i32 %t20, ptr %m2, align 4
  %t22 = call i32 @"??$f@H@n6@@YAH$$QEAH@Z"(ptr %m2)
  %t23 = mul nsw i32 1000000, %t22
  %t24 = add nsw i32 %t19, %t23
  ret i32 %t24
}

$"?g@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n7@@YAHXZ"() comdat {
L0:
  %v143 = alloca [16 x i8], align 8
  store i32 1, ptr %v143, align 4
  %t0 = getelementptr inbounds i8, ptr %v143, i64 8
  %t1 = sext i32 5 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = call ptr @"?r@S@n7@@QEAAAEAHXZ"(ptr %v143)
  %t3 = call i32 @"??$f@H@n7@@YAHAEAH@Z"(ptr %t2)
  %t4 = call ptr @"?l@S@n7@@QEAAAEA_JXZ"(ptr %v143)
  %t5 = call i32 @"??$f@_J@n7@@YAHAEA_J@Z"(ptr %t4)
  %t6 = call ptr @"?l@S@n7@@QEAAAEA_JXZ"(ptr %v143)
  %t7 = call ptr @"?s@S@n7@@QEAAAEAU12@XZ"(ptr %v143)
  %t8 = call i32 @"??$h@US@n7@@@n7@@YAHAEAUS@0@AEA_J@Z"(ptr %t7, ptr %t6)
  %t9 = call ptr @"?s@S@n7@@QEAAAEAU12@XZ"(ptr %v143)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = call ptr @"?s@S@n7@@QEAAAEAU12@XZ"(ptr %v143)
  %t12 = call i32 @"??$h@US@n7@@@n7@@YAHAEAUS@0@AEA_J@Z"(ptr %t11, ptr %t10)
  %t13 = load i32, ptr %v143, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = getelementptr inbounds i8, ptr %v143, i64 8
  %t16 = load i64, ptr %t15, align 8
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

$"?g@n7@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@n12@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v264 = alloca [1 x i8], align 1
  %v265 = alloca [8 x i8], align 4
  %v266 = alloca [4 x i8], align 4
  %v267 = alloca i32, align 4
  %v268 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v265, i8 0, i64 4, i1 false)
  store i32 1, ptr %v265, align 4
  %t0 = getelementptr inbounds i8, ptr %v265, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v266, i8 0, i64 4, i1 false)
  store i32 1, ptr %v266, align 4
  store i32 1, ptr %v267, align 4
  store i32 0, ptr %v268, align 4
  %t1 = load i32, ptr %v268, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??$?HAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %v264, ptr %v266)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v268, align 4
  %t5 = load i32, ptr %v268, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"?r@S@n12@@QEAAAEAUA@2@XZ"(ptr %v265)
  %t8 = call i32 @"??$?HAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %v264, ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v268, align 4
  %t10 = load i32, ptr %v268, align 4
  %t11 = mul nsw i32 %t10, 10
  call void @"?v@S@n12@@QEAA?AUA@2@XZ"(ptr %v265, ptr sret([4 x i8]) align 4 %m0)
  %t12 = call i32 @"??$?HUA@n12@@@W@n12@@QEBAH$$QEAUA@1@@Z"(ptr %v264, ptr %m0)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v268, align 4
  %t14 = load i32, ptr %v268, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = call i32 @"??$?HAEAH@W@n12@@QEBAHAEAH@Z"(ptr %v264, ptr %v267)
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v268, align 4
  %t18 = load i32, ptr %v268, align 4
  %t19 = mul nsw i32 %t18, 10
  store i32 3, ptr %m1, align 4
  %t20 = call i32 @"??$?HH@W@n12@@QEBAH$$QEAH@Z"(ptr %v264, ptr %m1)
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v268, align 4
  %t22 = load i32, ptr %v268, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = call i32 @"??$?AAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %v264, ptr %v266)
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v268, align 4
  %t26 = load i32, ptr %v268, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = call ptr @"?i@S@n12@@QEAAAEAHXZ"(ptr %v265)
  %t29 = call i32 @"??$?AAEAH@W@n12@@QEBAHAEAH@Z"(ptr %v264, ptr %t28)
  %t30 = add nsw i32 %t27, %t29
  store i32 %t30, ptr %v268, align 4
  %t31 = load i32, ptr %v268, align 4
  %t32 = mul nsw i32 %t31, 10
  store i32 4, ptr %m2, align 4
  %t33 = call i32 @"??$?AH@W@n12@@QEBAH$$QEAH@Z"(ptr %v264, ptr %m2)
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v268, align 4
  %t35 = load i32, ptr %v268, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = call ptr @"?r@S@n12@@QEAAAEAUA@2@XZ"(ptr %v265)
  %t38 = call i32 @"??$?RAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %v264, ptr %t37)
  %t39 = add nsw i32 %t36, %t38
  store i32 %t39, ptr %v268, align 4
  %t40 = load i32, ptr %v268, align 4
  ret i32 %t40
}

$"?g@n12@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$tell@HH@@YAXPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v499 = alloca i32, align 4
  %v500 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v499, align 4
  store i32 %a2, ptr %v500, align 4
  %t0 = load i32, ptr %v499, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v500, align 4
  call void @"??$add@H@@YAXH@Z"(i32 %t1)
  ret void
}

$"??$tell@HH@@YAXPEBDHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n15@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v352 = alloca i32, align 4
  %v353 = alloca i32, align 4
  %v354 = alloca [3 x i32], align 4
  %v355 = alloca ptr, align 8
  %v356 = alloca ptr, align 8
  %v357 = alloca i32, align 4
  %v358 = alloca [8 x i8], align 8
  store i32 1, ptr %v352, align 4
  store i32 2, ptr %v353, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v354, i8 0, i64 12, i1 false)
  store ptr %v354, ptr %v355, align 8
  %t0 = load ptr, ptr %v355, align 8
  store ptr %t0, ptr %v356, align 8
  %t1 = call i32 @"??$k@H@n15@@YAHAEAH@Z"(ptr %v352)
  store i32 %t1, ptr %v357, align 4
  %t2 = load i32, ptr %v357, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"??$k@$$CBH@n15@@YAHAEBH@Z"(ptr %v353)
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v357, align 4
  %t6 = load i32, ptr %v357, align 4
  %t7 = mul nsw i32 %t6, 10
  store i32 5, ptr %m0, align 4
  %t8 = call i32 @"??$k@H@n15@@YAH$$QEBH@Z"(ptr %m0)
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v357, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v358, i8 0, i64 8, i1 false)
  store ptr %v352, ptr %v358, align 8
  %t10 = load ptr, ptr %v358, align 8
  store i32 9, ptr %t10, align 4
  %t11 = load i32, ptr %v357, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v352, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

$"?g@n15@@YAHXZ" = comdat any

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

define linkonce_odr dso_local i64 @"??$t@HHH@n1@@YA_JHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i8, align 1
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  store i32 %a2, ptr %v31, align 4
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v29, align 4
  %t3 = load i32, ptr %v30, align 4
  %t4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %t2, i32 %t3)
  %t5 = extractvalue { i32, i1 } %t4, 0
  store i32 %t5, ptr %v34, align 4
  %t6 = extractvalue { i32, i1 } %t4, 1
  br label %L3
L2:
  %t7 = load i32, ptr %v31, align 4
  %t8 = icmp eq i32 %t7, 1
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = load i32, ptr %v29, align 4
  %t10 = load i32, ptr %v30, align 4
  %t11 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %t9, i32 %t10)
  %t12 = extractvalue { i32, i1 } %t11, 0
  store i32 %t12, ptr %v34, align 4
  %t13 = extractvalue { i32, i1 } %t11, 1
  br label %L6
L5:
  %t14 = load i32, ptr %v29, align 4
  %t15 = load i32, ptr %v30, align 4
  %t16 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %t14, i32 %t15)
  %t17 = extractvalue { i32, i1 } %t16, 0
  store i32 %t17, ptr %v34, align 4
  %t18 = extractvalue { i32, i1 } %t16, 1
  br label %L6
L6:
  %t19 = phi i1 [ %t13, %L4 ], [ %t18, %L5 ]
  br label %L3
L3:
  %t20 = phi i1 [ %t6, %L1 ], [ %t19, %L6 ]
  %t21 = zext i1 %t20 to i8
  store i8 %t21, ptr %v35, align 1
  %t22 = load i32, ptr %v34, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t23, %t24
  %t26 = load i8, ptr %v35, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i64
  %t29 = add i64 %t25, %t28
  ret i64 %t29
}

$"??$t@HHH@n1@@YA_JHHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$t@EHH@n1@@YA_JHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v34 = alloca i8, align 1
  %v35 = alloca i8, align 1
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  store i32 %a2, ptr %v31, align 4
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v34, align 1
  %t1 = load i32, ptr %v31, align 4
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v29, align 4
  %t4 = sext i32 %t3 to i128
  %t5 = load i32, ptr %v30, align 4
  %t6 = sext i32 %t5 to i128
  %t7 = add i128 %t4, %t6
  %t8 = trunc i128 %t7 to i8
  %t9 = zext i8 %t8 to i128
  store i8 %t8, ptr %v34, align 1
  %t10 = icmp ne i128 %t9, %t7
  br label %L3
L2:
  %t11 = load i32, ptr %v31, align 4
  %t12 = icmp eq i32 %t11, 1
  br i1 %t12, label %L4, label %L5
L4:
  %t13 = load i32, ptr %v29, align 4
  %t14 = sext i32 %t13 to i128
  %t15 = load i32, ptr %v30, align 4
  %t16 = sext i32 %t15 to i128
  %t17 = sub i128 %t14, %t16
  %t18 = trunc i128 %t17 to i8
  %t19 = zext i8 %t18 to i128
  store i8 %t18, ptr %v34, align 1
  %t20 = icmp ne i128 %t19, %t17
  br label %L6
L5:
  %t21 = load i32, ptr %v29, align 4
  %t22 = sext i32 %t21 to i128
  %t23 = load i32, ptr %v30, align 4
  %t24 = sext i32 %t23 to i128
  %t25 = mul i128 %t22, %t24
  %t26 = trunc i128 %t25 to i8
  %t27 = zext i8 %t26 to i128
  store i8 %t26, ptr %v34, align 1
  %t28 = icmp ne i128 %t27, %t25
  br label %L6
L6:
  %t29 = phi i1 [ %t20, %L4 ], [ %t28, %L5 ]
  br label %L3
L3:
  %t30 = phi i1 [ %t10, %L1 ], [ %t29, %L6 ]
  %t31 = zext i1 %t30 to i8
  store i8 %t31, ptr %v35, align 1
  %t32 = load i8, ptr %v34, align 1
  %t33 = zext i8 %t32 to i64
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t33, %t34
  %t36 = load i8, ptr %v35, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i64
  %t39 = add i64 %t35, %t38
  ret i64 %t39
}

$"??$t@EHH@n1@@YA_JHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@n4@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEAH@n4@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n4@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@H@n4@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n4@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n4@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?c@S@n4@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?c@S@n4@@QEAAAEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEBH@n4@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEBH@n4@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?v@S@n4@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?v@S@n4@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEAUA@n5@@@n5@@YAHAEAUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n5@@@n5@@YAH$$QEAUA@0@@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@UA@n5@@@n5@@YAH$$QEAUA@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n5@@QEAAAEAUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n5@@QEAAAEAUA@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?c@S@n5@@QEBAAEBUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?c@S@n5@@QEBAAEBUA@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEBUA@n5@@@n5@@YAHAEBUA@0@@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$f@AEBUA@n5@@@n5@@YAHAEBUA@0@@Z" = comdat any

define linkonce_odr dso_local void @"?v@S@n5@@QEAA?AUA@2@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?v@S@n5@@QEAA?AUA@2@XZ" = comdat any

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

define linkonce_odr dso_local ptr @"?r@S@n6@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n6@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n6@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v107, align 8
  ret i32 1
}

$"??$f@H@n6@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?s@S@n6@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?s@S@n6@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@n6@@@n6@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v107, align 8
  ret i32 1
}

$"??$f@US@n6@@@n6@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local void @"?t@S@n6@@QEAA?AU12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?t@S@n6@@QEAA?AU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@US@n6@@@n6@@YAH$$QEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  ret i32 2
}

$"??$f@US@n6@@@n6@@YAH$$QEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n6@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  ret i32 2
}

$"??$f@H@n6@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n7@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n7@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n7@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 1
}

$"??$f@H@n7@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?l@S@n7@@QEAAAEA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"?l@S@n7@@QEAAAEA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J@n7@@YAHAEA_J@Z"(ptr %a0) comdat {
L0:
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %t0, align 8
  ret i32 1
}

$"??$f@_J@n7@@YAHAEA_J@Z" = comdat any

define linkonce_odr dso_local ptr @"?s@S@n7@@QEAAAEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?s@S@n7@@QEAAAEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@US@n7@@@n7@@YAHAEAUS@0@AEA_J@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v138 = alloca ptr, align 8
  %v139 = alloca ptr, align 8
  store ptr %a0, ptr %v138, align 8
  store ptr %a1, ptr %v139, align 8
  %t0 = load ptr, ptr %v138, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v139, align 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = sext i32 2 to i64
  %t6 = add nsw i64 %t4, %t5
  store i64 %t6, ptr %t3, align 8
  ret i32 1
}

$"??$h@US@n7@@@n7@@YAHAEAUS@0@AEA_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v241, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"?r@S@n12@@QEAAAEAUA@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?r@S@n12@@QEAAAEAUA@2@XZ" = comdat any

define linkonce_odr dso_local void @"?v@S@n12@@QEAA?AUA@2@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?v@S@n12@@QEAA?AUA@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$?HUA@n12@@@W@n12@@QEBAH$$QEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v241, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HUA@n12@@@W@n12@@QEBAH$$QEAUA@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HAEAH@W@n12@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v241, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HAEAH@W@n12@@QEBAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@W@n12@@QEBAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v241, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?HH@W@n12@@QEBAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?AAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v245 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v245, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"?i@S@n12@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?i@S@n12@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?AAEAH@W@n12@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v245 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v245, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AAEAH@W@n12@@QEBAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?AH@W@n12@@QEBAH$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v245 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v245, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?AH@W@n12@@QEBAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v249 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v249, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"??$?RAEAUA@n12@@@W@n12@@QEBAHAEAUA@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@n15@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v335 = alloca ptr, align 8
  store ptr %a0, ptr %v335, align 8
  ret i32 1
}

$"??$k@H@n15@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$CBH@n15@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v335 = alloca ptr, align 8
  store ptr %a0, ptr %v335, align 8
  ret i32 1
}

$"??$k@$$CBH@n15@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@n15@@YAH$$QEBH@Z"(ptr %a0) comdat {
L0:
  %v339 = alloca ptr, align 8
  store ptr %a0, ptr %v339, align 8
  ret i32 2
}

$"??$k@H@n15@@YAH$$QEBH@Z" = comdat any

declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32)

declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64)

declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32)

declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32)

@.str.0 = private unnamed_addr constant [6 x i8] c"%lld \00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"%lld\00", align 1

@.str.3 = private unnamed_addr constant [6 x i8] c"%d %d\00", align 1

@.const.0 = private unnamed_addr constant [128 x i8] c"\01\00\00\00\FF\FF\FF\FF\FF\FF\FF\FF\00\00\00\00\01\00\00\00\00\00\00\00\818\FF\FF\FF\FF\FF\FF\01\00\00\00\00\00\00\00\FF\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FD\FF\FF\FF\FF\FF\FF\FF\FD\FF\FF\FF\FF\FF\FF\FF\01\00\00\00\00\00\00\00\FF\FF\FF\FF\FF\FF\FF\FF\FE\FF\FF\FF\FF\FF\FF\FF\01\00\00\00\00\00\00\00\00\FF\FF\FF\FF\FF\FF\FF\FF\00\00\00\00\00\00\00\FF\FF\FF\FF\01\00\00\00", align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

