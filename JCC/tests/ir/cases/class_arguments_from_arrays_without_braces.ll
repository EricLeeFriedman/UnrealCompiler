target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?text@@3PADA" = dso_local global [2 x i8] zeroinitializer, align 1

@"?at_global@@3U?$Two@PEAD@@A" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"?text@@3PADA", ptr @"?text@@3PADA", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?arrays@@YAHXZ"() {
L0:
  %v64 = alloca [2 x [3 x i32]], align 4
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [2 x i32], align 4
  %v67 = alloca [32 x i8], align 8
  %v68 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 24, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 12
  %t2 = getelementptr inbounds i8, ptr %v64, i64 %t1
  store ptr %t2, ptr %v65, align 8
  %t3 = getelementptr inbounds i8, ptr %v65, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 12
  %t6 = getelementptr inbounds i8, ptr %v64, i64 %t5
  store ptr %t6, ptr %t3, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 12
  %t10 = getelementptr inbounds i8, ptr %v64, i64 %t9
  store ptr %t10, ptr %t7, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  store i32 4, ptr %v66, align 4
  %t11 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 5, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  store ptr %v66, ptr %v67, align 8
  %t12 = getelementptr inbounds i8, ptr %v67, i64 8
  store ptr %v66, ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %v67, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t13, i8 0, i64 16, i1 false)
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v66, i64 %t15
  store ptr %t16, ptr %t13, align 8
  %t17 = getelementptr inbounds i8, ptr %t13, i64 8
  store ptr %v66, ptr %t17, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  store ptr %v66, ptr %v68, align 8
  %t18 = getelementptr inbounds i8, ptr %v68, i64 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v66, i64 %t20
  store ptr %t21, ptr %t18, align 8
  %t22 = getelementptr inbounds i8, ptr @"?at_global@@3U?$Two@PEAD@@A", i64 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load ptr, ptr %t25, align 8
  %t27 = icmp eq ptr %t26, @"?text@@3PADA"
  %t28 = getelementptr inbounds i8, ptr @"?at_global@@3U?$Two@PEAD@@A", i64 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load ptr, ptr %t31, align 8
  %t33 = icmp eq ptr %t32, null
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 2
  %t36 = zext i1 %t27 to i32
  %t37 = add nsw i32 %t36, %t35
  %t38 = getelementptr inbounds i8, ptr %v65, i64 8
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 8
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load ptr, ptr %t41, align 8
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 12
  %t45 = getelementptr inbounds i8, ptr %v64, i64 %t44
  %t46 = icmp eq ptr %t42, %t45
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 4
  %t49 = add nsw i32 %t37, %t48
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 16
  %t52 = getelementptr inbounds i8, ptr %v67, i64 %t51
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = load ptr, ptr %t55, align 8
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul nsw i32 %t60, 10
  %t62 = add nsw i32 %t49, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 8
  %t65 = getelementptr inbounds i8, ptr %v68, i64 %t64
  %t66 = load ptr, ptr %t65, align 8
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 4
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = mul nsw i32 %t70, 100
  %t72 = add nsw i32 %t62, %t71
  ret i32 %t72
}

define dso_local i32 @"?numbers@@YAHXZ"() {
L0:
  %v70 = alloca [16 x i8], align 4
  %v71 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 16, i1 false)
  store i32 1, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v70, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 12, i1 false)
  store i32 1, ptr %v71, align 4
  %t3 = getelementptr inbounds i8, ptr %v71, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 3, ptr %t4, align 4
  %t5 = load i32, ptr %v70, align 4
  %t6 = getelementptr inbounds i8, ptr %v70, i64 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = getelementptr inbounds i8, ptr %v70, i64 12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v71, i64 4
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t16, %t22
  ret i32 %t23
}

define dso_local i32 @"?functions@@YAHXZ"() {
L0:
  %v73 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 32, i1 false)
  store ptr @"?twice@@YAHH@Z", ptr %v73, align 8
  %t0 = getelementptr inbounds i8, ptr %v73, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  store ptr @"?twice@@YAHH@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"?twice@@YAHH@Z", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v73, i64 24
  store ptr @"?twice@@YAHH@Z", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v73, i64 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(i32 3)
  ret i32 %t8
}

define dso_local i32 @"?texts@@YAHXZ"() {
L0:
  %v75 = alloca [32 x i8], align 8
  %v76 = alloca [8 x i8], align 4
  %v77 = alloca [32 x i8], align 8
  %v78 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 32, i1 false)
  store ptr @.str.0, ptr %v75, align 8
  %t0 = getelementptr inbounds i8, ptr %v75, i64 8
  store ptr @.str.1, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v76, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v76, ptr align 1 @.str.2, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 5, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v77, i8 0, i64 32, i1 false)
  store i32 1, ptr %v77, align 4
  %t2 = getelementptr inbounds i8, ptr %v77, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr @.str.1, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v77, i64 24
  store i32 4, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v78, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v78, ptr align 1 @.str.2, i64 4, i1 false)
  %t5 = getelementptr inbounds i8, ptr %v78, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 @.str.3, i64 4, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v78, i64 8
  store i32 7, ptr %t6, align 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v75, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i32 1 to i64
  %t15 = getelementptr inbounds i8, ptr %v76, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t13 to i32
  %t18 = sext i8 %t16 to i32
  %t19 = add nsw i32 %t17, %t18
  %t20 = getelementptr inbounds i8, ptr %v76, i64 4
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v77, i64 8
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load ptr, ptr %t26, align 8
  %t28 = sext i32 1 to i64
  %t29 = getelementptr inbounds i8, ptr %t27, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = add nsw i32 %t22, %t31
  %t33 = getelementptr inbounds i8, ptr %v77, i64 24
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v78, i64 %t37
  %t39 = sext i32 1 to i64
  %t40 = getelementptr inbounds i8, ptr %t38, i64 %t39
  %t41 = load i8, ptr %t40, align 1
  %t42 = sext i8 %t41 to i32
  %t43 = add nsw i32 %t35, %t42
  %t44 = getelementptr inbounds i8, ptr %v78, i64 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t43, %t45
  ret i32 %t46
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?arrays@@YAHXZ"()
  %t1 = call i32 @"?numbers@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?functions@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?texts@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 11
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"def\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

