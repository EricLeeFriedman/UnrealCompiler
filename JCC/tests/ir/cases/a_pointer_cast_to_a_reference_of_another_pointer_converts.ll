target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gd@@3UD@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?gp@@3PEAUD@@EA" = dso_local global <{ ptr }> <{ ptr @"?gd@@3UD@@A" }>, align 8

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = load ptr, ptr @"?gp@@3PEAUD@@EA", align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = select i1 %t1, ptr null, ptr %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = load ptr, ptr %m0, align 8
  store ptr %t4, ptr @"?$RT1@global_base@@3AEBQEAUB@@EB", align 8
  store ptr @"?$RT1@global_base@@3AEBQEAUB@@EB", ptr @"?global_base@@3AEBQEAUB@@EB", align 8
  ret void
}

@"?$RT1@global_base@@3AEBQEAUB@@EB" = internal global [8 x i8] zeroinitializer, align 8

@"?global_base@@3AEBQEAUB@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = load ptr, ptr @"?gp@@3PEAUD@@EA", align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %m0, align 8
  store ptr %t1, ptr @"?$RT1@global_void@@3AEBQEBXEB", align 8
  store ptr @"?$RT1@global_void@@3AEBQEBXEB", ptr @"?global_void@@3AEBQEBXEB", align 8
  ret void
}

@"?$RT1@global_void@@3AEBQEBXEB" = internal global [8 x i8] zeroinitializer, align 8

@"?global_void@@3AEBQEBXEB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca [3 x i32], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v24, i64 4
  store ptr %v24, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  store i32 1, ptr %v26, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v25, align 8
  %t4 = icmp eq ptr %t3, null
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = select i1 %t4, ptr null, ptr %t5
  store ptr %t6, ptr %m0, align 8
  store ptr %m0, ptr %v27, align 8
  %t7 = load ptr, ptr %v25, align 8
  store ptr %t7, ptr %m1, align 8
  store ptr %m1, ptr %v28, align 8
  %t8 = load ptr, ptr %v25, align 8
  %t9 = icmp eq ptr %t8, null
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  %t11 = select i1 %t9, ptr null, ptr %t10
  store ptr %t11, ptr %m2, align 8
  store ptr %m2, ptr %v29, align 8
  store ptr %v26, ptr %m3, align 8
  store ptr %m3, ptr %v30, align 8
  store ptr %v25, ptr %v31, align 8
  %t12 = load ptr, ptr @"?global_base@@3AEBQEAUB@@EB", align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr @"?gd@@3UD@@A", null
  %t15 = getelementptr inbounds i8, ptr @"?gd@@3UD@@A", i64 4
  %t16 = select i1 %t14, ptr null, ptr %t15
  %t17 = icmp eq ptr %t13, %t16
  %t18 = load ptr, ptr @"?global_void@@3AEBQEBXEB", align 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = icmp eq ptr %t19, @"?gd@@3UD@@A"
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 %t17 to i32
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v32, align 4
  %t25 = load ptr, ptr %v27, align 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = icmp eq ptr %v24, null
  %t28 = getelementptr inbounds i8, ptr %v24, i64 4
  %t29 = select i1 %t27, ptr null, ptr %t28
  %t30 = icmp eq ptr %t26, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 4
  %t33 = load ptr, ptr %v28, align 8
  %t34 = load ptr, ptr %t33, align 8
  %t35 = icmp eq ptr %t34, %v24
  %t36 = zext i1 %t35 to i32
  %t37 = mul nsw i32 %t36, 8
  %t38 = add nsw i32 %t32, %t37
  %t39 = load ptr, ptr %v29, align 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = icmp eq ptr %v24, null
  %t42 = getelementptr inbounds i8, ptr %v24, i64 4
  %t43 = select i1 %t41, ptr null, ptr %t42
  %t44 = icmp eq ptr %t40, %t43
  %t45 = zext i1 %t44 to i32
  %t46 = mul nsw i32 %t45, 16
  %t47 = add nsw i32 %t38, %t46
  %t48 = load ptr, ptr %v30, align 8
  %t49 = load ptr, ptr %t48, align 8
  %t50 = icmp eq ptr %t49, %v26
  %t51 = zext i1 %t50 to i32
  %t52 = mul nsw i32 %t51, 32
  %t53 = add nsw i32 %t47, %t52
  %t54 = load i32, ptr %v32, align 4
  %t55 = add nsw i32 %t54, %t53
  store i32 %t55, ptr %v32, align 4
  store ptr null, ptr %v25, align 8
  store ptr null, ptr @"?gp@@3PEAUD@@EA", align 8
  %t56 = load ptr, ptr %v27, align 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = icmp eq ptr %t57, null
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 %t59, 64
  %t61 = load ptr, ptr %v28, align 8
  %t62 = load ptr, ptr %t61, align 8
  %t63 = icmp eq ptr %t62, null
  %t64 = zext i1 %t63 to i32
  %t65 = mul nsw i32 %t64, 128
  %t66 = add nsw i32 %t60, %t65
  %t67 = load ptr, ptr %v31, align 8
  %t68 = load ptr, ptr %t67, align 8
  %t69 = icmp eq ptr %t68, null
  %t70 = zext i1 %t69 to i32
  %t71 = mul nsw i32 %t70, 256
  %t72 = add nsw i32 %t66, %t71
  %t73 = load ptr, ptr @"?global_base@@3AEBQEAUB@@EB", align 8
  %t74 = load ptr, ptr %t73, align 8
  %t75 = icmp eq ptr %t74, null
  %t76 = zext i1 %t75 to i32
  %t77 = mul nsw i32 %t76, 512
  %t78 = add nsw i32 %t72, %t77
  %t79 = load i32, ptr %v32, align 4
  %t80 = add nsw i32 %t79, %t78
  store i32 %t80, ptr %v32, align 4
  %t81 = load i32, ptr %v32, align 4
  ret i32 %t81
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

