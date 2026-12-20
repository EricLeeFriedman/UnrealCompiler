target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr @"?s@@3US@@B")
  ret void
}

@"?s@@3US@@B" = internal global [20 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s@@3US@@B", i64 16
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = icmp eq i32 30, 30
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = icmp eq i32 30, 30
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = sub nsw i32 0, 1
  %t12 = icmp eq i32 4294967295, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 14, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?copy@@YAHPEBDKPEAD@Z"(ptr @.str.0, i32 14, ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  store i32 %t4, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?copy@@YAHPEBDKPEAD@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  %v13 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  store ptr %a2, ptr %v13, align 8
  %t0 = load i32, ptr %v12, align 4
  %t1 = add i32 %t0, 7
  %t2 = udiv i32 %t1, 8
  store i32 %t2, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  %t3 = load i32, ptr %v12, align 4
  %t4 = urem i32 %t3, 8
  switch i32 %t4, label %L1 [
    i32 0, label %L2
    i32 7, label %L3
    i32 6, label %L4
    i32 5, label %L5
    i32 4, label %L6
    i32 3, label %L7
    i32 2, label %L8
    i32 1, label %L9
  ]
L2:
  br label %L10
L10:
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = load ptr, ptr %v13, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v13, align 8
  store i8 %t7, ptr %t8, align 1
  %t10 = load i32, ptr %v16, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v16, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %v11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v11, align 8
  %t14 = load i8, ptr %t12, align 1
  %t15 = load ptr, ptr %v13, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 1
  store ptr %t16, ptr %v13, align 8
  store i8 %t14, ptr %t15, align 1
  %t17 = load i32, ptr %v16, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v16, align 4
  br label %L4
L4:
  %t19 = load ptr, ptr %v11, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 1
  store ptr %t20, ptr %v11, align 8
  %t21 = load i8, ptr %t19, align 1
  %t22 = load ptr, ptr %v13, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 1
  store ptr %t23, ptr %v13, align 8
  store i8 %t21, ptr %t22, align 1
  %t24 = load i32, ptr %v16, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v16, align 4
  br label %L5
L5:
  %t26 = load ptr, ptr %v11, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 1
  store ptr %t27, ptr %v11, align 8
  %t28 = load i8, ptr %t26, align 1
  %t29 = load ptr, ptr %v13, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 1
  store ptr %t30, ptr %v13, align 8
  store i8 %t28, ptr %t29, align 1
  %t31 = load i32, ptr %v16, align 4
  %t32 = add nsw i32 %t31, 1
  store i32 %t32, ptr %v16, align 4
  br label %L6
L6:
  %t33 = load ptr, ptr %v11, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 1
  store ptr %t34, ptr %v11, align 8
  %t35 = load i8, ptr %t33, align 1
  %t36 = load ptr, ptr %v13, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 1
  store ptr %t37, ptr %v13, align 8
  store i8 %t35, ptr %t36, align 1
  %t38 = load i32, ptr %v16, align 4
  %t39 = add nsw i32 %t38, 1
  store i32 %t39, ptr %v16, align 4
  br label %L7
L7:
  %t40 = load ptr, ptr %v11, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 1
  store ptr %t41, ptr %v11, align 8
  %t42 = load i8, ptr %t40, align 1
  %t43 = load ptr, ptr %v13, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 1
  store ptr %t44, ptr %v13, align 8
  store i8 %t42, ptr %t43, align 1
  %t45 = load i32, ptr %v16, align 4
  %t46 = add nsw i32 %t45, 1
  store i32 %t46, ptr %v16, align 4
  br label %L8
L8:
  %t47 = load ptr, ptr %v11, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 1
  store ptr %t48, ptr %v11, align 8
  %t49 = load i8, ptr %t47, align 1
  %t50 = load ptr, ptr %v13, align 8
  %t51 = getelementptr inbounds i8, ptr %t50, i64 1
  store ptr %t51, ptr %v13, align 8
  store i8 %t49, ptr %t50, align 1
  %t52 = load i32, ptr %v16, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %v16, align 4
  br label %L9
L9:
  %t54 = load ptr, ptr %v11, align 8
  %t55 = getelementptr inbounds i8, ptr %t54, i64 1
  store ptr %t55, ptr %v11, align 8
  %t56 = load i8, ptr %t54, align 1
  %t57 = load ptr, ptr %v13, align 8
  %t58 = getelementptr inbounds i8, ptr %t57, i64 1
  store ptr %t58, ptr %v13, align 8
  store i8 %t56, ptr %t57, align 1
  %t59 = load i32, ptr %v16, align 4
  %t60 = add nsw i32 %t59, 1
  store i32 %t60, ptr %v16, align 4
  br label %L11
L11:
  %t61 = load i32, ptr %v15, align 4
  %t62 = add i32 %t61, -1
  store i32 %t62, ptr %v15, align 4
  %t63 = load i32, ptr %v15, align 4
  %t64 = icmp ugt i32 %t63, 0
  br i1 %t64, label %L10, label %L12
L12:
  br label %L1
L1:
  %t65 = load i32, ptr %v16, align 4
  ret i32 %t65
}

$"?copy@@YAHPEBDKPEAD@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [14 x i8] c"Hello, world!\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

