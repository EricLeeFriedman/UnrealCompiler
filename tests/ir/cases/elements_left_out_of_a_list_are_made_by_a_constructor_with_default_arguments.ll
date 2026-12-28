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
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v39 = alloca [3 x [4 x i8]], align 4
  %v40 = alloca [2 x [2 x [4 x i8]]], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [16 x i8], align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca [3 x [4 x i8]], align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca [100 x [4 x i8]], align 4
  %v51 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v39, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v39, i64 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 7)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0D@@QEAA@H@Z"(ptr %v40, i32 2)
  %t6 = getelementptr inbounds i8, ptr %v40, i64 4
  %t7 = call ptr @"??0D@@QEAA@H@Z"(ptr %t6, i32 7)
  %t8 = getelementptr inbounds i8, ptr %v40, i64 8
  %t9 = call ptr @"??0D@@QEAA@H@Z"(ptr %t8, i32 7)
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  %t11 = call ptr @"??0D@@QEAA@H@Z"(ptr %t10, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0D@@QEAA@H@Z"(ptr %v41, i32 7)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  %t13 = call ptr @"??0D@@QEAA@H@Z"(ptr %v42, i32 3)
  %t14 = getelementptr inbounds i8, ptr %v42, i64 4
  %t15 = call ptr @"??0D@@QEAA@H@Z"(ptr %t14, i32 7)
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  %t17 = call ptr @"??0D@@QEAA@H@Z"(ptr %t16, i32 7)
  %t18 = getelementptr inbounds i8, ptr %v42, i64 12
  %t19 = call ptr @"??0D@@QEAA@H@Z"(ptr %t18, i32 7)
  %t20 = sext i32 3 to i64
  %t21 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 12, i1 false)
  %t22 = call ptr @"??0D@@QEAA@H@Z"(ptr %t21, i32 4)
  %t23 = getelementptr inbounds i8, ptr %t21, i64 4
  %t24 = call ptr @"??0D@@QEAA@H@Z"(ptr %t23, i32 7)
  %t25 = getelementptr inbounds i8, ptr %t23, i64 4
  %t26 = call ptr @"??0D@@QEAA@H@Z"(ptr %t25, i32 7)
  store ptr %t21, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  %t27 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %v44, i32 1)
  %t28 = getelementptr inbounds i8, ptr %v44, i64 4
  %t29 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t28, i32 5)
  %t30 = getelementptr inbounds i8, ptr %t28, i64 4
  %t31 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t30, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t32 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t32, align 4
  store ptr %m0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t33 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t34, i8 0, i64 8, i1 false)
  store i32 3, ptr %t34, align 4
  store ptr %m1, ptr %v46, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 400, i1 false)
  %t35 = call ptr @"??0D@@QEAA@H@Z"(ptr %v47, i32 5)
  %t36 = getelementptr inbounds i8, ptr %v47, i64 4
  store i64 0, ptr %m2, align 8
  br label %L1
L1:
  %t37 = load i64, ptr %m2, align 8
  %t38 = icmp ult i64 %t37, 99
  br i1 %t38, label %L2, label %L3
L2:
  %t39 = getelementptr inbounds [4 x i8], ptr %t36, i64 %t37
  %t40 = call ptr @"??0D@@QEAA@H@Z"(ptr %t39, i32 7)
  %t41 = add i64 %t37, 1
  store i64 %t41, ptr %m2, align 8
  br label %L1
L3:
  %t42 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v39, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = sext i32 1 to i64
  %t48 = mul i64 %t47, 8
  %t49 = getelementptr inbounds i8, ptr %v40, i64 %t48
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 3
  %t55 = add nsw i32 %t46, %t54
  %t56 = load i32, ptr %v41, align 4
  %t57 = mul nsw i32 %t56, 5
  %t58 = add nsw i32 %t55, %t57
  %t59 = sext i32 2 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr %v42, i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = mul nsw i32 %t62, 7
  %t64 = add nsw i32 %t58, %t63
  %t65 = getelementptr inbounds i8, ptr %v42, i64 12
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 11
  %t68 = add nsw i32 %t64, %t67
  %t69 = load ptr, ptr %v43, align 8
  %t70 = sext i32 2 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %t69, i64 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = mul nsw i32 %t73, 13
  %t75 = add nsw i32 %t68, %t74
  %t76 = sext i32 99 to i64
  %t77 = mul i64 %t76, 4
  %t78 = getelementptr inbounds i8, ptr %v47, i64 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = mul nsw i32 %t79, 17
  %t81 = add nsw i32 %t75, %t80
  %t82 = sext i32 2 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 %t83
  %t85 = load i32, ptr %t84, align 4
  %t86 = mul nsw i32 %t85, 19
  %t87 = add nsw i32 %t81, %t86
  %t88 = sext i32 2 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %v44, i64 %t89
  %t91 = load i32, ptr %t90, align 4
  %t92 = mul nsw i32 %t91, 23
  %t93 = add nsw i32 %t87, %t92
  %t94 = load ptr, ptr %v45, align 8
  %t95 = sext i32 1 to i64
  %t96 = mul i64 %t95, 4
  %t97 = getelementptr inbounds i8, ptr %t94, i64 %t96
  %t98 = load i32, ptr %t97, align 4
  %t99 = mul nsw i32 %t98, 29
  %t100 = add nsw i32 %t93, %t99
  %t101 = load ptr, ptr %v46, align 8
  %t102 = sext i32 1 to i64
  %t103 = mul i64 %t102, 8
  %t104 = getelementptr inbounds i8, ptr %t101, i64 %t103
  %t105 = sext i32 0 to i64
  %t106 = mul i64 %t105, 4
  %t107 = getelementptr inbounds i8, ptr %t104, i64 %t106
  %t108 = load i32, ptr %t107, align 4
  %t109 = mul nsw i32 %t108, 31
  %t110 = add nsw i32 %t100, %t109
  %t111 = load i32, ptr @"static.48.0", align 4
  %t112 = mul nsw i32 %t111, 37
  %t113 = add nsw i32 %t110, %t112
  %t114 = sext i32 1 to i64
  %t115 = mul i64 %t114, 4
  %t116 = getelementptr inbounds i8, ptr @"static.49.1", i64 %t115
  %t117 = load i32, ptr %t116, align 4
  %t118 = mul nsw i32 %t117, 41
  %t119 = add nsw i32 %t113, %t118
  %t120 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t121 = load i32, ptr %t120, align 4
  %t122 = mul nsw i32 %t121, 43
  %t123 = add nsw i32 %t119, %t122
  store i32 %t123, ptr %v51, align 4
  %t124 = load ptr, ptr %v43, align 8
  %t125 = icmp ne ptr %t124, null
  br i1 %t125, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t124)
  br label %L5
L5:
  %t126 = load i32, ptr %v51, align 4
  ret i32 %t126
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

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@"static.48.0" = internal global [4 x i8] c"\05\00\00\00", align 4

@"static.49.1" = internal global [8 x i8] c"\05\00\00\00\05\00\00\00", align 4

@"static.50.2" = internal thread_local global [4 x i8] c"\05\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

