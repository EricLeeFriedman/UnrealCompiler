target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"order" = internal global i32 0, align 4

@"from" = internal global [8 x i8] c"abcdefg\00", align 1

@"to" = internal global [8 x i8] zeroinitializer, align 1

@"held" = internal global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  store i32 0, ptr %v55, align 4
  %t0 = call i32 @"number"(i32 3, i32 3)
  %t1 = call i32 @"number"(i32 2, i32 2)
  %t2 = call i32 @"number"(i32 1, i32 1)
  %t3 = call i32 @"three"(i32 %t2, i32 %t1, i32 %t0)
  %t4 = icmp eq i32 %t3, 123
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call i32 @"is"(i32 321)
  %t6 = icmp ne i32 %t5, 0
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  %t8 = load i32, ptr %v54, align 4
  %t9 = zext i1 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v54, align 4
  %t11 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t12 = call ptr @"a_pointer"(i32 2, ptr @"from")
  %t13 = call i32 @"number"(i32 3, i32 8)
  %t14 = sext i32 %t13 to i64
  %t15 = call ptr @"memcpy"(ptr %t11, ptr %t12, i64 %t14)
  %t16 = call i32 @"is"(i32 123)
  %t17 = load i32, ptr %v54, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v54, align 4
  %t19 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t20 = call ptr @"a_pointer"(i32 2, ptr @"from")
  %t21 = call i32 @"number"(i32 3, i32 8)
  %t22 = sext i32 %t21 to i64
  %t23 = call ptr @"memmove"(ptr %t19, ptr %t20, i64 %t22)
  %t24 = call i32 @"is"(i32 123)
  %t25 = load i32, ptr %v54, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v54, align 4
  %t27 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t28 = call i32 @"number"(i32 2, i32 0)
  %t29 = call i32 @"number"(i32 3, i32 4)
  %t30 = sext i32 %t29 to i64
  %t31 = call ptr @"memset"(ptr %t27, i32 %t28, i64 %t30)
  %t32 = call i32 @"is"(i32 123)
  %t33 = load i32, ptr %v54, align 4
  %t34 = add nsw i32 %t33, %t32
  store i32 %t34, ptr %v54, align 4
  %t35 = call i32 @"number"(i32 1, i32 3)
  %t36 = sitofp i32 %t35 to double
  %t37 = call i32 @"number"(i32 2, i32 4)
  %t38 = sitofp i32 %t37 to double
  %t39 = call double @"fmax"(double %t36, double %t38)
  %t40 = fptosi double %t39 to i32
  %t41 = icmp eq i32 %t40, 4
  br i1 %t41, label %L3, label %L4
L3:
  %t42 = call i32 @"is"(i32 12)
  %t43 = icmp ne i32 %t42, 0
  br label %L4
L4:
  %t44 = phi i1 [ false, %L2 ], [ %t43, %L3 ]
  %t45 = load i32, ptr %v54, align 4
  %t46 = zext i1 %t44 to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v54, align 4
  %t48 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t49 = call ptr @"a_pointer"(i32 2, ptr @"from")
  %t50 = call i32 @"number"(i32 3, i32 8)
  %t51 = sext i32 %t50 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %t48, ptr %t49, i64 %t51, i1 false)
  %t52 = call i32 @"is"(i32 123)
  %t53 = load i32, ptr %v54, align 4
  %t54 = add nsw i32 %t53, %t52
  store i32 %t54, ptr %v54, align 4
  %t55 = call ptr @"a_long"(i32 1)
  %t56 = call i32 @"number"(i32 3, i32 0)
  %t57 = call i32 @"number"(i32 2, i32 5)
  %t58 = cmpxchg volatile ptr %t55, i32 %t56, i32 %t57 seq_cst seq_cst, align 4
  %t59 = extractvalue { i32, i1 } %t58, 0
  %t60 = icmp eq i32 %t59, 0
  br i1 %t60, label %L5, label %L6
