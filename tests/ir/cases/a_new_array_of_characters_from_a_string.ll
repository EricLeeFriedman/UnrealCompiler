target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 1
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 %t1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 @.str.0, i64 3, i1 false)
  store ptr %t2, ptr %v12, align 8
  %t3 = sext i32 4 to i64
  %t4 = mul i64 %t3, 1
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 %t4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %t5, ptr %v13, align 8
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 2
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 %t7, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t8, ptr align 2 @.str.2, i64 6, i1 false)
  store ptr %t8, ptr %v14, align 8
  %t9 = sext i32 8 to i64
  %t10 = mul i64 %t9, 1
  %t11 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t10)
  call void @llvm.memset.p0.i64(ptr align 1 %t11, i8 0, i64 %t10, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t11, ptr align 1 @.str.3, i64 2, i1 false)
  store ptr %t11, ptr %v15, align 8
  %t12 = load ptr, ptr %v12, align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = load ptr, ptr %v12, align 8
  %t17 = sext i32 1 to i64
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t15 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = add nsw i32 %t20, %t21
  %t23 = load ptr, ptr %v12, align 8
  %t24 = sext i32 2 to i64
  %t25 = getelementptr inbounds i8, ptr %t23, i64 %t24
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = add nsw i32 %t22, %t27
  %t29 = load ptr, ptr %v12, align 8
  %t30 = sext i32 3 to i64
  %t31 = getelementptr inbounds i8, ptr %t29, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t28, %t33
  %t35 = load ptr, ptr %v13, align 8
  %t36 = sext i32 0 to i64
  %t37 = getelementptr inbounds i8, ptr %t35, i64 %t36
  %t38 = load i8, ptr %t37, align 1
  %t39 = sext i8 %t38 to i32
  %t40 = add nsw i32 %t34, %t39
  %t41 = load ptr, ptr %v13, align 8
  %t42 = sext i32 3 to i64
  %t43 = getelementptr inbounds i8, ptr %t41, i64 %t42
  %t44 = load i8, ptr %t43, align 1
  %t45 = sext i8 %t44 to i32
  %t46 = add nsw i32 %t40, %t45
  %t47 = load ptr, ptr %v14, align 8
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 2
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load i16, ptr %t50, align 2
  %t52 = zext i16 %t51 to i32
  %t53 = add nsw i32 %t46, %t52
  %t54 = load ptr, ptr %v14, align 8
  %t55 = sext i32 2 to i64
  %t56 = mul i64 %t55, 2
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = load i16, ptr %t57, align 2
  %t59 = zext i16 %t58 to i32
  %t60 = add nsw i32 %t53, %t59
  %t61 = load ptr, ptr %v15, align 8
  %t62 = sext i32 0 to i64
  %t63 = getelementptr inbounds i8, ptr %t61, i64 %t62
  %t64 = load i8, ptr %t63, align 1
  %t65 = zext i8 %t64 to i32
  %t66 = add nsw i32 %t60, %t65
  %t67 = load ptr, ptr %v15, align 8
  %t68 = sext i32 1 to i64
  %t69 = getelementptr inbounds i8, ptr %t67, i64 %t68
  %t70 = load i8, ptr %t69, align 1
  %t71 = zext i8 %t70 to i32
  %t72 = add nsw i32 %t66, %t71
  %t73 = load ptr, ptr %v15, align 8
  %t74 = sext i32 7 to i64
  %t75 = getelementptr inbounds i8, ptr %t73, i64 %t74
  %t76 = load i8, ptr %t75, align 1
  %t77 = zext i8 %t76 to i32
  %t78 = add nsw i32 %t72, %t77
  store i32 %t78, ptr %v16, align 4
  %t79 = load ptr, ptr %v12, align 8
  %t80 = icmp ne ptr %t79, null
  br i1 %t80, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t79)
  br label %L2
L2:
  %t81 = load ptr, ptr %v13, align 8
  %t82 = icmp ne ptr %t81, null
  br i1 %t82, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t81)
  br label %L4
L4:
  %t83 = load ptr, ptr %v14, align 8
  %t84 = icmp ne ptr %t83, null
  br i1 %t84, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t83)
  br label %L6
L6:
  %t85 = load ptr, ptr %v15, align 8
  %t86 = icmp ne ptr %t85, null
  br i1 %t86, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t85)
  br label %L8
L8:
  %t87 = load i32, ptr %v16, align 4
  ret i32 %t87
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 101, i16 102, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i8] c"g\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

