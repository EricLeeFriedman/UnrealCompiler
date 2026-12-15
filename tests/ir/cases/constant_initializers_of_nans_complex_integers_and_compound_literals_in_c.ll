target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@.compoundliteral.0 = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.compoundliteral.1 = internal global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"pair" = dso_local global <{ ptr, ptr }> <{ ptr @.compoundliteral.0, ptr @.compoundliteral.1 }>, align 8

@.compoundliteral.2 = internal global [12 x i8] c"\05\00\00\00\06\00\00\00\07\00\00\00", align 4

@"numbers" = dso_local global <{ ptr }> <{ ptr @.compoundliteral.2 }>, align 8

@"payload_nan" = dso_local global [8 x i8] c"\01\00\00\00\00\00\F8\7F", align 8

@"infinity" = dso_local global [8 x i8] c"\00\00\00\00\00\00\F0\7F", align 8

@"complex_short" = dso_local global [4 x i8] c"d\00\C8\00", align 2

@"cut" = dso_local global [6 x i8] c"123xyz", align 1

@"changing" = dso_local global i32 0, align 4

@"chosen" = dso_local global i32 3, align 4

define dso_local i32 @"run"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i64, align 8
  %v30 = alloca { i32, i32 }, align 4
  store i32 0, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr @"pair", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 4
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr @"pair", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 1
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  %t9 = load i32, ptr %v28, align 4
  %t10 = zext i1 %t8 to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v28, align 4
  %t12 = load ptr, ptr @"numbers", align 8
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 7
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 2
  %t20 = load i32, ptr %v28, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v28, align 4
  %t22 = sext i32 0 to i64
  store i64 %t22, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %v29, ptr @"payload_nan", i64 8, i1 false)
  %t23 = load i64, ptr %v29, align 8
  %t24 = icmp eq i64 %t23, 9221120237041090561
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 4
  %t27 = load i32, ptr %v28, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v28, align 4
  %t29 = load double, ptr @"infinity", align 8
  %t30 = fcmp ogt double %t29, 0x7FE1CCF385EBC8A0
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 8
  %t33 = load i32, ptr %v28, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v28, align 4
  %t35 = getelementptr inbounds { i16, i16 }, ptr @"complex_short", i32 0, i32 0
  %t36 = load i16, ptr %t35, align 2
  %t37 = zext i16 %t36 to i32
  %t38 = icmp eq i32 %t37, 100
  br i1 %t38, label %L3, label %L4
L3:
  %t39 = getelementptr inbounds { i16, i16 }, ptr @"complex_short", i32 0, i32 1
  %t40 = load i16, ptr %t39, align 2
  %t41 = zext i16 %t40 to i32
  %t42 = icmp eq i32 %t41, 200
  br label %L4
L4:
  %t43 = phi i1 [ false, %L2 ], [ %t42, %L3 ]
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 16
  %t46 = load i32, ptr %v28, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v28, align 4
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 3
  %t50 = getelementptr inbounds i8, ptr @"cut", i64 %t49
  %t51 = sext i32 2 to i64
  %t52 = getelementptr inbounds i8, ptr %t50, i64 %t51
  %t53 = load i8, ptr %t52, align 1
  %t54 = sext i8 %t53 to i32
  %t55 = icmp eq i32 %t54, 51
  br i1 %t55, label %L5, label %L6
L5:
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 3
  %t58 = getelementptr inbounds i8, ptr @"cut", i64 %t57
  %t59 = sext i32 0 to i64
  %t60 = getelementptr inbounds i8, ptr %t58, i64 %t59
  %t61 = load i8, ptr %t60, align 1
  %t62 = sext i8 %t61 to i32
  %t63 = icmp eq i32 %t62, 120
  br label %L6
L6:
  %t64 = phi i1 [ false, %L4 ], [ %t63, %L5 ]
  %t65 = zext i1 %t64 to i32
  %t66 = mul nsw i32 %t65, 32
  %t67 = load i32, ptr %v28, align 4
  %t68 = add nsw i32 %t67, %t66
  store i32 %t68, ptr %v28, align 4
  %t69 = load i32, ptr @"chosen", align 4
  %t70 = icmp eq i32 %t69, 3
  br i1 %t70, label %L7, label %L8
L7:
  %t71 = icmp eq i32 5, 5
  br label %L8
L8:
  %t72 = phi i1 [ false, %L6 ], [ %t71, %L7 ]
  %t73 = zext i1 %t72 to i32
  %t74 = mul nsw i32 %t73, 64
  %t75 = load i32, ptr %v28, align 4
  %t76 = add nsw i32 %t75, %t74
  store i32 %t76, ptr %v28, align 4
  %t77 = insertvalue { i32, i32 } poison, i32 0, 0
  %t78 = insertvalue { i32, i32 } %t77, i32 7, 1
  store { i32, i32 } %t78, ptr %v30, align 4
  %t79 = getelementptr inbounds { i32, i32 }, ptr %v30, i32 0, i32 1
  %t80 = load i32, ptr %t79, align 4
  %t81 = icmp eq i32 %t80, 7
  %t82 = zext i1 %t81 to i32
  %t83 = mul nsw i32 %t82, 128
  %t84 = load i32, ptr %v28, align 4
  %t85 = add nsw i32 %t84, %t83
  store i32 %t85, ptr %v28, align 4
  %t86 = load i32, ptr %v28, align 4
  ret i32 %t86
}

@.str.0 = private unnamed_addr constant [5 x i8] c"1234\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

