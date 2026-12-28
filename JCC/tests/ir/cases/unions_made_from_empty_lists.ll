target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@n10@@3TU@1@A" = dso_local global [8 x i8] c"\05\00\00\00\00\00\00\00", align 8

@"?n@n13@@3HA" = dso_local global i32 1, align 4

@"?s@n20@@3US@1@B" = internal constant [8 x i8] c"\05\00\00\00\01\00\00\00", align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v24 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 16, i1 false)
  store i32 5, ptr %v24, align 4
  %t0 = getelementptr inbounds i8, ptr %v24, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v24, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v24, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v38 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  store i32 5, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v38, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v48 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  store i32 5, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v58 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 8, i1 false)
  store i32 5, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v68 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 5, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v78 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  store i32 5, ptr %t0, align 4
  store ptr %t0, ptr %v78, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  ret i32 %t3
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v88 = alloca [2 x [8 x i8]], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v88, i8 0, i64 16, i1 false)
  store i32 5, ptr %v88, align 4
  %t0 = getelementptr inbounds i8, ptr %v88, i64 8
  store i32 5, ptr %t0, align 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %v88, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  ret i32 %t5
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v100 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 16, i1 false)
  store i32 5, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %v112 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v112, i8 0, i64 16, i1 false)
  store i32 5, ptr %v112, align 4
  %t0 = getelementptr inbounds i8, ptr %v112, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = load i32, ptr %v112, align 4
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v124 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v124, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v124, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = load i32, ptr %v124, align 4
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g@n10@@3TU@1@A", align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"?f@n11@@YAHTU@1@@Z"(i64 %a0) {
L0:
  %v143 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v143, align 8
  %t0 = load i32, ptr %v143, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"?f@n11@@YAHTU@1@@Z"(i64 %t0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t2 = load i64, ptr %m1, align 8
  %t3 = call i32 @"?f@n11@@YAHTU@1@@Z"(i64 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v163 = alloca [8 x i8], align 8
  %v164 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0H@n12@@QEAA@XZ"(ptr %v163)
  %t1 = call ptr @"??0H2@n12@@QEAA@XZ"(ptr %v164)
  %t2 = load i32, ptr %v163, align 4
  %t3 = load i32, ptr %v164, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?nx@n13@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@n13@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@n13@@3HA", align 4
  %t2 = load i32, ptr @"?n@n13@@3HA", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v180 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v180, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?nx@n13@@YAHXZ"()
  store i32 %t0, ptr %v180, align 4
  %t1 = getelementptr inbounds i8, ptr %v180, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr %v180, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr %v180, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v194 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v194, i8 0, i64 16, i1 false)
  store i32 5, ptr %v194, align 4
  %t0 = getelementptr inbounds i8, ptr %v194, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v194, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v194, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v194, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %v208 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v208, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v208, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v208, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v208, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %v222 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v222, i8 0, i64 8, i1 false)
  store i32 3, ptr %v222, align 4
  %t0 = getelementptr inbounds i8, ptr %v222, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v222, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v222, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  %v235 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0S@n17@@QEAA@XZ"(ptr %v235)
  %t1 = load i32, ptr %v235, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v235, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n18@@YAHXZ"() {
L0:
  %v250 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v250, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0U@n18@@QEAA@XZ"(ptr %v250)
  %t1 = load i32, ptr %v250, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v250, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n19@@YAHXZ"() {
L0:
  %v264 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v264, ptr align 4 @.const.0, i64 8, i1 false)
  %t0 = load i32, ptr %v264, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v264, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n20@@YAHXZ"() {
L0:
  %v279 = alloca i32, align 4
  store i32 5, ptr %v279, align 4
  %t0 = load i32, ptr %v279, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"?s@n20@@3US@1@B", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n21@@YAHXZ"() {
L0:
  %v295 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v295, i8 0, i64 12, i1 false)
  store i32 5, ptr %v295, align 4
  %t0 = getelementptr inbounds i8, ptr %v295, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v295, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v295, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n22@@YAHXZ"() {
