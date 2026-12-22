target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sizes@@YAJXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 1, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 8, %t3
  %t5 = add i64 %t2, %t4
  %t6 = sext i32 1000 to i64
  %t7 = mul i64 16, %t6
  %t8 = add i64 %t5, %t7
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 8, %t9
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

define dso_local i7 @"?add7@@YAU?$_BitInt@$06@__clang@@U12@0@Z"(i7 %a0, i7 %a1) {
L0:
  %v12 = alloca i7, align 1
  %v13 = alloca i7, align 1
  store i7 %a0, ptr %v12, align 1
  store i7 %a1, ptr %v13, align 1
  %t0 = load i7, ptr %v12, align 1
  %t1 = load i7, ptr %v13, align 1
  %t2 = add nsw i7 %t0, %t1
  ret i7 %t2
}

define dso_local i40 @"?mul40@@YAU?$_UBitInt@$0CI@@__clang@@U12@@Z"(i40 %a0) {
L0:
  %v15 = alloca i40, align 8
  store i40 %a0, ptr %v15, align 8
  %t0 = load i40, ptr %v15, align 8
  %t1 = sext i32 3 to i40
  %t2 = mul i40 %t0, %t1
  ret i40 %t2
}

define dso_local i32 @"?widen@@YAHU?$_BitInt@$06@__clang@@@Z"(i7 %a0) {
L0:
  %v17 = alloca i7, align 1
  store i7 %a0, ptr %v17, align 1
  %t0 = load i7, ptr %v17, align 1
  %t1 = sext i7 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i33 @"?cmp33@@YAU?$_BitInt@$0CB@@__clang@@U12@0@Z"(i33 %a0, i33 %a1) {
L0:
  %v19 = alloca i33, align 8
  %v20 = alloca i33, align 8
  store i33 %a0, ptr %v19, align 8
  store i33 %a1, ptr %v20, align 8
  %t0 = load i33, ptr %v19, align 8
  %t1 = load i33, ptr %v20, align 8
  %t2 = icmp slt i33 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v19, %L1 ], [ %v20, %L2 ]
  %t4 = load i33, ptr %t3, align 8
  ret i33 %t4
}

define dso_local i32 @"?cast@@YAJH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = trunc i32 %t0 to i12
  %t2 = sext i12 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i12, align 2
  %t0 = call i32 @"?sizes@@YAJXZ"()
  store i32 %t0, ptr %v25, align 4
  %t1 = trunc i32 60 to i7
  %t2 = trunc i32 10 to i7
  %t3 = call i7 @"?add7@@YAU?$_BitInt@$06@__clang@@U12@0@Z"(i7 %t1, i7 %t2)
  %t4 = load i32, ptr %v25, align 4
  %t5 = sext i7 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v25, align 4
  %t7 = trunc i64 5000000000 to i40
  %t8 = call i40 @"?mul40@@YAU?$_UBitInt@$0CI@@__clang@@U12@@Z"(i40 %t7)
  %t9 = trunc i40 %t8 to i32
  %t10 = load i32, ptr %v25, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v25, align 4
  %t12 = sub nsw i32 0, 3
  %t13 = trunc i32 %t12 to i7
  %t14 = call i32 @"?widen@@YAHU?$_BitInt@$06@__clang@@@Z"(i7 %t13)
  %t15 = load i32, ptr %v25, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v25, align 4
  %t17 = sext i32 5 to i33
  %t18 = sub nsw i32 0, 9
  %t19 = sext i32 %t18 to i33
  %t20 = call i33 @"?cmp33@@YAU?$_BitInt@$0CB@@__clang@@U12@0@Z"(i33 %t17, i33 %t19)
  %t21 = trunc i33 %t20 to i32
  %t22 = load i32, ptr %v25, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v25, align 4
  %t24 = call i32 @"?cast@@YAJH@Z"(i32 4097)
  %t25 = load i32, ptr %v25, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v25, align 4
  %t27 = trunc i32 100 to i12
  store i12 %t27, ptr %v26, align 2
  %t28 = load i12, ptr %v26, align 2
  %t29 = sext i12 %t28 to i32
  %t30 = add nsw i32 %t29, 3000
  %t31 = trunc i32 %t30 to i12
  store i12 %t31, ptr %v26, align 2
  %t32 = load i12, ptr %v26, align 2
  %t33 = load i32, ptr %v25, align 4
  %t34 = sext i12 %t32 to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v25, align 4
  %t36 = load i32, ptr %v25, align 4
  ret i32 %t36
}

