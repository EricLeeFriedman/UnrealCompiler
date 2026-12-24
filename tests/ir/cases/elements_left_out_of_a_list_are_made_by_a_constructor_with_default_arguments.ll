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
  store ptr %t22, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  %t29 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %v44, i32 1)
  %t30 = getelementptr inbounds i8, ptr %v44, i64 4
  %t31 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t30, i32 5)
  %t32 = getelementptr inbounds i8, ptr %t30, i64 4
  %t33 = call ptr @"??$?0H@Tm@@QEAA@H@Z"(ptr %t32, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t34 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t34, align 4
  store ptr %m1, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t35 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t36, i8 0, i64 8, i1 false)
  store i32 3, ptr %t36, align 4
  store ptr %m2, ptr %v46, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 400, i1 false)
  %t37 = call ptr @"??0D@@QEAA@H@Z"(ptr %v47, i32 5)
  %t38 = getelementptr inbounds i8, ptr %v47, i64 4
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
  %t44 = load atomic i32, ptr @"static.49.1.guard" unordered, align 4
  %t45 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t46 = load i32, ptr %t45, align 4
  %t47 = icmp sgt i32 %t44, %t46
  br i1 %t47, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.49.1.guard")
  %t48 = load atomic i32, ptr @"static.49.1.guard" unordered, align 4
  %t49 = icmp eq i32 %t48, -1
  br i1 %t49, label %L8, label %L9
L8:
  %v49 = getelementptr inbounds i8, ptr @"static.49.1", i64 0
  %t50 = call ptr @"??$?0H@C@@QEAA@XZ"(ptr %v49)
  %t51 = getelementptr inbounds i8, ptr %v49, i64 4
  %t52 = call ptr @"??$?0H@C@@QEAA@XZ"(ptr %t51)
  call void @_Init_thread_footer(ptr @"static.49.1.guard")
  br label %L9
L9:
  %t53 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t54 = sext i32 2 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %v39, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %v40, i64 %t59
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = mul nsw i32 %t64, 3
  %t66 = add nsw i32 %t57, %t65
  %t67 = load i32, ptr %v41, align 4
  %t68 = mul nsw i32 %t67, 5
  %t69 = add nsw i32 %t66, %t68
  %t70 = sext i32 2 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %v42, i64 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = mul nsw i32 %t73, 7
  %t75 = add nsw i32 %t69, %t74
  %t76 = getelementptr inbounds i8, ptr %v42, i64 12
  %t77 = load i32, ptr %t76, align 4
  %t78 = mul nsw i32 %t77, 11
  %t79 = add nsw i32 %t75, %t78
  %t80 = load ptr, ptr %v43, align 8
  %t81 = sext i32 2 to i64
  %t82 = mul i64 %t81, 4
  %t83 = getelementptr inbounds i8, ptr %t80, i64 %t82
  %t84 = load i32, ptr %t83, align 4
  %t85 = mul nsw i32 %t84, 13
  %t86 = add nsw i32 %t79, %t85
  %t87 = sext i32 99 to i64
  %t88 = mul i64 %t87, 4
  %t89 = getelementptr inbounds i8, ptr %v47, i64 %t88
  %t90 = load i32, ptr %t89, align 4
  %t91 = mul nsw i32 %t90, 17
  %t92 = add nsw i32 %t86, %t91
  %t93 = sext i32 2 to i64
  %t94 = mul i64 %t93, 4
  %t95 = getelementptr inbounds i8, ptr @"?g@@3PAUD@@A", i64 %t94
  %t96 = load i32, ptr %t95, align 4
  %t97 = mul nsw i32 %t96, 19
  %t98 = add nsw i32 %t92, %t97
  %t99 = sext i32 2 to i64
  %t100 = mul i64 %t99, 4
  %t101 = getelementptr inbounds i8, ptr %v44, i64 %t100
  %t102 = load i32, ptr %t101, align 4
  %t103 = mul nsw i32 %t102, 23
  %t104 = add nsw i32 %t98, %t103
  %t105 = load ptr, ptr %v45, align 8
  %t106 = sext i32 1 to i64
  %t107 = mul i64 %t106, 4
  %t108 = getelementptr inbounds i8, ptr %t105, i64 %t107
  %t109 = load i32, ptr %t108, align 4
  %t110 = mul nsw i32 %t109, 29
  %t111 = add nsw i32 %t104, %t110
  %t112 = load ptr, ptr %v46, align 8
  %t113 = sext i32 1 to i64
  %t114 = mul i64 %t113, 8
  %t115 = getelementptr inbounds i8, ptr %t112, i64 %t114
  %t116 = sext i32 0 to i64
  %t117 = mul i64 %t116, 4
  %t118 = getelementptr inbounds i8, ptr %t115, i64 %t117
  %t119 = load i32, ptr %t118, align 4
  %t120 = mul nsw i32 %t119, 31
  %t121 = add nsw i32 %t111, %t120
  %t122 = load i32, ptr @"static.48.0", align 4
  %t123 = mul nsw i32 %t122, 37
  %t124 = add nsw i32 %t121, %t123
  %t125 = sext i32 1 to i64
  %t126 = mul i64 %t125, 4
  %t127 = getelementptr inbounds i8, ptr @"static.49.1", i64 %t126
  %t128 = load i32, ptr %t127, align 4
  %t129 = mul nsw i32 %t128, 41
  %t130 = add nsw i32 %t124, %t129
  %t131 = call ptr @llvm.threadlocal.address.p0(ptr @"static.50.2")
  %t132 = load i32, ptr %t131, align 4
  %t133 = mul nsw i32 %t132, 43
  %t134 = add nsw i32 %t130, %t133
  store i32 %t134, ptr %v51, align 4
  %t135 = load ptr, ptr %v43, align 8
  %t136 = icmp ne ptr %t135, null
  br i1 %t136, label %L10, label %L11
L10:
  call void @"??_V@YAXPEAX@Z"(ptr %t135)
  br label %L11
L11:
  %t137 = load i32, ptr %v51, align 4
  ret i32 %t137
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

