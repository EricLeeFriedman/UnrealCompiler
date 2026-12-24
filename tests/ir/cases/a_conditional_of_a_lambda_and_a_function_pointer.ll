target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  store i32 0, ptr %v21, align 4
  store i32 0, ptr %v22, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  %t2 = load i32, ptr %v22, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t4 = phi ptr [ @"lambda.0.invoke", %L5 ], [ null, %L6 ]
  store ptr %t4, ptr %v25, align 8
  %t5 = load i32, ptr %v22, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L8, label %L9
L8:
  br label %L10
L9:
  br label %L10
L10:
  %t7 = phi ptr [ null, %L8 ], [ @"lambda.0.invoke", %L9 ]
  store ptr %t7, ptr %v26, align 8
  %t8 = load i32, ptr %v22, align 4
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t10 = phi ptr [ @"?twice@@YAHH@Z", %L11 ], [ @"lambda.0.invoke", %L12 ]
  store ptr %t10, ptr %v27, align 8
  %t11 = load i32, ptr %v22, align 4
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L14, label %L15
L14:
  br label %L16
L15:
  br label %L16
L16:
  %t13 = phi ptr [ @"lambda.0.invoke", %L14 ], [ @"?twice@@YAHH@Z", %L15 ]
  store ptr %t13, ptr %v28, align 8
  %t14 = load i32, ptr %v22, align 4
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %L17, label %L18
L17:
  br label %L19
L18:
  br label %L19
L19:
  %t16 = phi ptr [ @"lambda.0.invoke", %L17 ], [ @"lambda.1.invoke", %L18 ]
  store ptr %t16, ptr %v29, align 8
  %t17 = load i32, ptr %v22, align 4
  %t18 = icmp ne i32 %t17, 0
  br i1 %t18, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t19 = phi ptr [ @"lambda.0.invoke", %L20 ], [ @"?twice@@YAHH@Z", %L21 ]
  store ptr %t19, ptr %v31, align 8
  %t20 = load i32, ptr %v22, align 4
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L23, label %L24
L23:
  br label %L25
L24:
  br label %L25
L25:
  %t22 = phi ptr [ @"lambda.0.invoke", %L23 ], [ null, %L24 ]
  store ptr %t22, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  %t23 = load i32, ptr %v22, align 4
  %t24 = icmp ne i32 %t23, 0
  br i1 %t24, label %L26, label %L27
L26:
  br label %L28
L27:
  br label %L28
L28:
  %t25 = phi ptr [ @"lambda.0.invoke", %L26 ], [ null, %L27 ]
  store ptr %t25, ptr %v33, align 8
  %t26 = load i32, ptr %v21, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = load ptr, ptr %v25, align 8
  %t29 = icmp ne ptr %t28, null
  br i1 %t29, label %L29, label %L30
L29:
  %t30 = load ptr, ptr %v25, align 8
  %t31 = call i32 %t30(i32 1)
  br label %L31
L30:
  br label %L31
L31:
  %t32 = phi i32 [ %t31, %L29 ], [ 9, %L30 ]
  %t33 = add nsw i32 %t27, %t32
  %t34 = load ptr, ptr %v26, align 8
  %t35 = icmp ne ptr %t34, null
  br i1 %t35, label %L32, label %L33
L32:
  %t36 = load ptr, ptr %v26, align 8
  %t37 = call i32 %t36(i32 1)
  br label %L34
L33:
  br label %L34
L34:
  %t38 = phi i32 [ %t37, %L32 ], [ 8, %L33 ]
  %t39 = add nsw i32 %t33, %t38
  %t40 = load ptr, ptr %v27, align 8
  %t41 = call i32 %t40(i32 1)
  %t42 = mul nsw i32 %t41, 3
  %t43 = add nsw i32 %t39, %t42
  %t44 = load ptr, ptr %v28, align 8
  %t45 = call i32 %t44(i32 1)
  %t46 = mul nsw i32 %t45, 5
  %t47 = add nsw i32 %t43, %t46
  %t48 = load ptr, ptr %v29, align 8
  %t49 = call i32 %t48(i32 1)
  %t50 = mul nsw i32 %t49, 11
  %t51 = add nsw i32 %t47, %t50
  %t52 = load ptr, ptr %v31, align 8
  %t53 = call i32 %t52(i32 2)
  %t54 = add nsw i32 %t51, %t53
  %t55 = load ptr, ptr %v32, align 8
  %t56 = icmp ne ptr %t55, null
  br i1 %t56, label %L35, label %L36
L35:
  %t57 = load ptr, ptr %v32, align 8
  %t58 = call i32 %t57(i32 3)
  br label %L37
L36:
  br label %L37
L37:
  %t59 = phi i32 [ %t58, %L35 ], [ 2, %L36 ]
  %t60 = add nsw i32 %t54, %t59
  %t61 = load ptr, ptr %v33, align 8
  %t62 = icmp ne ptr %t61, null
  br i1 %t62, label %L38, label %L39
L38:
  %t63 = load ptr, ptr %v33, align 8
  %t64 = call i32 %t63(i32 4)
  br label %L40
L39:
  br label %L40
L40:
  %t65 = phi i32 [ %t64, %L38 ], [ 6, %L39 ]
  %t66 = add nsw i32 %t60, %t65
  store i32 %t66, ptr %v21, align 4
  br label %L3
L3:
  %t67 = load i32, ptr %v22, align 4
  %t68 = add nsw i32 %t67, 1
  store i32 %t68, ptr %v22, align 4
  br label %L1
L4:
  %t69 = load i32, ptr %v21, align 4
  ret i32 %t69
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

