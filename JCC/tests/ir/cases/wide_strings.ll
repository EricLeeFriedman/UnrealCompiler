target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?length@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %v13, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load i32, ptr %v13, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  ret i32 %t10
}

define dso_local i32 @"?sum@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %v14, align 8
  %t9 = load i32, ptr %v17, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i16, ptr %t12, align 2
  %t14 = load i32, ptr %v17, align 4
  %t15 = add nsw i32 %t14, 1
  %t16 = zext i16 %t13 to i32
  %t17 = mul nsw i32 %t16, %t15
  %t18 = load i32, ptr %v16, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v16, align 4
  br label %L3
L3:
  %t20 = load i32, ptr %v17, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v17, align 4
  br label %L1
L4:
  %t22 = load i32, ptr %v16, align 4
  ret i32 %t22
}

define dso_local i32 @"?sum16@@YAHPEB_S@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = zext i16 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %v18, align 8
  %t9 = load i32, ptr %v21, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i16, ptr %t12, align 2
  %t14 = load i32, ptr %v21, align 4
  %t15 = add nsw i32 %t14, 1
  %t16 = zext i16 %t13 to i32
  %t17 = mul nsw i32 %t16, %t15
  %t18 = load i32, ptr %v20, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v20, align 4
  br label %L3
L3:
  %t20 = load i32, ptr %v21, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v21, align 4
  br label %L1
L4:
  %t22 = load i32, ptr %v20, align 4
  ret i32 %t22
}

define dso_local i32 @"?sum32@@YAHPEB_U@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %v22, align 8
  %t8 = load i32, ptr %v25, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = urem i32 %t12, 1000
  %t14 = load i32, ptr %v25, align 4
  %t15 = add nsw i32 %t14, 1
  %t16 = mul nsw i32 %t13, %t15
  %t17 = load i32, ptr %v24, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v24, align 4
  br label %L3
L3:
  %t19 = load i32, ptr %v25, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v25, align 4
  br label %L1
L4:
  %t21 = load i32, ptr %v24, align 4
  ret i32 %t21
}

define dso_local i32 @"?sum8@@YAHPEB_Q@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 0, ptr %v28, align 4
  store i32 0, ptr %v29, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %v26, align 8
  %t8 = load i32, ptr %v29, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = load i32, ptr %v29, align 4
  %t13 = add nsw i32 %t12, 1
  %t14 = zext i8 %t11 to i32
  %t15 = mul nsw i32 %t14, %t13
  %t16 = load i32, ptr %v28, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v28, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v29, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v29, align 4
  br label %L1
L4:
  %t20 = load i32, ptr %v28, align 4
  ret i32 %t20
}

