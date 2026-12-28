target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"g_target" = dso_local global i32 40, align 4

@"g_config" = dso_local constant <{ ptr, [24 x i8] }> <{ ptr @"g_target", [24 x i8] c"\05\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00\0A\00\00\00\03\00\00\00" }>, align 8

@"g_table" = dso_local global <{ ptr, ptr }> <{ ptr @"g_target", ptr @"g_target" }>, align 16

@"g_kind" = dso_local global i32 7, align 4

@"g_with_bits" = dso_local global [8 x i8] c"\01\00\00\00\03\00\00\00", align 4

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca [32 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr @"g_config", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"g_config", i64 24
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr @"g_config", i64 12
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr @"g_config", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v37, align 4
  %t12 = load i32, ptr %v37, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"g_table", i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = icmp eq ptr %t17, @"g_target"
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t13, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"g_table", i64 %t22
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp eq ptr %t24, @"g_target"
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t20, %t26
  %t28 = load i32, ptr @"g_kind", align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = getelementptr inbounds i8, ptr @"g_with_bits", i64 4
  %t31 = load i8, ptr %t30, align 1
  %t32 = trunc i8 %t31 to i4
  %t33 = zext i4 %t32 to i32
  %t34 = add nsw i32 %t29, %t33
  %t35 = load i32, ptr @"g_with_bits", align 4
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %m0, align 4
  %t37 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t37, align 4
  store ptr %m0, ptr %v38, align 8
  %t38 = load i32, ptr %v37, align 4
  %t39 = mul nsw i32 %t38, 31
  %t40 = load ptr, ptr %v38, align 8
  %t41 = call i32 @"sum"(ptr %t40)
  %t42 = add nsw i32 %t39, %t41
  store i32 %t42, ptr %v37, align 4
  %t43 = load i32, ptr %v37, align 4
  %t44 = mul nsw i32 %t43, 31
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t45 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t45, align 4
  %t46 = getelementptr inbounds i8, ptr %m1, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t44, %t47
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t49 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t49, align 4
  %t50 = call i32 @"sum"(ptr %m2)
  %t51 = add nsw i32 %t48, %t50
  store i32 %t51, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  store i32 4, ptr %v39, align 4
  %t52 = load i32, ptr %v37, align 4
  %t53 = mul nsw i32 %t52, 31
  %t54 = call i32 @"sum"(ptr %v39)
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v37, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t56 = load i32, ptr %v40, align 4
  %t57 = icmp slt i32 %t56, 3
  br i1 %t57, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t58 = load i32, ptr %v40, align 4
  store i32 %t58, ptr %m3, align 4
  %t59 = getelementptr inbounds i8, ptr %m3, i64 4
  %t60 = load i32, ptr %v40, align 4
  %t61 = add nsw i32 %t60, 1
  store i32 %t61, ptr %t59, align 4
  store ptr %m3, ptr %v41, align 8
  %t62 = load i32, ptr %v37, align 4
  %t63 = mul nsw i32 %t62, 7
  %t64 = load ptr, ptr %v41, align 8
  %t65 = call i32 @"sum"(ptr %t64)
  %t66 = add nsw i32 %t63, %t65
  store i32 %t66, ptr %v37, align 4
  br label %L3
L3:
  %t67 = load i32, ptr %v40, align 4
  %t68 = add nsw i32 %t67, 1
  store i32 %t68, ptr %v40, align 4
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 24, i1 false)
  store ptr @"g_target", ptr %v42, align 8
  %t69 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 9, ptr %t69, align 4
  %t70 = getelementptr inbounds i8, ptr %v42, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t70, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %t70, align 4
  %t71 = getelementptr inbounds i8, ptr %t70, i64 4
  store i32 9, ptr %t71, align 4
  %t72 = getelementptr inbounds i8, ptr %v42, i64 24
  %t73 = mul nsw i32 2, 9
  store i32 %t73, ptr %t72, align 4
  %t74 = getelementptr inbounds i8, ptr %v42, i64 28
  %t75 = trunc i32 3 to i8
  %t76 = load i8, ptr %t74, align 1
  %t77 = and i8 %t76, -16
  %t78 = and i8 %t75, 15
  %t79 = shl i8 %t78, 0
  %t80 = or i8 %t77, %t79
  store i8 %t80, ptr %t74, align 1
  %t81 = load i32, ptr %v37, align 4
  %t82 = mul nsw i32 %t81, 31
  %t83 = getelementptr inbounds i8, ptr %v42, i64 12
  %t84 = getelementptr inbounds i8, ptr %t83, i64 4
  %t85 = load i32, ptr %t84, align 4
  %t86 = add nsw i32 %t82, %t85
  %t87 = getelementptr inbounds i8, ptr %v42, i64 24
  %t88 = load i32, ptr %t87, align 4
  %t89 = add nsw i32 %t86, %t88
  %t90 = getelementptr inbounds i8, ptr %v42, i64 28
  %t91 = load i8, ptr %t90, align 1
  %t92 = trunc i8 %t91 to i4
  %t93 = zext i4 %t92 to i32
  %t94 = add nsw i32 %t89, %t93
  store i32 %t94, ptr %v37, align 4
  %t95 = load i32, ptr %v37, align 4
  ret i32 %t95
}

define internal i32 @"sum"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v34, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

