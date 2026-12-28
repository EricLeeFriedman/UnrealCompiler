target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca [7 x i16], align 2
  %v13 = alloca [7 x i16], align 2
  %v14 = alloca [2 x i16], align 2
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v12, ptr align 2 @.str.0, i64 14, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v13, ptr align 2 @.str.1, i64 14, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v14, i8 0, i64 4, i1 false)
  %t0 = trunc i32 65520 to i16
  store i16 %t0, ptr %v14, align 2
  %t1 = getelementptr inbounds i8, ptr %v14, i64 2
  %t2 = trunc i32 1 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = sext i32 3 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %v12, i64 %t4
  %t6 = sext i32 3 to i64
  br label %L1
L1:
  %t7 = phi ptr [ %v12, %L0 ], [ %t10, %L4 ]
  %t8 = phi ptr [ %t5, %L0 ], [ %t11, %L4 ]
  %t9 = phi i64 [ %t6, %L0 ], [ %t12, %L4 ]
  %t13 = icmp eq i64 %t9, 0
  br i1 %t13, label %L5, label %L2
L2:
  %t14 = load i16, ptr %t7, align 2
  %t15 = load i16, ptr %t8, align 2
  %t16 = icmp ugt i16 %t14, %t15
  br i1 %t16, label %L5, label %L3
L3:
  %t17 = icmp ult i16 %t14, %t15
  br i1 %t17, label %L5, label %L4
L4:
  %t10 = getelementptr inbounds i16, ptr %t7, i64 1
  %t11 = getelementptr inbounds i16, ptr %t8, i64 1
  %t12 = sub i64 %t9, 1
  br label %L1
L5:
  %t18 = phi i32 [ 0, %L1 ], [ 1, %L2 ], [ -1, %L3 ]
  store i32 %t18, ptr %v15, align 4
  %t19 = sext i32 6 to i64
  br label %L6
L6:
  %t20 = phi ptr [ %v12, %L5 ], [ %t23, %L9 ]
  %t21 = phi ptr [ %v13, %L5 ], [ %t24, %L9 ]
  %t22 = phi i64 [ %t19, %L5 ], [ %t25, %L9 ]
  %t26 = icmp eq i64 %t22, 0
  br i1 %t26, label %L10, label %L7
L7:
  %t27 = load i16, ptr %t20, align 2
  %t28 = load i16, ptr %t21, align 2
  %t29 = icmp ugt i16 %t27, %t28
  br i1 %t29, label %L10, label %L8
L8:
  %t30 = icmp ult i16 %t27, %t28
  br i1 %t30, label %L10, label %L9
L9:
  %t23 = getelementptr inbounds i16, ptr %t20, i64 1
  %t24 = getelementptr inbounds i16, ptr %t21, i64 1
  %t25 = sub i64 %t22, 1
  br label %L6
L10:
  %t31 = phi i32 [ 0, %L6 ], [ 1, %L7 ], [ -1, %L8 ]
  store i32 %t31, ptr %v16, align 4
  %t32 = sext i32 3 to i64
  br label %L11
L11:
  %t33 = phi ptr [ %v13, %L10 ], [ %t36, %L14 ]
  %t34 = phi ptr [ %v12, %L10 ], [ %t37, %L14 ]
  %t35 = phi i64 [ %t32, %L10 ], [ %t38, %L14 ]
  %t39 = icmp eq i64 %t35, 0
  br i1 %t39, label %L15, label %L12
L12:
  %t40 = load i16, ptr %t33, align 2
  %t41 = load i16, ptr %t34, align 2
  %t42 = icmp ugt i16 %t40, %t41
  br i1 %t42, label %L15, label %L13
L13:
  %t43 = icmp ult i16 %t40, %t41
  br i1 %t43, label %L15, label %L14
L14:
  %t36 = getelementptr inbounds i16, ptr %t33, i64 1
  %t37 = getelementptr inbounds i16, ptr %t34, i64 1
  %t38 = sub i64 %t35, 1
  br label %L11
L15:
  %t44 = phi i32 [ 0, %L11 ], [ 1, %L12 ], [ -1, %L13 ]
  store i32 %t44, ptr %v17, align 4
  %t45 = sext i32 1 to i64
  br label %L16
L16:
  %t46 = phi ptr [ %v14, %L15 ], [ %t49, %L19 ]
  %t47 = phi ptr [ %v12, %L15 ], [ %t50, %L19 ]
  %t48 = phi i64 [ %t45, %L15 ], [ %t51, %L19 ]
  %t52 = icmp eq i64 %t48, 0
  br i1 %t52, label %L20, label %L17
L17:
  %t53 = load i16, ptr %t46, align 2
  %t54 = load i16, ptr %t47, align 2
  %t55 = icmp ugt i16 %t53, %t54
  br i1 %t55, label %L20, label %L18
