target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca [16 x i8], align 4
  %v33 = alloca [20 x i8], align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  %t2 = load i32, ptr %v31, align 4
  %t3 = load i32, ptr %v32, align 1
  %t4 = and i32 %t3, -131072
  %t5 = and i32 %t2, 131071
  %t6 = shl i32 %t5, 0
  %t7 = or i32 %t4, %t6
  store i32 %t7, ptr %v32, align 1
  %t8 = getelementptr inbounds i8, ptr %v32, i64 4
  %t9 = load i32, ptr %v31, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = load i32, ptr %t8, align 1
  %t12 = and i32 %t11, -524288
  %t13 = and i32 %t10, 524287
  %t14 = shl i32 %t13, 0
  %t15 = or i32 %t12, %t14
  store i32 %t15, ptr %t8, align 1
  %t16 = getelementptr inbounds i8, ptr %v32, i64 8
  %t17 = load i32, ptr %v31, align 4
  %t18 = add nsw i32 %t17, 2
  %t19 = load i32, ptr %t16, align 1
  %t20 = and i32 %t19, -134217728
  %t21 = and i32 %t18, 134217727
  %t22 = shl i32 %t21, 0
  %t23 = or i32 %t20, %t22
  store i32 %t23, ptr %t16, align 1
  %t24 = getelementptr inbounds i8, ptr %v32, i64 12
  %t25 = load i32, ptr %v31, align 4
  %t26 = add nsw i32 %t25, 3
  store i32 %t26, ptr %t24, align 4
  %t27 = load i24, ptr %v32, align 1
  %t28 = trunc i24 %t27 to i17
  %t29 = sext i17 %t28 to i32
  call void @"?put@@YAXH@Z"(i32 %t29)
  %t30 = getelementptr inbounds i8, ptr %v32, i64 4
  %t31 = load i24, ptr %t30, align 1
  %t32 = trunc i24 %t31 to i19
  %t33 = sext i19 %t32 to i32
  call void @"?put@@YAXH@Z"(i32 %t33)
  %t34 = getelementptr inbounds i8, ptr %v32, i64 8
  %t35 = load i32, ptr %t34, align 1
  %t36 = trunc i32 %t35 to i27
  %t37 = sext i27 %t36 to i32
  call void @"?put@@YAXH@Z"(i32 %t37)
  %t38 = getelementptr inbounds i8, ptr %v32, i64 12
  %t39 = load i32, ptr %t38, align 4
  call void @"?put@@YAXH@Z"(i32 %t39)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 16, i1 false)
  %t40 = load i32, ptr %v31, align 4
  %t41 = load i32, ptr %v33, align 1
  %t42 = and i32 %t41, -131072
  %t43 = and i32 %t40, 131071
  %t44 = shl i32 %t43, 0
  %t45 = or i32 %t42, %t44
  store i32 %t45, ptr %v33, align 1
  %t46 = getelementptr inbounds i8, ptr %v33, i64 4
  %t47 = load i32, ptr %v31, align 4
  %t48 = sub nsw i32 0, %t47
  %t49 = load i32, ptr %t46, align 1
  %t50 = and i32 %t49, -524288
  %t51 = and i32 %t48, 524287
  %t52 = shl i32 %t51, 0
  %t53 = or i32 %t50, %t52
  store i32 %t53, ptr %t46, align 1
  %t54 = getelementptr inbounds i8, ptr %v33, i64 8
  %t55 = load i32, ptr %t54, align 1
  %t56 = and i32 %t55, -134217728
  %t57 = and i32 266, 134217727
  %t58 = shl i32 %t57, 0
  %t59 = or i32 %t56, %t58
  store i32 %t59, ptr %t54, align 1
  %t60 = getelementptr inbounds i8, ptr %v33, i64 12
  store i32 9, ptr %t60, align 4
  %t61 = getelementptr inbounds i8, ptr %v33, i64 16
  %t62 = trunc i32 4 to i16
  store i16 %t62, ptr %t61, align 2
  %t63 = getelementptr inbounds i8, ptr %v33, i64 8
  %t64 = load i32, ptr %t63, align 1
  %t65 = trunc i32 %t64 to i27
  %t66 = sext i27 %t65 to i32
  call void @"?put@@YAXH@Z"(i32 %t66)
  %t67 = getelementptr inbounds i8, ptr %v33, i64 12
  %t68 = load i32, ptr %t67, align 4
  call void @"?put@@YAXH@Z"(i32 %t68)
  %t69 = getelementptr inbounds i8, ptr %v33, i64 16
  %t70 = load i16, ptr %t69, align 2
  %t71 = sext i16 %t70 to i32
  call void @"?put@@YAXH@Z"(i32 %t71)
  %t72 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t72
}

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

