target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?g@@3PAUD@@A", i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?g@@3PAUD@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 7)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 7)
  ret void
}

@"?g@@3PAUD@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v26 = alloca [3 x [4 x i8]], align 4
  %v27 = alloca [2 x [2 x [4 x i8]]], align 4
  %v28 = alloca [8 x i8], align 4
  %v29 = alloca [16 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca [100 x [4 x i8]], align 4
  %v32 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v26, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v26, i64 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 7)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0D@@QEAA@H@Z"(ptr %v27, i32 2)
  %t6 = getelementptr inbounds i8, ptr %v27, i64 4
  %t7 = call ptr @"??0D@@QEAA@H@Z"(ptr %t6, i32 7)
  %t8 = getelementptr inbounds i8, ptr %v27, i64 8
  %t9 = call ptr @"??0D@@QEAA@H@Z"(ptr %t8, i32 7)
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  %t11 = call ptr @"??0D@@QEAA@H@Z"(ptr %t10, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0D@@QEAA@H@Z"(ptr %v28, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 12, i1 false)
  %t13 = call ptr @"??0D@@QEAA@H@Z"(ptr %v29, i32 3)
  %t14 = getelementptr inbounds i8, ptr %v29, i64 4
  %t15 = call ptr @"??0D@@QEAA@H@Z"(ptr %t14, i32 7)
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  %t17 = call ptr @"??0D@@QEAA@H@Z"(ptr %t16, i32 7)
  %t18 = getelementptr inbounds i8, ptr %v29, i64 12
  %t19 = call ptr @"??0D@@QEAA@H@Z"(ptr %t18, i32 7)
  %t20 = sext i32 3 to i64
  %t21 = mul i64 %t20, 4
  %t22 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t21)
  call void @llvm.memset.p0.i64(ptr align 4 %t22, i8 0, i64 4, i1 false)
  %t23 = call ptr @"??0D@@QEAA@H@Z"(ptr %t22, i32 4)
  store i64 1, ptr %m0, align 8
  br label %L1
L1:
  %t24 = load i64, ptr %m0, align 8
  %t25 = icmp ult i64 %t24, %t20
  br i1 %t25, label %L2, label %L3
L2:
  %t26 = getelementptr inbounds [4 x i8], ptr %t22, i64 %t24
  call void @llvm.memset.p0.i64(ptr align 1 %t26, i8 0, i64 4, i1 false)
  %t27 = call ptr @"??0D@@QEAA@H@Z"(ptr %t26, i32 7)
  %t28 = add i64 %t24, 1
  store i64 %t28, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t22, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 400, i1 false)
  %t29 = call ptr @"??0D@@QEAA@H@Z"(ptr %v31, i32 5)
  %t30 = getelementptr inbounds i8, ptr %v31, i64 4
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t31 = load i64, ptr %m1, align 8
  %t32 = icmp ult i64 %t31, 99
  br i1 %t32, label %L5, label %L6
L5:
  %t33 = getelementptr inbounds [4 x i8], ptr %t30, i64 %t31
  %t34 = call ptr @"??0D@@QEAA@H@Z"(ptr %t33, i32 7)
  %t35 = add i64 %t31, 1
  store i64 %t35, ptr %m1, align 8
  br label %L4
L6:
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v26, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %v27, i64 %t41
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 3
  %t48 = add nsw i32 %t39, %t47
  %t49 = load i32, ptr %v28, align 4
  %t50 = mul nsw i32 %t49, 5
  %t51 = add nsw i32 %t48, %t50
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %v29, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 7
  %t57 = add nsw i32 %t51, %t56
  %t58 = getelementptr inbounds i8, ptr %v29, i64 12
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 11
  %t61 = add nsw i32 %t57, %t60
  %t62 = load ptr, ptr %v30, align 8
  %t63 = sext i32 2 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %t62, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 13
  %t68 = add nsw i32 %t61, %t67
  %t69 = sext i32 99 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %v31, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = mul nsw i32 %t72, 17
  %t74 = add nsw i32 %t68, %t73
  %t75 = sext i32 2 to i64
  %t76 = mul i64 %t75, 4
  %t77 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 %t76
  %t78 = load i32, ptr %t77, align 4
  %t79 = mul nsw i32 %t78, 19
  %t80 = add nsw i32 %t74, %t79
  store i32 %t80, ptr %v32, align 4
  %t81 = load ptr, ptr %v30, align 8
  %t82 = icmp ne ptr %t81, null
  br i1 %t82, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t81)
  br label %L8
L8:
  %t83 = load i32, ptr %v32, align 4
  ret i32 %t83
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