L5:
  %t61 = call i32 @"is"(i32 132)
  %t62 = icmp ne i32 %t61, 0
  br label %L6
L6:
  %t63 = phi i1 [ false, %L4 ], [ %t62, %L5 ]
  br i1 %t63, label %L7, label %L8
L7:
  %t64 = load i32, ptr @"held", align 4
  %t65 = icmp eq i32 %t64, 5
  br label %L8
L8:
  %t66 = phi i1 [ false, %L6 ], [ %t65, %L7 ]
  %t67 = load i32, ptr %v54, align 4
  %t68 = zext i1 %t66 to i32
  %t69 = add nsw i32 %t67, %t68
  store i32 %t69, ptr %v54, align 4
  %t70 = call i32 @"number"(i32 3, i32 8)
  %t71 = sext i32 %t70 to i64
  %t72 = call ptr @"a_pointer"(i32 2, ptr @"from")
  %t73 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t74 = call i32 @"memcmp"(ptr %t73, ptr %t72, i64 %t71)
  %t75 = icmp eq i32 %t74, 0
  br i1 %t75, label %L9, label %L10
L9:
  %t76 = call i32 @"is"(i32 321)
  %t77 = icmp ne i32 %t76, 0
  br label %L10
L10:
  %t78 = phi i1 [ false, %L8 ], [ %t77, %L9 ]
  %t79 = load i32, ptr %v54, align 4
  %t80 = zext i1 %t78 to i32
  %t81 = add nsw i32 %t79, %t80
  store i32 %t81, ptr %v54, align 4
  %t82 = call i32 @"number"(i32 3, i32 8)
  %t83 = sext i32 %t82 to i64
  %t84 = call ptr @"a_pointer"(i32 2, ptr @"from")
  %t85 = call ptr @"a_pointer"(i32 1, ptr @"to")
  %t86 = call i32 @memcmp(ptr %t85, ptr %t84, i64 %t83)
  %t87 = icmp eq i32 %t86, 0
  br i1 %t87, label %L11, label %L12
L11:
  %t88 = call i32 @"is"(i32 321)
  %t89 = icmp ne i32 %t88, 0
  br label %L12
L12:
  %t90 = phi i1 [ false, %L10 ], [ %t89, %L11 ]
  %t91 = load i32, ptr %v54, align 4
  %t92 = zext i1 %t90 to i32
  %t93 = add nsw i32 %t91, %t92
  store i32 %t93, ptr %v54, align 4
  %t94 = load i32, ptr %v54, align 4
  %t95 = load i32, ptr %v55, align 4
  %t96 = add nsw i32 %t94, %t95
  ret i32 %t96
}

define internal i32 @"number"(i32 %a0, i32 %a1) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i32 %a1, ptr %v42, align 4
  %t0 = load i32, ptr @"order", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v41, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"order", align 4
  %t4 = load i32, ptr %v42, align 4
  ret i32 %t4
}

define internal i32 @"three"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  store i32 %a2, ptr %v48, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v47, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v48, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"is"(i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr @"order", align 4
  %t1 = load i32, ptr %v50, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v52, align 4
  store i32 0, ptr @"order", align 4
  %t4 = load i32, ptr %v52, align 4
  ret i32 %t4
}

define internal ptr @"a_pointer"(i32 %a0, ptr %a1) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v39, align 8
  %t0 = load i32, ptr @"order", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v38, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"order", align 4
  %t4 = load ptr, ptr %v39, align 8
  ret ptr %t4
}

define internal ptr @"a_long"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr @"order", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v44, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"order", align 4
  ret ptr @"held"
}

@.str.0 = private unnamed_addr constant [8 x i8] c"abcdefg\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local ptr @"memcpy"(ptr, ptr, i64)

declare dso_local ptr @"memmove"(ptr, ptr, i64)

declare dso_local ptr @"memset"(ptr, i32, i64)

declare dso_local double @"fmax"(double, double)

declare dso_local i32 @"memcmp"(ptr, ptr, i64)

