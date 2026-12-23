target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?global@@3HA" = dso_local global i32 3, align 32

@"?shared@@3HA" = dso_local global i32 2, align 4

@"?pick@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.23.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.23.0", align 4
  %t2 = load i32, ptr @"static.23.0", align 4
  ret i32 %t2
}

define dso_local i32 @"?each@@YAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.25.1")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.25.1")
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i8 %a1, ptr %a2) {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i8, align 1
  %v21 = alloca ptr, align 8
  store i32 %a0, ptr %v19, align 4
  store i8 %a1, ptr %v20, align 1
  store ptr %a2, ptr %v21, align 8
  %t0 = sext i32 100 to i64
  %t1 = mul i64 4, %t0
  %t2 = sext i32 10 to i64
  %t3 = mul i64 1, %t2
  %t4 = add i64 %t1, %t3
  %t5 = add i64 %t4, 8
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca double, align 32
  %v28 = alloca i32, align 4
  %v29 = alloca i8, align 8
  %v30 = alloca [2 x i8], align 1
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca [2 x i8], align 1
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [2 x i8], align 1
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v40 = alloca i8, align 1
  store double 0x3FF8000000000000, ptr %v27, align 8
  store i32 1, ptr %v28, align 4
  store i8 99, ptr %v29, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 2, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v30, align 1
  %t1 = getelementptr inbounds i8, ptr %v30, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  store ptr %v30, ptr %v31, align 8
  %t3 = getelementptr inbounds i8, ptr %v30, i64 1
  store ptr %t3, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v33, i8 0, i64 2, i1 false)
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %v33, align 1
  %t5 = getelementptr inbounds i8, ptr %v33, i64 1
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  store ptr %v33, ptr %v34, align 8
  %t7 = getelementptr inbounds i8, ptr %v33, i64 1
  store ptr %t7, ptr %v35, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v36, i8 0, i64 2, i1 false)
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v36, align 1
  %t9 = getelementptr inbounds i8, ptr %v36, i64 1
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  store ptr %v36, ptr %v37, align 8
  %t11 = getelementptr inbounds i8, ptr %v36, i64 1
  store ptr %t11, ptr %v38, align 8
  store i32 6, ptr %v39, align 4
  %t12 = ptrtoint ptr %v27 to i64
  %t13 = sext i32 32 to i64
  %t14 = urem i64 %t12, %t13
  %t15 = sext i32 0 to i64
  %t16 = icmp eq i64 %t14, %t15
  br i1 %t16, label %L1, label %L2
L1:
  %t17 = ptrtoint ptr @"?global@@3HA" to i64
  %t18 = sext i32 32 to i64
  %t19 = urem i64 %t17, %t18
  %t20 = sext i32 0 to i64
  %t21 = icmp eq i64 %t19, %t20
  br label %L2
L2:
  %t22 = phi i1 [ false, %L0 ], [ %t21, %L1 ]
  %t23 = zext i1 %t22 to i8
  store i8 %t23, ptr %v40, align 1
  %t24 = call i32 @"?next@@YAHXZ"()
  %t25 = call i32 @"?each@@YAHXZ"()
  %t26 = sext i32 2 to i64
  %t27 = mul i64 4, %t26
  %t28 = add i64 8, %t27
  %t29 = sext i32 3 to i64
  %t30 = mul i64 1, %t29
  %t31 = add i64 %t28, %t30
  %t32 = trunc i64 %t31 to i32
  %t33 = load ptr, ptr %v31, align 8
  %t34 = load i8, ptr %t33, align 1
  %t35 = trunc i8 %t34 to i1
  %t36 = zext i1 %t35 to i32
  %t37 = mul nsw i32 %t36, 10
  %t38 = add nsw i32 %t32, %t37
  %t39 = load ptr, ptr %v32, align 8
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i1
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 20
  %t44 = add nsw i32 %t38, %t43
  %t45 = load ptr, ptr %v34, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i32
  %t49 = mul nsw i32 %t48, 30
  %t50 = add nsw i32 %t44, %t49
  %t51 = load ptr, ptr %v35, align 8
  %t52 = load i8, ptr %t51, align 1
  %t53 = trunc i8 %t52 to i1
  %t54 = zext i1 %t53 to i32
  %t55 = mul nsw i32 %t54, 40
  %t56 = add nsw i32 %t50, %t55
  %t57 = load ptr, ptr %v37, align 8
  %t58 = load i8, ptr %t57, align 1
  %t59 = trunc i8 %t58 to i1
  %t60 = zext i1 %t59 to i32
  %t61 = mul nsw i32 %t60, 70
  %t62 = add nsw i32 %t56, %t61
  %t63 = load ptr, ptr %v38, align 8
  %t64 = load i8, ptr %t63, align 1
  %t65 = trunc i8 %t64 to i1
  %t66 = zext i1 %t65 to i32
  %t67 = mul nsw i32 %t66, 80
  %t68 = add nsw i32 %t62, %t67
  %t69 = load i8, ptr %v40, align 1
  %t70 = trunc i8 %t69 to i1
  %t71 = zext i1 %t70 to i32
  %t72 = mul nsw i32 %t71, 1000
  %t73 = add nsw i32 %t68, %t72
  store double 0x4000000000000000, ptr %m0, align 8
  %t74 = call i32 @"lambda.1"(ptr @"?pick@@3V<lambda_1>@0?A0x74C3D617@@A", i32 1, i8 97, ptr %m0)
  %t75 = mul nsw i32 %t74, 7
  %t76 = add nsw i32 %t73, %t75
  %t77 = call i32 @"?next@@YAHXZ"()
  %t78 = add nsw i32 %t76, %t77
  %t79 = call i32 @"?each@@YAHXZ"()
  %t80 = add nsw i32 %t78, %t79
  %t81 = load i32, ptr @"?global@@3HA", align 4
  %t82 = add nsw i32 %t80, %t81
  %t83 = trunc i64 4 to i32
  %t84 = add nsw i32 %t82, %t83
  %t85 = load i32, ptr @"?shared@@3HA", align 4
  %t86 = add nsw i32 %t84, %t85
  %t87 = load i32, ptr %v39, align 4
  %t88 = add nsw i32 %t86, %t87
  ret i32 %t88
}

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.23.0" = internal global i32 5, align 16

@"static.25.1" = internal thread_local global i32 7, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

