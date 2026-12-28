target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

@"?T1@@3QBUR@@B" = internal constant <{ [8 x i8], ptr, [32 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?F1@@YAHH@Z", [32 x i8] c"\00\00\00\00\00\00\00\00\FD\05\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @.str.0, [8 x i8] c"\00\02\00\00\00\00\00\00" }>, align 16

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?T2@@3PAUS@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?T2@@3PAUS@@A", i8 0, i64 16, i1 false)
  store ptr null, ptr @"?T2@@3PAUS@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?T2@@3PAUS@@A", i64 8
  %t1 = call i32 @"?G@@YAHXZ"()
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?T2@@3PAUS@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  store ptr @"?F2@@YAHH@Z", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 5, ptr %t3, align 4
  ret void
}

@"?T2@@3PAUS@@A" = dso_local global [32 x i8] zeroinitializer, align 16

define dso_local i32 @"?F1@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = sub nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?G@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?F2@@YAHH@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 40
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  store i32 0, ptr %v45, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v45, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v45, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 32
  %t5 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  call void @"?put@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v45, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 32
  %t12 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp ne ptr %t14, null
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load i32, ptr %v45, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 32
  %t19 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call i32 %t21(i32 2)
  br label %L7
L6:
  %t23 = sub nsw i32 0, 1
  br label %L7
L7:
  %t24 = phi i32 [ %t22, %L5 ], [ %t23, %L6 ]
  call void @"?put@@YAXH@Z"(i32 %t24)
  %t25 = load i32, ptr %v45, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = mul i64 %t26, 32
  %t28 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 16
  %t30 = load ptr, ptr %t29, align 8
  %t31 = icmp ne ptr %t30, null
  br i1 %t31, label %L8, label %L9
L8:
  %t32 = load i32, ptr %v45, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 32
  %t35 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t34
  %t36 = getelementptr inbounds i8, ptr %t35, i64 16
  %t37 = load ptr, ptr %t36, align 8
  %t38 = sext i32 1 to i64
  %t39 = getelementptr inbounds i8, ptr %t37, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  br label %L10
L9:
  %t42 = sub nsw i32 0, 1
  br label %L10
L10:
  %t43 = phi i32 [ %t41, %L8 ], [ %t42, %L9 ]
  call void @"?put@@YAXH@Z"(i32 %t43)
  %t44 = load i32, ptr %v45, align 4
  %t45 = sext i32 %t44 to i64
  %t46 = mul i64 %t45, 32
  %t47 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t46
  %t48 = getelementptr inbounds i8, ptr %t47, i64 24
  %t49 = load i8, ptr %t48, align 1
  %t50 = sext i8 %t49 to i32
  call void @"?put@@YAXH@Z"(i32 %t50)
  %t51 = load i32, ptr %v45, align 4
  %t52 = sext i32 %t51 to i64
  %t53 = mul i64 %t52, 32
  %t54 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t53
  %t55 = getelementptr inbounds i8, ptr %t54, i64 25
  %t56 = load i8, ptr %t55, align 1
  %t57 = trunc i8 %t56 to i3
  %t58 = zext i3 %t57 to i32
  call void @"?put@@YAXH@Z"(i32 %t58)
  br label %L3
L3:
  %t59 = load i32, ptr %v45, align 4
  %t60 = add nsw i32 %t59, 1
  store i32 %t60, ptr %v45, align 4
  br label %L1
L4:
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 16
  %t63 = getelementptr inbounds i8, ptr @"?T2@@3PAUS@@A", i64 %t62
  %t64 = getelementptr inbounds i8, ptr %t63, i64 8
  %t65 = load i32, ptr %t64, align 4
  call void @"?put@@YAXH@Z"(i32 %t65)
  %t66 = sext i32 1 to i64
  %t67 = mul i64 %t66, 16
  %t68 = getelementptr inbounds i8, ptr @"?T2@@3PAUS@@A", i64 %t67
  %t69 = load ptr, ptr %t68, align 8
  %t70 = call i32 %t69(i32 1)
  call void @"?put@@YAXH@Z"(i32 %t70)
  %t71 = sext i32 1 to i64
  %t72 = mul i64 %t71, 16
  %t73 = getelementptr inbounds i8, ptr @"?T2@@3PAUS@@A", i64 %t72
  %t74 = getelementptr inbounds i8, ptr %t73, i64 8
  %t75 = load i32, ptr %t74, align 4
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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