L18:
  %t56 = icmp ult i16 %t53, %t54
  br i1 %t56, label %L20, label %L19
L19:
  %t49 = getelementptr inbounds i16, ptr %t46, i64 1
  %t50 = getelementptr inbounds i16, ptr %t47, i64 1
  %t51 = sub i64 %t48, 1
  br label %L16
L20:
  %t57 = phi i32 [ 0, %L16 ], [ 1, %L17 ], [ -1, %L18 ]
  store i32 %t57, ptr %v18, align 4
  %t58 = sext i32 0 to i64
  br label %L21
L21:
  %t59 = phi ptr [ %v12, %L20 ], [ %t62, %L24 ]
  %t60 = phi ptr [ %v13, %L20 ], [ %t63, %L24 ]
  %t61 = phi i64 [ %t58, %L20 ], [ %t64, %L24 ]
  %t65 = icmp eq i64 %t61, 0
  br i1 %t65, label %L25, label %L22
L22:
  %t66 = load i16, ptr %t59, align 2
  %t67 = load i16, ptr %t60, align 2
  %t68 = icmp ugt i16 %t66, %t67
  br i1 %t68, label %L25, label %L23
L23:
  %t69 = icmp ult i16 %t66, %t67
  br i1 %t69, label %L25, label %L24
L24:
  %t62 = getelementptr inbounds i16, ptr %t59, i64 1
  %t63 = getelementptr inbounds i16, ptr %t60, i64 1
  %t64 = sub i64 %t61, 1
  br label %L21
L25:
  %t70 = phi i32 [ 0, %L21 ], [ 1, %L22 ], [ -1, %L23 ]
  store i32 %t70, ptr %v19, align 4
  %t71 = sext i32 2 to i64
  br label %L26
L26:
  %t72 = phi ptr [ %v12, %L25 ], [ %t75, %L29 ]
  %t73 = phi ptr [ %v13, %L25 ], [ %t76, %L29 ]
  %t74 = phi i64 [ %t71, %L25 ], [ %t77, %L29 ]
  %t78 = icmp eq i64 %t74, 0
  br i1 %t78, label %L30, label %L27
L27:
  %t79 = load i16, ptr %t72, align 2
  %t80 = load i16, ptr %t73, align 2
  %t81 = icmp ugt i16 %t79, %t80
  br i1 %t81, label %L30, label %L28
L28:
  %t82 = icmp ult i16 %t79, %t80
  br i1 %t82, label %L30, label %L29
L29:
  %t75 = getelementptr inbounds i16, ptr %t72, i64 1
  %t76 = getelementptr inbounds i16, ptr %t73, i64 1
  %t77 = sub i64 %t74, 1
  br label %L26
L30:
  %t83 = phi i32 [ 0, %L26 ], [ 1, %L27 ], [ -1, %L28 ]
  store i32 %t83, ptr %v20, align 4
  %t84 = load i32, ptr %v15, align 4
  %t85 = icmp eq i32 %t84, 0
  %t86 = load i32, ptr %v16, align 4
  %t87 = icmp slt i32 %t86, 0
  %t88 = zext i1 %t87 to i32
  %t89 = mul nsw i32 %t88, 2
  %t90 = zext i1 %t85 to i32
  %t91 = add nsw i32 %t90, %t89
  %t92 = load i32, ptr %v17, align 4
  %t93 = icmp sgt i32 %t92, 0
  %t94 = zext i1 %t93 to i32
  %t95 = mul nsw i32 %t94, 4
  %t96 = add nsw i32 %t91, %t95
  %t97 = load i32, ptr %v18, align 4
  %t98 = icmp sgt i32 %t97, 0
  %t99 = zext i1 %t98 to i32
  %t100 = mul nsw i32 %t99, 8
  %t101 = add nsw i32 %t96, %t100
  %t102 = load i32, ptr %v19, align 4
  %t103 = icmp eq i32 %t102, 0
  %t104 = zext i1 %t103 to i32
  %t105 = mul nsw i32 %t104, 16
  %t106 = add nsw i32 %t101, %t105
  %t107 = load i32, ptr %v20, align 4
  %t108 = icmp eq i32 %t107, 0
  %t109 = zext i1 %t108 to i32
  %t110 = mul nsw i32 %t109, 32
  %t111 = add nsw i32 %t106, %t110
  ret i32 %t111
}

@.str.0 = private unnamed_addr constant [7 x i16] [i16 97, i16 98, i16 99, i16 97, i16 98, i16 99, i16 0], align 2

@.str.1 = private unnamed_addr constant [7 x i16] [i16 97, i16 98, i16 100, i16 97, i16 98, i16 99, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

