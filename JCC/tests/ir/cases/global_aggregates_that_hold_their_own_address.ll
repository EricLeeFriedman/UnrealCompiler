target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?made@@3UNode@@A", i8 0, i64 48, i1 false)
  store i32 3, ptr @"?made@@3UNode@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 8
  store ptr @"?made@@3UNode@@A", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 16
  store ptr @"?made@@3UNode@@A", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 40
  %t3 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 24
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store ptr %t6, ptr %t2, align 8
  ret void
}

@"?made@@3UNode@@A" = dso_local global [48 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?listed@@3UNode@@A", i8 0, i64 48, i1 false)
  store i32 5, ptr @"?listed@@3UNode@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 8
  store ptr @"?listed@@3UNode@@A", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 16
  store ptr @"?listed@@3UNode@@A", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 40
  %t3 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 24
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store ptr %t6, ptr %t2, align 8
  ret void
}

@"?listed@@3UNode@@A" = dso_local global [48 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?either@@3TEither@@A", i8 0, i64 8, i1 false)
  store ptr @"?either@@3TEither@@A", ptr @"?either@@3TEither@@A", align 8
  ret void
}

@"?either@@3TEither@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?outer@@3PAUOuter@@A", i8 0, i64 112, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?outer@@3PAUOuter@@A", i8 0, i64 56, i1 false)
  store i32 1, ptr @"?outer@@3PAUOuter@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t0, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr %t0, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  %t4 = getelementptr inbounds i8, ptr %t0, i64 24
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store ptr %t7, ptr %t3, align 8
  %t8 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 56
  call void @llvm.memset.p0.i64(ptr align 8 %t8, i8 0, i64 56, i1 false)
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 3, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store ptr %t9, ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t9, i64 16
  store ptr %t9, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 40
  %t13 = getelementptr inbounds i8, ptr %t9, i64 24
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  store ptr %t16, ptr %t12, align 8
  ret void
}

@"?outer@@3PAUOuter@@A" = dso_local global [112 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [48 x i8], align 8
  %v33 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.31.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.31.0.guard")
  %t4 = load atomic i32, ptr @"static.31.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v31 = getelementptr inbounds i8, ptr @"static.31.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 48, i1 false)
  store i32 7, ptr %v31, align 4
  %t6 = getelementptr inbounds i8, ptr %v31, i64 8
  store ptr %v31, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr %v31, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v31, i64 40
  %t9 = getelementptr inbounds i8, ptr %v31, i64 24
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store ptr %t12, ptr %t8, align 8
  call void @_Init_thread_footer(ptr @"static.31.0.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 48, i1 false)
  store i32 3, ptr %v32, align 4
  %t13 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %v32, ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %v32, i64 16
  store ptr %v32, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %v32, i64 40
  %t16 = getelementptr inbounds i8, ptr %v32, i64 24
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  store ptr %t19, ptr %t15, align 8
  %t20 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = icmp eq ptr %t21, @"?made@@3UNode@@A"
  %t23 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 16
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp eq ptr %t24, @"?made@@3UNode@@A"
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 2
  %t28 = zext i1 %t22 to i32
  %t29 = add nsw i32 %t28, %t27
  %t30 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 40
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 24
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = icmp eq ptr %t31, %t35
  %t37 = zext i1 %t36 to i32
  %t38 = mul nsw i32 %t37, 4
  %t39 = add nsw i32 %t29, %t38
  store i32 %t39, ptr %v33, align 4
  %t40 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 8
  %t41 = load ptr, ptr %t40, align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 10
  %t44 = load ptr, ptr @"?either@@3TEither@@A", align 8
  %t45 = icmp eq ptr %t44, @"?either@@3TEither@@A"
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 %t46, 100
  %t48 = add nsw i32 %t43, %t47
  %t49 = load i32, ptr %v33, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v33, align 4
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 56
  %t53 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t52
  %t54 = getelementptr inbounds i8, ptr %t53, i64 8
  %t55 = getelementptr inbounds i8, ptr %t54, i64 8
  %t56 = load ptr, ptr %t55, align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 56
  %t59 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t58
  %t60 = getelementptr inbounds i8, ptr %t59, i64 8
  %t61 = icmp eq ptr %t56, %t60
  %t62 = zext i1 %t61 to i32
  %t63 = mul nsw i32 %t62, 200
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 56
  %t66 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t65
  %t67 = getelementptr inbounds i8, ptr %t66, i64 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 16
  %t69 = load ptr, ptr %t68, align 8
  %t70 = sext i32 1 to i64
  %t71 = mul i64 %t70, 56
  %t72 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t71
  %t73 = getelementptr inbounds i8, ptr %t72, i64 8
  %t74 = icmp eq ptr %t69, %t73
  %t75 = zext i1 %t74 to i32
  %t76 = mul nsw i32 %t75, 400
  %t77 = add nsw i32 %t63, %t76
  %t78 = load i32, ptr %v33, align 4
  %t79 = add nsw i32 %t78, %t77
  store i32 %t79, ptr %v33, align 4
  %t80 = getelementptr inbounds i8, ptr @"static.31.0", i64 8
  %t81 = load ptr, ptr %t80, align 8
  %t82 = load i32, ptr %t81, align 4
  %t83 = mul nsw i32 %t82, 1000
  %t84 = getelementptr inbounds i8, ptr @"static.31.0", i64 16
  %t85 = load ptr, ptr %t84, align 8
  %t86 = icmp eq ptr %t85, @"static.31.0"
  %t87 = zext i1 %t86 to i32
  %t88 = mul nsw i32 %t87, 10000
  %t89 = add nsw i32 %t83, %t88
  %t90 = getelementptr inbounds i8, ptr %v32, i64 8
  %t91 = load ptr, ptr %t90, align 8
  %t92 = icmp eq ptr %t91, %v32
  %t93 = zext i1 %t92 to i32
  %t94 = mul nsw i32 %t93, 20000
  %t95 = add nsw i32 %t89, %t94
  %t96 = load i32, ptr %v33, align 4
  %t97 = add nsw i32 %t96, %t95
  store i32 %t97, ptr %v33, align 4
  %t98 = load i32, ptr %v33, align 4
  ret i32 %t98
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.31.0" = internal global [48 x i8] zeroinitializer, align 8

@"static.31.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

