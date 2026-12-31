target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gu@n1@@3TU@1@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

@"?gv@n2@@3TV@1@A" = dso_local global [8 x i8] c"\08\00\00\00\00\00\00\00", align 8

@"?cu@n3@@3TU@1@B" = internal constant [4 x i8] c"\01\00\00\00", align 4

@"?gs@n4@@3US@1@A" = dso_local global [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"?gt@n4@@3US@1@A" = dso_local global [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"?g@n5@@3US@1@A" = dso_local global [12 x i8] c"\00\00\00\00\03\00\00\00\04\00\00\00", align 4

@"?g@n6@@3TT@1@A" = dso_local global [8 x i8] c"\00\00\00\00\02\00\00\00", align 8

@"?h@n6@@3TT@1@A" = dso_local global [8 x i8] c"\00\00\00\00\03\00\00\00", align 8

@"?g@n7@@3TU@1@A" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?g@n8@@3TT@1@A" = dso_local global [8 x i8] c"\00\00\00\00\02\00\00\00", align 8

@"?g@n9@@3TT@1@A" = dso_local global [8 x i8] c"\02\00\00\00\00\00\00\00", align 8

@"?g@n10@@3UT@1@A" = dso_local global [20 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00", align 4

@"?h@n10@@3UT@1@A" = dso_local global [20 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00", align 4

@"?g@n12@@3TT@1@A" = dso_local global [8 x i8] c"\02\00\00\00\03\00\00\00", align 8

@"?h@n12@@3TT@1@A" = dso_local global [8 x i8] c"\04\00\00\00\05\00\00\00", align 8

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %v17 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 4, i1 false)
  store i32 5, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?gu@n1@@3TU@1@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v33 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store i32 6, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr @"?gv@n2@@3TV@1@A", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v34, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?cu@n3@@3TU@1@B", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  store i32 4, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 6, ptr %v55, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr %v54, align 4
  %t3 = getelementptr inbounds i8, ptr %v54, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 10, %t4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr %v55, align 4
  %t8 = mul nsw i32 100, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?gs@n4@@3US@1@A", align 4
  %t11 = mul nsw i32 1000, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr @"?gt@n4@@3US@1@A", i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 10000, %t14
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %v67 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v67, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v67, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v67, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr @"?g@n5@@3US@1@A", i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr @"?g@n5@@3US@1@A", i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 1000, %t13
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v81 = alloca [8 x i8], align 8
  %v82 = alloca [8 x i8], align 8
  %v83 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v81, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v82, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v83, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?g@n6@@3TT@1@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr @"?h@n6@@3TT@1@A", i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v81, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 100, %t9
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v82, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 1000, %t13
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v83, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  store i32 4, ptr %v91, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  store i32 4, ptr %v92, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v93, i8 0, i64 4, i1 false)
  store i32 6, ptr %v93, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = load i32, ptr %v92, align 4
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v93, align 4
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?g@n7@@3TU@1@A", align 4
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g@n8@@3TT@1@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g@n9@@3TT@1@A", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g@n10@@3UT@1@A", i64 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g@n10@@3UT@1@A", i64 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t2, %t6
  %t8 = getelementptr inbounds i8, ptr @"?h@n10@@3UT@1@A", i64 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = getelementptr inbounds i8, ptr @"?g@n10@@3UT@1@A", i64 16
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 1000, %t14
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n11@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?g@n12@@3TT@1@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?g@n12@@3TT@1@A", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 10, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?h@n12@@3TT@1@A", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 100, %t13
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?h@n12@@3TT@1@A", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 1000, %t19
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v153 = alloca i32, align 4
  store i32 7, ptr %v153, align 4
  %t0 = load i32, ptr %v153, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v153, align 4
  %t4 = load i32, ptr %v153, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v153, align 4
  %t8 = load i32, ptr %v153, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v153, align 4
  %t12 = load i32, ptr %v153, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v153, align 4
  %t16 = load i32, ptr %v153, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v153, align 4
  %t20 = load i32, ptr %v153, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v153, align 4
  %t24 = load i32, ptr %v153, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v153, align 4
  %t28 = load i32, ptr %v153, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v153, align 4
  %t32 = load i32, ptr %v153, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v153, align 4
  %t36 = load i32, ptr %v153, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v153, align 4
  %t40 = load i32, ptr %v153, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v153, align 4
  %t44 = load i32, ptr %v153, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v153, align 4
  %t48 = load i32, ptr %v153, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v153, align 4
  %t52 = load i32, ptr %v153, align 4
  ret i32 %t52
}

define linkonce_odr dso_local i32 @"?f@n11@@YAHXZ"() comdat {
L0:
  %v141 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v141, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v141, i8 0, i64 4, i1 false)
  store i32 2, ptr %v141, align 4
  %t0 = load i32, ptr %v141, align 4
  ret i32 %t0
}

$"?f@n11@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

