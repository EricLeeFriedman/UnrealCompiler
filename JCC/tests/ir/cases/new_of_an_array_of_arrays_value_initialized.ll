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
  %t4 = icmp ugt i64 %t1, 1537228672809129301
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 %t3, i1 false)
  store ptr %t6, ptr %v14, align 8
  store i32 0, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v16, align 4
  %t8 = load i32, ptr %v13, align 4
  %t9 = icmp slt i32 %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  store i32 0, ptr %v17, align 4
  br label %L5
L5:
  %t10 = load i32, ptr %v17, align 4
  %t11 = icmp slt i32 %t10, 3
  br i1 %t11, label %L6, label %L8
L6:
  %t12 = load ptr, ptr %v14, align 8
  %t13 = load i32, ptr %v16, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 12
  %t16 = getelementptr inbounds i8, ptr %t12, i64 %t15
  %t17 = load i32, ptr %v17, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load i32, ptr %v15, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v15, align 4
  br label %L7
L7:
  %t24 = load i32, ptr %v17, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v17, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t26 = load i32, ptr %v16, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v16, align 4
  br label %L1
L4:
  %t28 = load ptr, ptr %v14, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 12
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  store i32 9, ptr %t34, align 4
  %t35 = load ptr, ptr %v14, align 8
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 12
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = sext i32 2 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = load i32, ptr %v15, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v15, align 4
  %t45 = load ptr, ptr %v14, align 8
  %t46 = icmp ne ptr %t45, null
  br i1 %t46, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t45)
  br label %L10
L10:
  %t47 = load i32, ptr %v15, align 4
  ret i32 %t47
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

