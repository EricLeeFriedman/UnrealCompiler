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
  %t3 = trunc i32 %t2 to i24
  %t4 = load i24, ptr %v32, align 1
  %t5 = and i24 %t4, -131072
  %t6 = and i24 %t3, 131071
  %t7 = shl i24 %t6, 0
  %t8 = or i24 %t5, %t7
  store i24 %t8, ptr %v32, align 1
  %t9 = getelementptr inbounds i8, ptr %v32, i64 4
  %t10 = load i32, ptr %v31, align 4
  %t11 = add nsw i32 %t10, 1
  %t12 = trunc i32 %t11 to i24
  %t13 = load i24, ptr %t9, align 1
  %t14 = and i24 %t13, -524288
  %t15 = and i24 %t12, 524287
  %t16 = shl i24 %t15, 0
  %t17 = or i24 %t14, %t16
  store i24 %t17, ptr %t9, align 1
  %t18 = getelementptr inbounds i8, ptr %v32, i64 8
  %t19 = load i32, ptr %v31, align 4
  %t20 = add nsw i32 %t19, 2
  %t21 = load i32, ptr %t18, align 1
  %t22 = and i32 %t21, -134217728
  %t23 = and i32 %t20, 134217727
  %t24 = shl i32 %t23, 0
  %t25 = or i32 %t22, %t24
  store i32 %t25, ptr %t18, align 1
  %t26 = getelementptr inbounds i8, ptr %v32, i64 12
  %t27 = load i32, ptr %v31, align 4
  %t28 = add nsw i32 %t27, 3
  store i32 %t28, ptr %t26, align 4
  %t29 = load i24, ptr %v32, align 1
  %t30 = trunc i24 %t29 to i17
  %t31 = sext i17 %t30 to i32
  call void @"?put@@YAXH@Z"(i32 %t31)
  %t32 = getelementptr inbounds i8, ptr %v32, i64 4
  %t33 = load i24, ptr %t32, align 1
  %t34 = trunc i24 %t33 to i19
  %t35 = sext i19 %t34 to i32
  call void @"?put@@YAXH@Z"(i32 %t35)
  %t36 = getelementptr inbounds i8, ptr %v32, i64 8
  %t37 = load i32, ptr %t36, align 1
  %t38 = trunc i32 %t37 to i27
  %t39 = sext i27 %t38 to i32
  call void @"?put@@YAXH@Z"(i32 %t39)
  %t40 = getelementptr inbounds i8, ptr %v32, i64 12
  %t41 = load i32, ptr %t40, align 4
  call void @"?put@@YAXH@Z"(i32 %t41)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 16, i1 false)
  %t42 = load i32, ptr %v31, align 4
  %t43 = trunc i32 %t42 to i24
  %t44 = load i24, ptr %v33, align 1
  %t45 = and i24 %t44, -131072
  %t46 = and i24 %t43, 131071
  %t47 = shl i24 %t46, 0
  %t48 = or i24 %t45, %t47
  store i24 %t48, ptr %v33, align 1
  %t49 = getelementptr inbounds i8, ptr %v33, i64 4
  %t50 = load i32, ptr %v31, align 4
  %t51 = sub nsw i32 0, %t50
  %t52 = trunc i32 %t51 to i24
  %t53 = load i24, ptr %t49, align 1
  %t54 = and i24 %t53, -524288
  %t55 = and i24 %t52, 524287
  %t56 = shl i24 %t55, 0
  %t57 = or i24 %t54, %t56
  store i24 %t57, ptr %t49, align 1
  %t58 = getelementptr inbounds i8, ptr %v33, i64 8
  %t59 = load i32, ptr %t58, align 1
  %t60 = and i32 %t59, -134217728
  %t61 = and i32 266, 134217727
  %t62 = shl i32 %t61, 0
  %t63 = or i32 %t60, %t62
  store i32 %t63, ptr %t58, align 1
  %t64 = getelementptr inbounds i8, ptr %v33, i64 12
  store i32 9, ptr %t64, align 4
  %t65 = getelementptr inbounds i8, ptr %v33, i64 16
  %t66 = trunc i32 4 to i16
  store i16 %t66, ptr %t65, align 2
  %t67 = getelementptr inbounds i8, ptr %v33, i64 8
  %t68 = load i32, ptr %t67, align 1
  %t69 = trunc i32 %t68 to i27
  %t70 = sext i27 %t69 to i32
  call void @"?put@@YAXH@Z"(i32 %t70)
  %t71 = getelementptr inbounds i8, ptr %v33, i64 12
  %t72 = load i32, ptr %t71, align 4
  call void @"?put@@YAXH@Z"(i32 %t72)
  %t73 = getelementptr inbounds i8, ptr %v33, i64 16
  %t74 = load i16, ptr %t73, align 2
  %t75 = sext i16 %t74 to i32
  call void @"?put@@YAXH@Z"(i32 %t75)
  %t76 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t76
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

