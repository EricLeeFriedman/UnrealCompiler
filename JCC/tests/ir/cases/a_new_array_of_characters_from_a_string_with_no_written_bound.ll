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
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 3, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 @.str.0, i64 3, i1 false)
  %t6 = sub i64 %t2, 3
  %t7 = getelementptr inbounds i8, ptr %t5, i64 3
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 %t6, i1 false)
  store ptr %t5, ptr %v13, align 8
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t8, ptr align 1 @.str.1, i64 4, i1 false)
  store ptr %t8, ptr %v14, align 8
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 2 %t9, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t9, ptr align 2 @.str.2, i64 4, i1 false)
  store ptr %t9, ptr %v15, align 8
  %t10 = sext i32 2 to i64
  %t11 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 1 %t11, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t11, ptr align 1 @.str.3, i64 3, i1 false)
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t12, ptr align 1 @.str.4, i64 2, i1 false)
  store ptr %t11, ptr %v16, align 8
  %t13 = load ptr, ptr %v13, align 8
  %t14 = sext i32 0 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = load ptr, ptr %v13, align 8
  %t18 = sext i32 1 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t16 to i32
  %t22 = sext i8 %t20 to i32
  %t23 = add nsw i32 %t21, %t22
  %t24 = load ptr, ptr %v13, align 8
  %t25 = sext i32 3 to i64
  %t26 = getelementptr inbounds i8, ptr %t24, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = add nsw i32 %t23, %t28
  %t30 = load ptr, ptr %v14, align 8
  %t31 = sext i32 0 to i64
  %t32 = getelementptr inbounds i8, ptr %t30, i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = sext i8 %t33 to i32
  %t35 = add nsw i32 %t29, %t34
  %t36 = load ptr, ptr %v14, align 8
  %t37 = sext i32 2 to i64
  %t38 = getelementptr inbounds i8, ptr %t36, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = sext i8 %t39 to i32
  %t41 = add nsw i32 %t35, %t40
  %t42 = load ptr, ptr %v14, align 8
  %t43 = sext i32 3 to i64
  %t44 = getelementptr inbounds i8, ptr %t42, i64 %t43
  %t45 = load i8, ptr %t44, align 1
  %t46 = sext i8 %t45 to i32
  %t47 = add nsw i32 %t41, %t46
  %t48 = load ptr, ptr %v15, align 8
  %t49 = sext i32 0 to i64
  %t50 = mul i64 %t49, 2
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load i16, ptr %t51, align 2
  %t53 = zext i16 %t52 to i32
  %t54 = add nsw i32 %t47, %t53
  %t55 = load ptr, ptr %v15, align 8
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 2
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i16, ptr %t58, align 2
  %t60 = zext i16 %t59 to i32
  %t61 = add nsw i32 %t54, %t60
  %t62 = load ptr, ptr %v16, align 8
  %t63 = sext i32 0 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %t62, i64 %t64
  %t66 = sext i32 0 to i64
  %t67 = getelementptr inbounds i8, ptr %t65, i64 %t66
  %t68 = load i8, ptr %t67, align 1
  %t69 = sext i8 %t68 to i32
  %t70 = add nsw i32 %t61, %t69
  %t71 = load ptr, ptr %v16, align 8
  %t72 = sext i32 0 to i64
  %t73 = mul i64 %t72, 4
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  %t75 = sext i32 3 to i64
  %t76 = getelementptr inbounds i8, ptr %t74, i64 %t75
  %t77 = load i8, ptr %t76, align 1
  %t78 = sext i8 %t77 to i32
  %t79 = add nsw i32 %t70, %t78
  %t80 = load ptr, ptr %v16, align 8
  %t81 = sext i32 1 to i64
  %t82 = mul i64 %t81, 4
  %t83 = getelementptr inbounds i8, ptr %t80, i64 %t82
  %t84 = sext i32 0 to i64
  %t85 = getelementptr inbounds i8, ptr %t83, i64 %t84
  %t86 = load i8, ptr %t85, align 1
  %t87 = sext i8 %t86 to i32
  %t88 = add nsw i32 %t79, %t87
  %t89 = load ptr, ptr %v16, align 8
  %t90 = sext i32 1 to i64
  %t91 = mul i64 %t90, 4
  %t92 = getelementptr inbounds i8, ptr %t89, i64 %t91
  %t93 = sext i32 1 to i64
  %t94 = getelementptr inbounds i8, ptr %t92, i64 %t93
  %t95 = load i8, ptr %t94, align 1
  %t96 = sext i8 %t95 to i32
  %t97 = add nsw i32 %t88, %t96
  store i32 %t97, ptr %v17, align 4
  %t98 = load ptr, ptr %v13, align 8
  %t99 = icmp ne ptr %t98, null
  br i1 %t99, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t98)
  br label %L2
L2:
  %t100 = load ptr, ptr %v14, align 8
  %t101 = icmp ne ptr %t100, null
  br i1 %t101, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t100)
  br label %L4
L4:
  %t102 = load ptr, ptr %v15, align 8
  %t103 = icmp ne ptr %t102, null
  br i1 %t103, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t102)
  br label %L6
L6:
  %t104 = load ptr, ptr %v16, align 8
  %t105 = icmp ne ptr %t104, null
  br i1 %t105, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t104)
  br label %L8
L8:
  %t106 = load i32, ptr %v17, align 4
  ret i32 %t106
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