define dso_local ptr @"?name@@YAPEB_WXZ"() {
L0:
  ret ptr @.str.0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [4 x i16], align 2
  %v37 = alloca [8 x i8], align 1
  %v38 = alloca [3 x i8], align 1
  store ptr @.str.1, ptr %v32, align 8
  store ptr @.str.2, ptr %v33, align 8
  store ptr @.str.3, ptr %v34, align 8
  store ptr @.str.4, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v36, ptr align 2 @.str.5, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v37, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 @.str.6, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v38, i8 0, i64 3, i1 false)
  store i8 97, ptr %v38, align 1
  %t0 = getelementptr inbounds i8, ptr %v38, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v38, i64 2
  store i8 99, ptr %t1, align 1
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i32 @"?length@@YAHPEB_W@Z"(ptr %t2)
  %t4 = load ptr, ptr %v32, align 8
  %t5 = call i32 @"?sum@@YAHPEB_W@Z"(ptr %t4)
  %t6 = srem i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v33, align 8
  %t9 = call i32 @"?length@@YAHPEB_W@Z"(ptr %t8)
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v33, align 8
  %t13 = call i32 @"?sum@@YAHPEB_W@Z"(ptr %t12)
  %t14 = srem i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v34, align 8
  %t17 = call i32 @"?sum@@YAHPEB_W@Z"(ptr %t16)
  %t18 = srem i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr %v35, align 8
  %t21 = call i32 @"?length@@YAHPEB_W@Z"(ptr %t20)
  %t22 = mul nsw i32 %t21, 7
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v35, align 8
  %t25 = call i32 @"?sum@@YAHPEB_W@Z"(ptr %t24)
  %t26 = srem i32 %t25, 1000
  %t27 = add nsw i32 %t23, %t26
  %t28 = call ptr @"?name@@YAPEB_WXZ"()
  %t29 = call i32 @"?length@@YAHPEB_W@Z"(ptr %t28)
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"?sum16@@YAHPEB_S@Z"(ptr @.str.7)
  %t32 = srem i32 %t31, 1000
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"?sum32@@YAHPEB_U@Z"(ptr @.str.8)
  %t35 = srem i32 %t34, 1000
  %t36 = add nsw i32 %t33, %t35
  %t37 = call i32 @"?sum8@@YAHPEB_Q@Z"(ptr @.str.9)
  %t38 = srem i32 %t37, 1000
  %t39 = add nsw i32 %t36, %t38
  %t40 = trunc i64 8 to i32
  %t41 = add nsw i32 %t39, %t40
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 2
  %t44 = getelementptr inbounds i8, ptr %v36, i64 %t43
  %t45 = load i16, ptr %t44, align 2
  %t46 = zext i16 %t45 to i32
  %t47 = add nsw i32 %t41, %t46
  %t48 = sext i32 2 to i64
  %t49 = getelementptr inbounds i8, ptr %v37, i64 %t48
  %t50 = load i8, ptr %t49, align 1
  %t51 = sext i8 %t50 to i32
  %t52 = add nsw i32 %t47, %t51
  %t53 = sext i32 3 to i64
  %t54 = getelementptr inbounds i8, ptr %v37, i64 %t53
  %t55 = load i8, ptr %t54, align 1
  %t56 = sext i8 %t55 to i32
  %t57 = add nsw i32 %t52, %t56
  %t58 = sext i32 7 to i64
  %t59 = getelementptr inbounds i8, ptr %v37, i64 %t58
  %t60 = load i8, ptr %t59, align 1
  %t61 = sext i8 %t60 to i32
  %t62 = add nsw i32 %t57, %t61
  %t63 = sext i32 2 to i64
  %t64 = getelementptr inbounds i8, ptr %v38, i64 %t63
  %t65 = load i8, ptr %t64, align 1
  %t66 = sext i8 %t65 to i32
  %t67 = add nsw i32 %t62, %t66
  %t68 = trunc i64 10 to i32
  %t69 = add nsw i32 %t67, %t68
  %t70 = sext i32 9 to i64
  %t71 = getelementptr inbounds i8, ptr @.str.10, i64 %t70
  %t72 = load i8, ptr %t71, align 1
  %t73 = sext i8 %t72 to i32
  %t74 = icmp eq i32 %t73, 0
  br i1 %t74, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t75 = phi ptr [ @.str.11, %L1 ], [ @.str.12, %L2 ]
  %t76 = call i32 @"?sum@@YAHPEB_W@Z"(ptr %t75)
  %t77 = add nsw i32 %t69, %t76
  ret i32 %t77
}

@.str.0 = private unnamed_addr constant [14 x i16] [i16 78, i16 97, i16 109, i16 101, i16 32, i16 97, i16 110, i16 100, i16 32, i16 109, i16 111, i16 114, i16 101, i16 0], align 2

@.str.1 = private unnamed_addr constant [13 x i16] [i16 72, i16 101, i16 108, i16 108, i16 111, i16 44, i16 32, i16 119, i16 111, i16 114, i16 108, i16 100, i16 0], align 2

@.str.2 = private unnamed_addr constant [18 x i16] [i16 97, i16 9, i16 98, i16 10, i16 65, i16 4660, i16 65, i16 92, i16 32, i16 233, i16 32, i16 55357, i16 56832, i16 32, i16 101, i16 110, i16 100, i16 0], align 2

@.str.3 = private unnamed_addr constant [17 x i16] [i16 111, i16 110, i16 101, i16 32, i16 34, i16 116, i16 119, i16 111, i16 34, i16 32, i16 92, i16 116, i16 104, i16 114, i16 101, i16 101, i16 0], align 2

@.str.4 = private unnamed_addr constant [12 x i16] [i16 99, i16 97, i16 102, i16 233, i16 32, i16 8211, i16 32, i16 9731, i16 32, i16 55357, i16 56832, i16 0], align 2

@.str.5 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@.str.6 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.7 = private unnamed_addr constant [13 x i16] [i16 115, i16 105, i16 120, i16 116, i16 101, i16 101, i16 110, i16 32, i16 8364, i16 32, i16 55357, i16 56832, i16 0], align 2

@.str.8 = private unnamed_addr constant [15 x i32] [i32 116, i32 104, i32 105, i32 114, i32 116, i32 121, i32 45, i32 116, i32 119, i32 111, i32 32, i32 128512, i32 32, i32 128513, i32 0], align 4

@.str.9 = private unnamed_addr constant [9 x i8] c"eight \C3\A9\00", align 1

@.str.10 = private unnamed_addr constant [14 x i8] c"narrow \C3\A9 \E2\98\83\00", align 1

@.str.11 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

@.str.12 = private unnamed_addr constant [3 x i16] [i16 121, i16 122, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