L0:
  %v313 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v313, i8 0, i64 8, i1 false)
  store i32 5, ptr %v313, align 4
  %t0 = getelementptr inbounds i8, ptr %v313, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v313, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v313, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n23@@YAHXZ"() {
L0:
  %v329 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v329, i8 0, i64 8, i1 false)
  store i32 5, ptr %v329, align 4
  %t0 = load i32, ptr %v329, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n24@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@TU@n24@@@n24@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v354 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v354, align 8
  %t0 = load ptr, ptr %v354, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n25@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v353 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v353, ptr align 4 %m0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v353)
  ret i32 %t0
}

define dso_local i32 @"?run@n26@@YAHXZ"() {
L0:
  %v368 = alloca [8 x i8], align 4
  %v369 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v368, i8 0, i64 4, i1 false)
  store i32 5, ptr %v368, align 4
  %t0 = getelementptr inbounds i8, ptr %v368, i64 4
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v369, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v369, i8 0, i64 4, i1 false)
  store i32 5, ptr %v369, align 4
  %t1 = load i32, ptr %v368, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v369, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v371 = alloca i32, align 4
  store i32 0, ptr %v371, align 4
  %t0 = load i32, ptr %v371, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v371, align 4
  %t4 = load i32, ptr %v371, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v371, align 4
  %t8 = load i32, ptr %v371, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v371, align 4
  %t12 = load i32, ptr %v371, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v371, align 4
  %t16 = load i32, ptr %v371, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v371, align 4
  %t20 = load i32, ptr %v371, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v371, align 4
  %t24 = load i32, ptr %v371, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v371, align 4
  %t28 = load i32, ptr %v371, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v371, align 4
  %t32 = load i32, ptr %v371, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v371, align 4
  %t36 = load i32, ptr %v371, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v371, align 4
  %t40 = load i32, ptr %v371, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v371, align 4
  %t44 = load i32, ptr %v371, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v371, align 4
  %t48 = load i32, ptr %v371, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v371, align 4
  %t52 = load i32, ptr %v371, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v371, align 4
  %t56 = load i32, ptr %v371, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v371, align 4
  %t60 = load i32, ptr %v371, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v371, align 4
  %t64 = load i32, ptr %v371, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v371, align 4
  %t68 = load i32, ptr %v371, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v371, align 4
  %t72 = load i32, ptr %v371, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v371, align 4
  %t76 = load i32, ptr %v371, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?run@n19@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v371, align 4
  %t80 = load i32, ptr %v371, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?run@n20@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v371, align 4
  %t84 = load i32, ptr %v371, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?run@n21@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v371, align 4
  %t88 = load i32, ptr %v371, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?run@n22@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v371, align 4
  %t92 = load i32, ptr %v371, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?run@n23@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v371, align 4
  %t96 = load i32, ptr %v371, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?run@n24@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v371, align 4
  %t100 = load i32, ptr %v371, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?run@n25@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v371, align 4
  %t104 = load i32, ptr %v371, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?run@n26@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v371, align 4
  %t108 = load i32, ptr %v371, align 4
  ret i32 %t108
}

define linkonce_odr dso_local ptr @"??0H@n12@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0H@n12@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0H2@n12@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0H2@n12@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@n17@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@n17@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0U@n18@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0U@n18@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@TU@n24@@@n24@@YAHXZ"() comdat {
L0:
  %v341 = alloca [4 x i8], align 4
  %v342 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v341, i8 0, i64 4, i1 false)
  store i32 5, ptr %v341, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v342, i8 0, i64 4, i1 false)
  store i32 5, ptr %v342, align 4
  %t0 = load i32, ptr %v341, align 4
  %t1 = load i32, ptr %v342, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$f@TU@n24@@@n24@@YAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.const.0 = private unnamed_addr constant [8 x i8] c"\05\00\00\00\00\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

