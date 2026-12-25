target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 2, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 3
  %t3 = mul i64 %t1, 12
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  call void @llvm.memset.p0.i64(ptr align 1 %t4, i8 0, i64 %t3, i1 false)
  store ptr %t4, ptr %v14, align 8
  store i32 0, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v16, align 4
  %t6 = load i32, ptr %v13, align 4
  %t7 = icmp slt i32 %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  store i32 0, ptr %v17, align 4
  br label %L5
L5:
  %t8 = load i32, ptr %v17, align 4
  %t9 = icmp slt i32 %t8, 3
  br i1 %t9, label %L6, label %L8
L6:
  %t10 = load ptr, ptr %v14, align 8
  %t11 = load i32, ptr %v16, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 12
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = load i32, ptr %v17, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = load i32, ptr %v15, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v15, align 4
  br label %L7
L7:
  %t22 = load i32, ptr %v17, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v17, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t24 = load i32, ptr %v16, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v16, align 4
  br label %L1
L4:
  %t26 = load ptr, ptr %v14, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 12
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = sext i32 2 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  store i32 9, ptr %t32, align 4
  %t33 = load ptr, ptr %v14, align 8
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 12
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = sext i32 2 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = load i32, ptr %v15, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v15, align 4
  %t43 = load ptr, ptr %v14, align 8
  %t44 = icmp ne ptr %t43, null
  br i1 %t44, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t43)
  br label %L10
L10:
  %t45 = load i32, ptr %v15, align 4
  ret i32 %t45
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

