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
  %t2 = mul i64 %t1, 12
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 %t2, i1 false)
  store ptr %t3, ptr %v14, align 8
  store i32 0, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v16, align 4
  %t5 = load i32, ptr %v13, align 4
  %t6 = icmp slt i32 %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  store i32 0, ptr %v17, align 4
  br label %L5
L5:
  %t7 = load i32, ptr %v17, align 4
  %t8 = icmp slt i32 %t7, 3
  br i1 %t8, label %L6, label %L8
L6:
  %t9 = load ptr, ptr %v14, align 8
  %t10 = load i32, ptr %v16, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 12
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %v17, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = load i32, ptr %v15, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v15, align 4
  br label %L7
L7:
  %t21 = load i32, ptr %v17, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v17, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t23 = load i32, ptr %v16, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %v16, align 4
  br label %L1
L4:
  %t25 = load ptr, ptr %v14, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 12
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = sext i32 2 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  store i32 9, ptr %t31, align 4
  %t32 = load ptr, ptr %v14, align 8
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 12
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = load i32, ptr %v15, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v15, align 4
  %t42 = load ptr, ptr %v14, align 8
  %t43 = icmp ne ptr %t42, null
  br i1 %t43, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t42)
  br label %L10
L10:
  %t44 = load i32, ptr %v15, align 4
  ret i32 %t44
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

