target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v66 = alloca ptr, align 8
  store ptr null, ptr %v66, align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = load ptr, ptr %v66, align 8
  store ptr %t1, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = call i32 @"??$il@PEAH@@YAHV?$initializer_list@PEAH@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t2, align 8
  %t3 = call i32 @"??$il@UP@@@@YAHV?$initializer_list@UP@@@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0UP@@@L@@QEAA@V?$initializer_list@UP@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca [4 x i8], align 4
  store ptr null, ptr %v83, align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  %t1 = load ptr, ptr %v83, align 8
  store ptr %t1, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??$?0PEAH@L@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %v84, ptr %m2)
  %t4 = load i32, ptr %v84, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca [4 x i8], align 4
  store ptr null, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  store ptr %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t1, align 8
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??$?0PEAH@L@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %v87, ptr %m2)
  %t4 = load i32, ptr %v87, align 4
  ret i32 %t4
}

define dso_local i32 @"?tk@@YAHUL@@@Z"(i32 %a0) {
L0:
  %v88 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v91 = alloca ptr, align 8
  store ptr null, ptr %v91, align 8
  store ptr null, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  %t1 = load ptr, ptr %v91, align 8
  store ptr %t1, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0PEAH@L@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 @"?tk@@YAHUL@@@Z"(i32 %t4)
  ret i32 %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0UP@@@L@@QEAA@V?$initializer_list@UP@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 @"?tk@@YAHUL@@@Z"(i32 %t4)
  ret i32 %t5
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@HPEAH@Z"(ptr %m0, i32 0, ptr null)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?tk@@YAHUL@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr @"??0L@@QEAA@HUP@@@Z"(ptr %m0, i32 0, i64 %t1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m2, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 4, ptr %t3, align 4
  store ptr %m2, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??$?0UP@@@L@@QEAA@V?$initializer_list@UP@@@std@@@Z"(ptr %m0, ptr %m3)
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr @"??0M@@QEAA@UP@@H@Z"(ptr %m0, i64 %t1, i32 3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr @"??0M@@QEAA@UP@@H@Z"(ptr %m0, i64 %t1, i32 3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 0, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 3, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@M@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v116 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  %t2 = call ptr @"??0M@@QEAA@UP@@H@Z"(ptr %v116, i64 %t1, i32 3)
  %t3 = load i32, ptr %v116, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = sitofp i32 1 to double
  store double %t1, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store double 0x400C000000000000, ptr %t2, align 8
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??$?0N@M@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t0, ptr %m2)
  %t5 = load i32, ptr %t0, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_19@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v123 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 8, i1 false)
  store i32 0, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@M@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v123, ptr %m2)
  %t3 = getelementptr inbounds i8, ptr %v123, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = load i32, ptr %v123, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v125 = alloca i32, align 4
  store i32 0, ptr %v125, align 4
  %t0 = load i32, ptr %v125, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v125, align 4
  %t4 = load i32, ptr %v125, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v125, align 4
  %t8 = load i32, ptr %v125, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v125, align 4
  %t12 = load i32, ptr %v125, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v125, align 4
  %t16 = load i32, ptr %v125, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v125, align 4
  %t20 = load i32, ptr %v125, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v125, align 4
  %t24 = load i32, ptr %v125, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v125, align 4
  %t28 = load i32, ptr %v125, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v125, align 4
  %t32 = load i32, ptr %v125, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v125, align 4
  %t36 = load i32, ptr %v125, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v125, align 4
  %t40 = load i32, ptr %v125, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v125, align 4
  %t44 = load i32, ptr %v125, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v125, align 4
  %t48 = load i32, ptr %v125, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v125, align 4
  %t52 = load i32, ptr %v125, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v125, align 4
  %t56 = load i32, ptr %v125, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_15@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v125, align 4
  %t60 = load i32, ptr %v125, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_16@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v125, align 4
  %t64 = load i32, ptr %v125, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_17@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v125, align 4
  %t68 = load i32, ptr %v125, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_18@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v125, align 4
  %t72 = load i32, ptr %v125, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_19@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v125, align 4
  %t76 = load i32, ptr %v125, align 4
  %t77 = and i32 %t76, 2147483647
  ret i32 %t77
}

define linkonce_odr dso_local i32 @"??$il@PEAH@@YAHV?$initializer_list@PEAH@std@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$il@PEAH@@YAHV?$initializer_list@PEAH@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$il@UP@@@@YAHV?$initializer_list@UP@@@std@@@Z"(ptr %a0) comdat {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$il@UP@@@@YAHV?$initializer_list@UP@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UP@@@L@@QEAA@V?$initializer_list@UP@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UP@@@L@@QEAA@V?$initializer_list@UP@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAH@L@@QEAA@V?$initializer_list@PEAH@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0PEAH@L@@QEAA@V?$initializer_list@PEAH@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca i32, align 4
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  store ptr %a1, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 60, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@HUP@@@Z"(ptr %this, i32 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %v76 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  store i64 %a1, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@HUP@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@UP@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v104, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@UP@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@M@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0H@M@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@M@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0N@M@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

