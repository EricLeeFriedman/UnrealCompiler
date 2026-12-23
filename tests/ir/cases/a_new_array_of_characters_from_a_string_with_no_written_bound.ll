target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?four@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %t0 = call i32 @"?four@@YAHXZ"()
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 1
  %t3 = icmp ult i64 %t1, 3
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 %t2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 @.str.0, i64 3, i1 false)
  store ptr %t5, ptr %v13, align 8
  %t6 = mul i64 4, 1
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t7, ptr align 1 @.str.1, i64 4, i1 false)
  store ptr %t7, ptr %v14, align 8
  %t8 = mul i64 2, 2
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t9, ptr align 2 @.str.2, i64 4, i1 false)
  store ptr %t9, ptr %v15, align 8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t11)
  call void @llvm.memset.p0.i64(ptr align 1 %t12, i8 0, i64 %t11, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t12, ptr align 1 @.str.3, i64 3, i1 false)
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t13, ptr align 1 @.str.4, i64 2, i1 false)
  store ptr %t12, ptr %v16, align 8
  %t14 = load ptr, ptr %v13, align 8
  %t15 = sext i32 0 to i64
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v13, align 8
  %t19 = sext i32 1 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t17 to i32
  %t23 = sext i8 %t21 to i32
  %t24 = add nsw i32 %t22, %t23
  %t25 = load ptr, ptr %v13, align 8
  %t26 = sext i32 3 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i32
  %t30 = add nsw i32 %t24, %t29
  %t31 = load ptr, ptr %v14, align 8
  %t32 = sext i32 0 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = add nsw i32 %t30, %t35
  %t37 = load ptr, ptr %v14, align 8
  %t38 = sext i32 2 to i64
  %t39 = getelementptr inbounds i8, ptr %t37, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = add nsw i32 %t36, %t41
  %t43 = load ptr, ptr %v14, align 8
  %t44 = sext i32 3 to i64
  %t45 = getelementptr inbounds i8, ptr %t43, i64 %t44
  %t46 = load i8, ptr %t45, align 1
  %t47 = sext i8 %t46 to i32
  %t48 = add nsw i32 %t42, %t47
  %t49 = load ptr, ptr %v15, align 8
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 2
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i16, ptr %t52, align 2
  %t54 = zext i16 %t53 to i32
  %t55 = add nsw i32 %t48, %t54
  %t56 = load ptr, ptr %v15, align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 2
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load i16, ptr %t59, align 2
  %t61 = zext i16 %t60 to i32
  %t62 = add nsw i32 %t55, %t61
  %t63 = load ptr, ptr %v16, align 8
  %t64 = sext i32 0 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %t63, i64 %t65
  %t67 = sext i32 0 to i64
  %t68 = getelementptr inbounds i8, ptr %t66, i64 %t67
  %t69 = load i8, ptr %t68, align 1
  %t70 = sext i8 %t69 to i32
  %t71 = add nsw i32 %t62, %t70
  %t72 = load ptr, ptr %v16, align 8
  %t73 = sext i32 0 to i64
  %t74 = mul i64 %t73, 4
  %t75 = getelementptr inbounds i8, ptr %t72, i64 %t74
  %t76 = sext i32 3 to i64
  %t77 = getelementptr inbounds i8, ptr %t75, i64 %t76
  %t78 = load i8, ptr %t77, align 1
  %t79 = sext i8 %t78 to i32
  %t80 = add nsw i32 %t71, %t79
  %t81 = load ptr, ptr %v16, align 8
  %t82 = sext i32 1 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr %t81, i64 %t83
  %t85 = sext i32 0 to i64
  %t86 = getelementptr inbounds i8, ptr %t84, i64 %t85
  %t87 = load i8, ptr %t86, align 1
  %t88 = sext i8 %t87 to i32
  %t89 = add nsw i32 %t80, %t88
  %t90 = load ptr, ptr %v16, align 8
  %t91 = sext i32 1 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr %t90, i64 %t92
  %t94 = sext i32 1 to i64
  %t95 = getelementptr inbounds i8, ptr %t93, i64 %t94
  %t96 = load i8, ptr %t95, align 1
  %t97 = sext i8 %t96 to i32
  %t98 = add nsw i32 %t89, %t97
  store i32 %t98, ptr %v17, align 4
  %t99 = load ptr, ptr %v13, align 8
  %t100 = icmp ne ptr %t99, null
  br i1 %t100, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t99)
  br label %L2
L2:
  %t101 = load ptr, ptr %v14, align 8
  %t102 = icmp ne ptr %t101, null
  br i1 %t102, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t101)
  br label %L4
L4:
  %t103 = load ptr, ptr %v15, align 8
  %t104 = icmp ne ptr %t103, null
  br i1 %t104, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t103)
  br label %L6
L6:
  %t105 = load ptr, ptr %v16, align 8
  %t106 = icmp ne ptr %t105, null
  br i1 %t106, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t105)
  br label %L8
L8:
  %t107 = load i32, ptr %v17, align 4
  ret i32 %t107
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.2 = private unnamed_addr constant [2 x i16] [i16 105, i16 0], align 2

@.str.3 = private unnamed_addr constant [3 x i8] c"fg\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"h\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

