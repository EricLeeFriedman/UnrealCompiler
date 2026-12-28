target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fact@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = icmp sle i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v11, align 4
  %t3 = load i32, ptr %v11, align 4
  %t4 = sub nsw i32 %t3, 1
  %t5 = call i32 @"?fact@@YAHH@Z"(i32 %t4)
  %t6 = mul nsw i32 %t2, %t5
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

define dso_local i32 @"?loops@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 0, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = srem i32 %t3, 3
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L5, label %L6
L5:
  br label %L3
L6:
  %t6 = load i32, ptr %v16, align 4
  %t7 = load i32, ptr %v15, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v15, align 4
  %t9 = load i32, ptr %v15, align 4
  %t10 = icmp sgt i32 %t9, 1000
  br i1 %t10, label %L7, label %L8
L7:
  br label %L4
L8:
  br label %L3
L3:
  %t11 = load i32, ptr %v16, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v16, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v13, align 4
  store i32 %t13, ptr %v17, align 4
  br label %L9
L9:
  %t14 = load i32, ptr %v17, align 4
  %t15 = icmp sgt i32 %t14, 0
  br i1 %t15, label %L10, label %L11
L10:
  %t16 = load i32, ptr %v17, align 4
  %t17 = add nsw i32 %t16, -1
  store i32 %t17, ptr %v17, align 4
  %t18 = load i32, ptr %v15, align 4
  %t19 = sub nsw i32 %t18, %t16
  store i32 %t19, ptr %v15, align 4
  br label %L9
L11:
  br label %L12
L12:
  %t20 = load i32, ptr %v15, align 4
  %t21 = sub nsw i32 0, %t20
  %t22 = mul nsw i32 %t21, 3
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v15, align 4
  br label %L13
L13:
  %t24 = load i32, ptr %v15, align 4
  %t25 = icmp slt i32 %t24, 50
  br i1 %t25, label %L12, label %L14
L14:
  br label %L15
L15:
  br label %L16
L16:
  %t26 = load i32, ptr %v15, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v15, align 4
  %t28 = load i32, ptr %v15, align 4
  %t29 = srem i32 %t28, 7
  %t30 = icmp eq i32 %t29, 0
  br i1 %t30, label %L19, label %L20
L19:
  br label %L18
L20:
  br label %L17
L17:
  br label %L15
L18:
  %t31 = load i32, ptr %v15, align 4
  ret i32 %t31
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v21, align 4
  store i32 %t3, ptr %v22, align 4
  br label %L5
L5:
  %t4 = load i32, ptr %v22, align 4
  %t5 = load i32, ptr %v18, align 4
  %t6 = icmp slt i32 %t4, %t5
  br i1 %t6, label %L6, label %L8
L6:
  %t7 = load i32, ptr %v22, align 4
  %t8 = load i32, ptr %v21, align 4
  %t9 = add nsw i32 %t8, 2
  %t10 = icmp eq i32 %t7, %t9
  br i1 %t10, label %L9, label %L10
L9:
  br label %L8
L10:
  %t11 = load i32, ptr %v21, align 4
  %t12 = load i32, ptr %v22, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = srem i32 %t13, 2
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L11, label %L12
L11:
  br label %L7
L12:
  %t16 = load i32, ptr %v21, align 4
  %t17 = load i32, ptr %v22, align 4
  %t18 = mul nsw i32 %t16, %t17
  %t19 = load i32, ptr %v20, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v20, align 4
  br label %L7
L7:
  %t21 = load i32, ptr %v22, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v22, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t23 = load i32, ptr %v21, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %v21, align 4
  br label %L1
L4:
  %t25 = load i32, ptr %v20, align 4
  ret i32 %t25
}

define dso_local i32 @"?early@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sub nsw i32 0, 1
  ret i32 %t2
L2:
  %t3 = load i32, ptr %v23, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L4, label %L5
L4:
  ret i32 0
L5:
  br label %L3
L3:
  %t5 = load i32, ptr %v23, align 4
  %t6 = icmp sgt i32 %t5, 100
  br i1 %t6, label %L6, label %L7
L6:
  ret i32 100
L7:
  %t7 = load i32, ptr %v23, align 4
  ret i32 %t7
}

define dso_local i32 @"?logic@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v26, align 4
  %t3 = icmp sgt i32 %t2, 0
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = load i32, ptr %v25, align 4
  %t6 = icmp sgt i32 %t5, 0
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = load i32, ptr %v26, align 4
  %t8 = icmp sgt i32 %t7, 0
  br label %L4
L4:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L3 ]
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 2
  %t12 = zext i1 %t4 to i32
  %t13 = add nsw i32 %t12, %t11
  %t14 = load i32, ptr %v25, align 4
  %t15 = icmp ne i32 %t14, 0
  %t16 = xor i1 %t15, true
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 4
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr %v25, align 4
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L5, label %L6
L5:
  %t22 = load i32, ptr %v26, align 4
  %t23 = icmp ne i32 %t22, 0
  %t24 = xor i1 %t23, true
  br label %L6
L6:
  %t25 = phi i1 [ false, %L4 ], [ %t24, %L5 ]
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 8, %L7 ], [ 16, %L8 ]
  %t27 = add nsw i32 %t19, %t26
  ret i32 %t27
}

define dso_local void @"?nothing@@YAXH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?nothing@@YAXH@Z"(i32 1)
  %t0 = call i32 @"?fact@@YAHH@Z"(i32 6)
  %t1 = call i32 @"?loops@@YAHH@Z"(i32 20)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?nested@@YAHH@Z"(i32 9)
  %t4 = add nsw i32 %t2, %t3
  %t5 = sub nsw i32 0, 5
  %t6 = call i32 @"?early@@YAHH@Z"(i32 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?early@@YAHH@Z"(i32 0)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?early@@YAHH@Z"(i32 500)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?early@@YAHH@Z"(i32 42)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?logic@@YAHHH@Z"(i32 1, i32 0)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?logic@@YAHHH@Z"(i32 0, i32 3)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

