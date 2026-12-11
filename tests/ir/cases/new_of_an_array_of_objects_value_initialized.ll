target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, %t0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = getelementptr inbounds [4 x i8], ptr %t2, i64 %t3
  %t6 = call ptr @"??0Own@@QEAA@XZ"(ptr %t5)
  %t7 = add i64 %t3, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t2, ptr %v25, align 8
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 8
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t11 = load i64, ptr %m1, align 8
  %t12 = icmp ult i64 %t11, %t8
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = getelementptr inbounds [8 x i8], ptr %t10, i64 %t11
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 8, i1 false)
  %t14 = call ptr @"??0Own@@QEAA@XZ"(ptr %t13)
  %t15 = add i64 %t11, 1
  store i64 %t15, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t10, ptr %v26, align 8
  %t16 = sext i32 4 to i64
  %t17 = mul i64 %t16, 8
  %t18 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t17)
  call void @llvm.memset.p0.i64(ptr align 1 %t18, i8 0, i64 %t17, i1 false)
  store ptr %t18, ptr %v27, align 8
  %t19 = load ptr, ptr %v25, align 8
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = load ptr, ptr %v26, align 8
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t23, %t28
  %t30 = load ptr, ptr %v26, align 8
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t29, %t36
  %t38 = load ptr, ptr %v27, align 8
  %t39 = sext i32 3 to i64
  %t40 = mul i64 %t39, 8
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 1000
  %t45 = add nsw i32 %t37, %t44
  %t46 = load i32, ptr @"?made@@3HA", align 4
  %t47 = mul nsw i32 %t46, 10
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v28, align 4
  %t49 = load ptr, ptr %v25, align 8
  %t50 = icmp ne ptr %t49, null
  br i1 %t50, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t49)
  br label %L8
L8:
  %t51 = load ptr, ptr %v26, align 8
  %t52 = icmp ne ptr %t51, null
  br i1 %t52, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t51)
  br label %L10
L10:
  %t53 = load ptr, ptr %v27, align 8
  %t54 = icmp ne ptr %t53, null
  br i1 %t54, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t53)
  br label %L12
L12:
  %t55 = load i32, ptr %v28, align 4
  ret i32 %t55
}

define linkonce_odr dso_local ptr @"??0Own@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Own@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

