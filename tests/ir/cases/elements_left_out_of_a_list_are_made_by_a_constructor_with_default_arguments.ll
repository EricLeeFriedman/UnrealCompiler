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
  %t42 = load atomic i32, ptr @"static.49.1.guard" unordered, align 4
  %t43 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t44 = load i32, ptr %t43, align 4
  %t45 = icmp sgt i32 %t42, %t44
  br i1 %t45, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.49.1.guard")
  %t46 = load atomic i32, ptr @"static.49.1.guard" unordered, align 4
  %t47 = icmp eq i32 %t46, -1
  br i1 %t47, label %L5, label %L6
L5:
  %v49 = getelementptr inbounds i8, ptr @"static.49.1", i64 0
  %t48 = call ptr @"??$?0H@C@@QEAA@XZ"(ptr %v49)
  %t49 = getelementptr inbounds i8, ptr %v49, i64 4
  %t50 = call ptr @"??$?0H@C@@QEAA@XZ"(ptr %t49)
  call void @_Init_thread_footer(ptr @"static.49.1.guard")
  br label %L6
L6:
  %t51 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %v39, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 8
  %t58 = getelementptr inbounds i8, ptr %v40, i64 %t57
  %t59 = sext i32 1 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr %t58, i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = mul nsw i32 %t62, 3
  %t64 = add nsw i32 %t55, %t63
  %t65 = load i32, ptr %v41, align 4
  %t66 = mul nsw i32 %t65, 5
  %t67 = add nsw i32 %t64, %t66
  %t68 = sext i32 2 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v42, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = mul nsw i32 %t71, 7
  %t73 = add nsw i32 %t67, %t72
  %t74 = getelementptr inbounds i8, ptr %v42, i64 12
  %t75 = load i32, ptr %t74, align 4
  %t76 = mul nsw i32 %t75, 11
  %t77 = add nsw i32 %t73, %t76
  %t78 = load ptr, ptr %v43, align 8
  %t79 = sext i32 2 to i64
  %t80 = mul i64 %t79, 4
  %t81 = getelementptr inbounds i8, ptr %t78, i64 %t80
  %t82 = load i32, ptr %t81, align 4
  %t83 = mul nsw i32 %t82, 13
  %t84 = add nsw i32 %t77, %t83
  %t85 = sext i32 99 to i64
  %t86 = mul i64 %t85, 4
  %t87 = getelementptr inbounds i8, ptr %v47, i64 %t86
  %t88 = load i32, ptr %t87, align 4
  %t89 = mul nsw i32 %t88, 17
  %t90 = add nsw i32 %t84, %t89
  %t91 = sext i32 2 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = mul nsw i32 %t94, 19
  %t96 = add nsw i32 %t90, %t95
  %t97 = sext i32 2 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %v44, i64 %t98
  %t100 = load i32, ptr %t99, align 4
  %t101 = mul nsw i32 %t100, 23
  %t102 = add nsw i32 %t96, %t101
  %t103 = load ptr, ptr %v45, align 8
  %t104 = sext i32 1 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %t103, i64 %t105
  %t107 = load i32, ptr %t106, align 4
  %t108 = mul nsw i32 %t107, 29
  %t109 = add nsw i32 %t102, %t108
  %t110 = load ptr, ptr %v46, align 8
  %t111 = sext i32 1 to i64
  %t112 = mul i64 %t111, 8
  %t113 = getelementptr inbounds i8, ptr %t110, i64 %t112
  %t114 = sext i32 0 to i64
  %t115 = mul i64 %t114, 4
  %t116 = getelementptr inbounds i8, ptr %t113, i64 %t115
  %t117 = load i32, ptr %t116, align 4
  %t118 = mul nsw i32 %t117, 31
  %t119 = add nsw i32 %t109, %t118
  %t120 = load i32, ptr @"static.48.0", align 4
  %t121 = mul nsw i32 %t120, 37
  %t122 = add nsw i32 %t119, %t121
  %t123 = sext i32 1 to i64
  %t124 = mul i64 %t123, 4
  %t125 = getelementptr inbounds i8, ptr @"static.49.1", i64 %t124
  %t126 = load i32, ptr %t125, align 4
  %t127 = mul nsw i32 %t126, 41
  %t128 = add nsw i32 %t122, %t127
  %t129 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t130 = load i32, ptr %t129, align 4
  %t131 = mul nsw i32 %t130, 43
  %t132 = add nsw i32 %t128, %t131
  store i32 %t132, ptr %v51, align 4
  %t133 = load ptr, ptr %v43, align 8
  %t134 = icmp ne ptr %t133, null
  br i1 %t134, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t133)
  br label %L8
L8:
  %t135 = load i32, ptr %v51, align 4
  ret i32 %t135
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

define linkonce_odr dso_local ptr @"??$?0H@C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@C@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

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

@"static.49.1" = internal global [8 x i8] zeroinitializer, align 4

@"static.49.1.guard" = internal global i32 0, align 4

@"static.50.2" = internal thread_local global [4 x i8] c"\05\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

