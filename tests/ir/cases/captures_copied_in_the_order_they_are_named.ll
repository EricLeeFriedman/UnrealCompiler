target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?of@@YAHAEBUK@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?two@@YAHAEBUK@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v22, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v26, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v25, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t0)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v26, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v25, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  store ptr %t5, ptr %v32, align 8
  %t6 = load ptr, ptr %v32, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v26, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v25, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %v34, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v25, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v27, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v28, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c3, ptr %v25, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t0)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v28, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v25, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = load ptr, ptr %v26, align 8
  %t7 = call i32 @"?two@@YAHAEBUK@@0@Z"(ptr %t6, ptr %t5)
  ret i32 %t7
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v28 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v26, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v25, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t0)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v26, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v25, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  store ptr %t5, ptr %v37, align 8
  %t6 = load ptr, ptr %v37, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v29 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v27, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v25, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t0)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v29, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v29, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  store ptr %t5, ptr %v39, align 8
  %t6 = load ptr, ptr %v39, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v25, align 8
  %t9 = call i32 @"?of@@YAHAEBUK@@@Z"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca [12 x i8], align 4
  %v33 = alloca [12 x i8], align 4
  %v35 = alloca [16 x i8], align 4
  %v36 = alloca [12 x i8], align 4
  %v38 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0K@@QEAA@H@Z"(ptr %v25, i32 1)
  %t1 = call ptr @"??0K@@QEAA@H@Z"(ptr %v26, i32 2)
  %t2 = call ptr @"??0K@@QEAA@H@Z"(ptr %v27, i32 3)
  %t3 = call ptr @"??0K@@QEAA@H@Z"(ptr %v28, i32 4)
  store i32 5, ptr %v29, align 4
  store i32 0, ptr %v30, align 4
  %t4 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %v31, ptr %v27)
  %t5 = getelementptr inbounds i8, ptr %v31, i64 4
  %t6 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t5, ptr %v26)
  %t7 = getelementptr inbounds i8, ptr %v31, i64 8
  %t8 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t7, ptr %v25)
  %t9 = load i32, ptr %v30, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = load i32, ptr @"?order@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"lambda.0"(ptr %v31)
  %t14 = add nsw i32 %t12, %t13
  %t15 = srem i32 %t14, 1000003
  store i32 %t15, ptr %v30, align 4
  store i32 0, ptr @"?order@@3HA", align 4
  %t16 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %v33, ptr %v27)
  %t17 = getelementptr inbounds i8, ptr %v33, i64 4
  %t18 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t17, ptr %v26)
  %t19 = getelementptr inbounds i8, ptr %v33, i64 8
  %t20 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t19, ptr %v25)
  %t21 = load i32, ptr %v30, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = load i32, ptr @"?order@@3HA", align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"lambda.1"(ptr %v33)
  %t26 = add nsw i32 %t24, %t25
  %t27 = srem i32 %t26, 1000003
  store i32 %t27, ptr %v30, align 4
  store i32 0, ptr @"?order@@3HA", align 4
  %t28 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %v35, ptr %v26)
  %t29 = getelementptr inbounds i8, ptr %v35, i64 4
  %t30 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t29, ptr %v27)
  %t31 = getelementptr inbounds i8, ptr %v35, i64 8
  %t32 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t31, ptr %v28)
  %t33 = getelementptr inbounds i8, ptr %v35, i64 12
  %t34 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t33, ptr %v25)
  %t35 = load i32, ptr %v30, align 4
  %t36 = mul nsw i32 %t35, 31
  %t37 = load i32, ptr @"?order@@3HA", align 4
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"lambda.2"(ptr %v35)
  %t40 = add nsw i32 %t38, %t39
  %t41 = srem i32 %t40, 1000003
  store i32 %t41, ptr %v30, align 4
  store i32 0, ptr @"?order@@3HA", align 4
  %t42 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %v36, ptr %v28)
  %t43 = getelementptr inbounds i8, ptr %v36, i64 4
  %t44 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t43, ptr %v26)
  %t45 = getelementptr inbounds i8, ptr %v36, i64 8
  %t46 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t45, ptr %v25)
  %t47 = load i32, ptr %v30, align 4
  %t48 = mul nsw i32 %t47, 31
  %t49 = load i32, ptr @"?order@@3HA", align 4
  %t50 = add nsw i32 %t48, %t49
  %t51 = call i32 @"lambda.3"(ptr %v36)
  %t52 = add nsw i32 %t50, %t51
  %t53 = srem i32 %t52, 1000003
  store i32 %t53, ptr %v30, align 4
  store i32 0, ptr @"?order@@3HA", align 4
  %t54 = load i32, ptr %v29, align 4
  store i32 %t54, ptr %v38, align 4
  %t55 = getelementptr inbounds i8, ptr %v38, i64 4
  %t56 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t55, ptr %v27)
  %t57 = getelementptr inbounds i8, ptr %v38, i64 8
  %t58 = call ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %t57, ptr %v25)
  %t59 = load i32, ptr %v30, align 4
  %t60 = mul nsw i32 %t59, 31
  %t61 = load i32, ptr @"?order@@3HA", align 4
  %t62 = add nsw i32 %t60, %t61
  %t63 = call i32 @"lambda.4"(ptr %v38)
  %t64 = add nsw i32 %t62, %t63
  %t65 = srem i32 %t64, 1000003
  %t66 = getelementptr inbounds i8, ptr %v38, i64 8
  %t67 = getelementptr inbounds i8, ptr %v38, i64 4
  %t68 = getelementptr inbounds i8, ptr %v36, i64 8
  %t69 = getelementptr inbounds i8, ptr %v36, i64 4
  %t70 = getelementptr inbounds i8, ptr %v35, i64 12
  %t71 = getelementptr inbounds i8, ptr %v35, i64 8
  %t72 = getelementptr inbounds i8, ptr %v35, i64 4
  %t73 = getelementptr inbounds i8, ptr %v33, i64 8
  %t74 = getelementptr inbounds i8, ptr %v33, i64 4
  %t75 = getelementptr inbounds i8, ptr %v31, i64 8
  %t76 = getelementptr inbounds i8, ptr %v31, i64 4
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?order@@3HA", align 4
  %t5 = mul nsw i32 %t4, 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr @"?order@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0K@@QEAA@AEBU0@@Z" = comdat any

