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
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %v33 = alloca [3 x [4 x i8]], align 4
  %v34 = alloca [2 x [2 x [4 x i8]]], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [16 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca [3 x [4 x i8]], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [100 x [4 x i8]], align 4
  %v42 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v33, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v33, i64 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 7)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0D@@QEAA@H@Z"(ptr %v34, i32 2)
  %t6 = getelementptr inbounds i8, ptr %v34, i64 4
  %t7 = call ptr @"??0D@@QEAA@H@Z"(ptr %t6, i32 7)
  %t8 = getelementptr inbounds i8, ptr %v34, i64 8
  %t9 = call ptr @"??0D@@QEAA@H@Z"(ptr %t8, i32 7)
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  %t11 = call ptr @"??0D@@QEAA@H@Z"(ptr %t10, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0D@@QEAA@H@Z"(ptr %v35, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  %t13 = call ptr @"??0D@@QEAA@H@Z"(ptr %v36, i32 3)
  %t14 = getelementptr inbounds i8, ptr %v36, i64 4
  %t15 = call ptr @"??0D@@QEAA@H@Z"(ptr %t14, i32 7)
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  %t17 = call ptr @"??0D@@QEAA@H@Z"(ptr %t16, i32 7)
  %t18 = getelementptr inbounds i8, ptr %v36, i64 12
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
  store ptr %t22, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  %t29 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %v38, i32 1)
  %t30 = getelementptr inbounds i8, ptr %v38, i64 4
  %t31 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t30, i32 5)
  %t32 = getelementptr inbounds i8, ptr %t30, i64 4
  %t33 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t32, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t34 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t34, align 4
  store ptr %m1, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t35 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t36, i8 0, i64 8, i1 false)
  store i32 3, ptr %t36, align 4
  store ptr %m2, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 400, i1 false)
  %t37 = call ptr @"??0D@@QEAA@H@Z"(ptr %v41, i32 5)
  %t38 = getelementptr inbounds i8, ptr %v41, i64 4
  store i64 0, ptr %m3, align 8
  br label %L4
L4:
  %t39 = load i64, ptr %m3, align 8
  %t40 = icmp ult i64 %t39, 99
  br i1 %t40, label %L5, label %L6
L5:
  %t41 = getelementptr inbounds [4 x i8], ptr %t38, i64 %t39
  %t42 = call ptr @"??0D@@QEAA@H@Z"(ptr %t41, i32 7)
  %t43 = add i64 %t39, 1
  store i64 %t43, ptr %m3, align 8
  br label %L4
L6:
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %v33, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 8
  %t50 = getelementptr inbounds i8, ptr %v34, i64 %t49
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t54, 3
  %t56 = add nsw i32 %t47, %t55
  %t57 = load i32, ptr %v35, align 4
  %t58 = mul nsw i32 %t57, 5
  %t59 = add nsw i32 %t56, %t58
  %t60 = sext i32 2 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %v36, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 7
  %t65 = add nsw i32 %t59, %t64
  %t66 = getelementptr inbounds i8, ptr %v36, i64 12
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul nsw i32 %t67, 11
  %t69 = add nsw i32 %t65, %t68
  %t70 = load ptr, ptr %v37, align 8
  %t71 = sext i32 2 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr %t70, i64 %t72
  %t74 = load i32, ptr %t73, align 4
  %t75 = mul nsw i32 %t74, 13
  %t76 = add nsw i32 %t69, %t75
  %t77 = sext i32 99 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %v41, i64 %t78
  %t80 = load i32, ptr %t79, align 4
  %t81 = mul nsw i32 %t80, 17
  %t82 = add nsw i32 %t76, %t81
  %t83 = sext i32 2 to i64
  %t84 = mul i64 %t83, 4
  %t85 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 %t84
  %t86 = load i32, ptr %t85, align 4
  %t87 = mul nsw i32 %t86, 19
  %t88 = add nsw i32 %t82, %t87
  %t89 = sext i32 2 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr %v38, i64 %t90
  %t92 = load i32, ptr %t91, align 4
  %t93 = mul nsw i32 %t92, 23
  %t94 = add nsw i32 %t88, %t93
  %t95 = load ptr, ptr %v39, align 8
  %t96 = sext i32 1 to i64
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %t95, i64 %t97
  %t99 = load i32, ptr %t98, align 4
  %t100 = mul nsw i32 %t99, 29
  %t101 = add nsw i32 %t94, %t100
  %t102 = load ptr, ptr %v40, align 8
  %t103 = sext i32 1 to i64
  %t104 = mul i64 %t103, 8
  %t105 = getelementptr inbounds i8, ptr %t102, i64 %t104
  %t106 = sext i32 0 to i64
  %t107 = mul i64 %t106, 4
  %t108 = getelementptr inbounds i8, ptr %t105, i64 %t107
  %t109 = load i32, ptr %t108, align 4
  %t110 = mul nsw i32 %t109, 31
  %t111 = add nsw i32 %t101, %t110
  store i32 %t111, ptr %v42, align 4
  %t112 = load ptr, ptr %v37, align 8
  %t113 = icmp ne ptr %t112, null
  br i1 %t113, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t112)
  br label %L8
L8:
  %t114 = load i32, ptr %v42, align 4
  ret i32 %t114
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

define linkonce_odr dso_local ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0H@Tm@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

