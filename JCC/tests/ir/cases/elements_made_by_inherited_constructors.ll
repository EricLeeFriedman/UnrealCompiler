target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@@3HA" = dso_local global i32 0, align 4

@"?c@@3UD5@@B" = internal constant [20 x i8] c"\01\00\00\00\0F\00\00\00\02\00\00\00\03\00\00\00\0F\00\00\00", align 4

@"?d@@3UD7@@B" = internal constant [20 x i8] c"\05\00\00\00\0F\00\00\00\06\00\00\00\0F\00\00\00\07\00\00\00", align 4

@"?e@@3QBUJ1@@B" = internal constant [24 x i8] c"\01\00\00\00\0F\00\00\00\02\00\00\00\0F\00\00\00\03\00\00\00\0F\00\00\00", align 16

@"?h@@3UD5@@A" = dso_local global [20 x i8] c"\04\00\00\00\0F\00\00\00\05\00\00\00\06\00\00\00\0F\00\00\00", align 4

@"?q1@@3UQ@@B" = internal constant [16 x i8] c"\03\00\00\00\09\00\00\00\0F\00\00\00\0F\00\00\00", align 4

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?count@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?count@@3HA", align 4
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = load i32, ptr %v12, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?take@@YAHUI1@@@Z"(i64 %a0) {
L0:
  %v39 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v39, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?cref@@YAHAEBUI1@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v41, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local void @"?back@@YA?AUI1@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = call ptr @"??0C1@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t3, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %v46 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v46, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v46, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v46, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = load i32, ptr %v46, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = getelementptr inbounds i8, ptr %v46, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = getelementptr inbounds i8, ptr %v46, i64 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %v48 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v48, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v48, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 4)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v48, i64 16
  %t8 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t7, i32 5)
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 5, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v48, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = getelementptr inbounds i8, ptr %v48, i64 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t12, %t16
  %t18 = getelementptr inbounds i8, ptr %v48, i64 16
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %v50 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v50, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v50, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 6)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t6, ptr %t5, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v50, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v50, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = load i64, ptr %m0, align 4
  %t4 = call i32 @"?take@@YAHUI1@@@Z"(i64 %t3)
  %t5 = call ptr @"??0C1@@QEAA@H@Z"(ptr %m1, i32 4)
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  %t7 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t7, ptr %t6, align 4
  %t8 = call i32 @"?cref@@YAHAEBUI1@@@Z"(ptr %m1)
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @"?back@@YA?AUI1@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 5)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %v54 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v54, i32 6)
  %t1 = getelementptr inbounds i8, ptr %v54, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v54, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v54, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %v56 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v56, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v56, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v56, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t6, ptr %t5, align 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v56, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %v58 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v58, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v58, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v58, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v58, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v58, i64 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %v60 = alloca i8, align 1
  %v61 = alloca [8 x i8], align 4
  %t0 = load i32, ptr @"?count@@3HA", align 4
  %t1 = icmp sgt i32 %t0, 0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v60, align 1
  %t3 = load i8, ptr %v60, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v61, i32 3)
  %t6 = getelementptr inbounds i8, ptr %v61, i64 4
  %t7 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t7, ptr %t6, align 4
  br label %L3
L2:
  %t8 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v61, i32 4)
  %t9 = getelementptr inbounds i8, ptr %v61, i64 4
  %t10 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t10, ptr %t9, align 4
  br label %L3
L3:
  %t11 = getelementptr inbounds i8, ptr %v61, i64 4
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v63 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v63, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v63, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = call ptr @"??0C1@@QEAA@H@Z"(ptr %m0, i32 5)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v63, ptr align 4 %m0, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v63, i64 4
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %v65 = alloca ptr, align 8
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  %t2 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t1, i32 3)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t5, i32 4)
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t8, ptr %t7, align 4
  store ptr %t1, ptr %v65, align 8
  %t9 = load ptr, ptr %v65, align 8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  ret i32 %t14
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  %v67 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v67, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v67, i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v67, i64 8
  %t4 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v67, i64 4
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?c_m@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca [16 x i8], align 4
  store i32 3, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v69, align 4
  %t1 = call ptr @"??0C1@@QEAA@H@Z"(ptr %v70, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %v70, i64 4
  %t3 = call i32 @"?f@@YAHH@Z"(i32 14)
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v70, i64 8
  %t5 = call ptr @"??0C1@@QEAA@H@Z"(ptr %t4, i32 2)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v70, i64 4
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?c_ca@@YAHXZ"() {
L0:
  ret i32 32115
}

define dso_local i32 @"?c_cb@@YAHXZ"() {
L0:
  ret i32 7615
}

define dso_local i32 @"?c_cc@@YAHXZ"() {
L0:
  ret i32 153
}

define dso_local i32 @"?c_cd@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?h@@3UD5@@A", i64 12
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_ce@@YAHXZ"() {
L0:
  ret i32 1509
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v117 = alloca i32, align 4
  store i32 0, ptr %v117, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v117, align 4
  %t4 = load i32, ptr %v117, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v117, align 4
  %t8 = load i32, ptr %v117, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v117, align 4
  %t12 = load i32, ptr %v117, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v117, align 4
  %t16 = load i32, ptr %v117, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v117, align 4
  %t20 = load i32, ptr %v117, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v117, align 4
  %t24 = load i32, ptr %v117, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v117, align 4
  %t28 = load i32, ptr %v117, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v117, align 4
  %t32 = load i32, ptr %v117, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v117, align 4
  %t36 = load i32, ptr %v117, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v117, align 4
  %t40 = load i32, ptr %v117, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_k@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v117, align 4
  %t44 = load i32, ptr %v117, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_l@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v117, align 4
  %t48 = load i32, ptr %v117, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_m@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v117, align 4
  %t52 = load i32, ptr %v117, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_ca@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v117, align 4
  %t56 = load i32, ptr %v117, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_cb@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v117, align 4
  %t60 = load i32, ptr %v117, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_cc@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v117, align 4
  %t64 = load i32, ptr %v117, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_cd@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v117, align 4
  %t68 = load i32, ptr %v117, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_ce@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v117, align 4
  %t72 = load i32, ptr %v117, align 4
  %t73 = and i32 %t72, 2147483647
  ret i32 %t73
}

define linkonce_odr dso_local ptr @"??0C1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C1@@QEAA@H@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

