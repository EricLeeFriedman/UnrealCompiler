target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"s" = dso_local global [4 x i8] c"\00\00\00\00", align 4

@"ctor_ran" = internal global i32 0, align 4

define internal void @"ctor"() {
L0:
  store i32 1, ptr @"ctor_ran", align 4
  ret void
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca [12 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca double, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 12, i1 false)
  store i32 1, ptr %v56, align 4
  %t0 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v56, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 2
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v57, align 4
  store i32 7, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %m0, align 8
  %t5 = load i64, ptr %m0, align 8
  %t6 = call i32 @"takes_any"(i64 %t5)
  %t7 = icmp eq i32 %t6, 7
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i32, ptr %v57, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v57, align 4
  %t12 = call i32 @"elvis"(i32 0, i32 5)
  %t13 = icmp eq i32 %t12, 5
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = call i32 @"elvis"(i32 3, i32 5)
  %t15 = icmp eq i32 %t14, 3
  br label %L2
L2:
  %t16 = phi i1 [ false, %L0 ], [ %t15, %L1 ]
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 4
  %t19 = load i32, ptr %v57, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v57, align 4
  %t21 = sext i32 5 to i64
  %t22 = icmp eq i64 5, %t21
  br i1 %t22, label %L3, label %L4
L3:
  %t23 = sext i32 5 to i64
  %t24 = icmp eq i64 5, %t23
  br label %L4
L4:
  %t25 = phi i1 [ false, %L2 ], [ %t24, %L3 ]
  br i1 %t25, label %L5, label %L6
L5:
  %t26 = sext i32 6 to i64
  %t27 = icmp eq i64 6, %t26
  br label %L6
L6:
  %t28 = phi i1 [ false, %L4 ], [ %t27, %L5 ]
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 8
  %t31 = load i32, ptr %v57, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v57, align 4
  %t33 = sext i32 4 to i64
  %t34 = icmp eq i64 4, %t33
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 16
  %t37 = load i32, ptr %v57, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v57, align 4
  %t39 = icmp eq ptr @"never_defined", null
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 32
  %t42 = load i32, ptr %v57, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v57, align 4
  %t44 = load i32, ptr @"ctor_ran", align 4
  %t45 = mul nsw i32 %t44, 64
  %t46 = load i32, ptr %v57, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v57, align 4
  %t48 = call i32 @"vla_rows"(i32 3, ptr null)
  %t49 = icmp eq i32 %t48, 24
  %t50 = zext i1 %t49 to i32
  %t51 = mul nsw i32 %t50, 128
  %t52 = load i32, ptr %v57, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v57, align 4
  store double 0x7FF8000000000001, ptr %v59, align 8
  %t54 = load double, ptr %v59, align 8
  %t55 = fcmp uno double %t54, %t54
  %t56 = zext i1 %t55 to i32
  %t57 = icmp ne i32 %t56, 0
  br i1 %t57, label %L7, label %L8
L7:
  %t58 = load double, ptr %v59, align 8
  %t59 = call i1 @llvm.is.fpclass.f64(double %t58, i32 1)
  %t60 = zext i1 %t59 to i32
  %t61 = icmp ne i32 %t60, 0
  %t62 = xor i1 %t61, true
  br label %L8
L8:
  %t63 = phi i1 [ false, %L6 ], [ %t62, %L7 ]
  br i1 %t63, label %L9, label %L10
L9:
  %t64 = call i1 @llvm.is.fpclass.f64(double 0x7FF0000000000001, i32 1)
  %t65 = zext i1 %t64 to i32
  %t66 = icmp ne i32 %t65, 0
  br label %L10
L10:
  %t67 = phi i1 [ false, %L8 ], [ %t66, %L9 ]
  %t68 = zext i1 %t67 to i32
  %t69 = mul nsw i32 %t68, 256
  %t70 = load i32, ptr %v57, align 4
  %t71 = add nsw i32 %t70, %t69
  store i32 %t71, ptr %v57, align 4
  %t72 = load i32, ptr %v57, align 4
  ret i32 %t72
}

define internal i32 @"takes_any"(i64 %a0) {
L0:
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"elvis"(i32 %a0, i32 %a1) {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load i32, ptr %v49, align 4
  br label %L2
L2:
  %t3 = phi i32 [ %t0, %L0 ], [ %t2, %L1 ]
  ret i32 %t3
}

define internal i32 @"vla_rows"(i32 %a0, ptr %a1) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store i32 %a0, ptr %v51, align 4
  store ptr %a1, ptr %v52, align 8
  %t0 = load i32, ptr %v51, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = load i32, ptr %v51, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = load ptr, ptr %v52, align 8
  %t5 = mul i64 %t1, 4
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, %t5
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store ptr %t8, ptr %v54, align 8
  %t9 = load ptr, ptr %v54, align 8
  %t10 = load ptr, ptr %v52, align 8
  %t11 = ptrtoint ptr %t9 to i64
  %t12 = ptrtoint ptr %t10 to i64
  %t13 = sub i64 %t11, %t12
  %t14 = trunc i64 %t13 to i32
  ret i32 %t14
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"ctor", ptr null }]

declare i1 @llvm.is.fpclass.f64(double, i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare extern_weak i32 @"never_defined"()

