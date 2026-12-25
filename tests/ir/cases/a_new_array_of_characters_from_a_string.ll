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
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.0, i64 3, i1 false)
  store ptr %t1, ptr %v12, align 8
  %t2 = sext i32 4 to i64
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %t3, ptr %v13, align 8
  %t4 = sext i32 3 to i64
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 6)
  call void @llvm.memset.p0.i64(ptr align 2 %t5, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t5, ptr align 2 @.str.2, i64 6, i1 false)
  store ptr %t5, ptr %v14, align 8
  %t6 = sext i32 8 to i64
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t7, ptr align 1 @.str.3, i64 2, i1 false)
  store ptr %t7, ptr %v15, align 8
  %t8 = load ptr, ptr %v12, align 8
  %t9 = sext i32 0 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = load ptr, ptr %v12, align 8
  %t13 = sext i32 1 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t11 to i32
  %t17 = sext i8 %t15 to i32
  %t18 = add nsw i32 %t16, %t17
  %t19 = load ptr, ptr %v12, align 8
  %t20 = sext i32 2 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr %v12, align 8
  %t26 = sext i32 3 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i32
  %t30 = add nsw i32 %t24, %t29
  %t31 = load ptr, ptr %v13, align 8
  %t32 = sext i32 0 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = add nsw i32 %t30, %t35
  %t37 = load ptr, ptr %v13, align 8
  %t38 = sext i32 3 to i64
  %t39 = getelementptr inbounds i8, ptr %t37, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = add nsw i32 %t36, %t41
  %t43 = load ptr, ptr %v14, align 8
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 2
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i16, ptr %t46, align 2
  %t48 = zext i16 %t47 to i32
  %t49 = add nsw i32 %t42, %t48
  %t50 = load ptr, ptr %v14, align 8
  %t51 = sext i32 2 to i64
  %t52 = mul i64 %t51, 2
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i16, ptr %t53, align 2
  %t55 = zext i16 %t54 to i32
  %t56 = add nsw i32 %t49, %t55
  %t57 = load ptr, ptr %v15, align 8
  %t58 = sext i32 0 to i64
  %t59 = getelementptr inbounds i8, ptr %t57, i64 %t58
  %t60 = load i8, ptr %t59, align 1
  %t61 = zext i8 %t60 to i32
  %t62 = add nsw i32 %t56, %t61
  %t63 = load ptr, ptr %v15, align 8
  %t64 = sext i32 1 to i64
  %t65 = getelementptr inbounds i8, ptr %t63, i64 %t64
  %t66 = load i8, ptr %t65, align 1
  %t67 = zext i8 %t66 to i32
  %t68 = add nsw i32 %t62, %t67
  %t69 = load ptr, ptr %v15, align 8
  %t70 = sext i32 7 to i64
  %t71 = getelementptr inbounds i8, ptr %t69, i64 %t70
  %t72 = load i8, ptr %t71, align 1
  %t73 = zext i8 %t72 to i32
  %t74 = add nsw i32 %t68, %t73
  store i32 %t74, ptr %v16, align 4
  %t75 = load ptr, ptr %v12, align 8
  %t76 = icmp ne ptr %t75, null
  br i1 %t76, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t75)
  br label %L2
L2:
  %t77 = load ptr, ptr %v13, align 8
  %t78 = icmp ne ptr %t77, null
  br i1 %t78, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t77)
  br label %L4
L4:
  %t79 = load ptr, ptr %v14, align 8
  %t80 = icmp ne ptr %t79, null
  br i1 %t80, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t79)
  br label %L6
L6:
  %t81 = load ptr, ptr %v15, align 8
  %t82 = icmp ne ptr %t81, null
  br i1 %t82, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t81)
  br label %L8
L8:
  %t83 = load i32, ptr %v16, align 4
  ret i32 %t83
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 101, i16 102, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i8] c"g\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

