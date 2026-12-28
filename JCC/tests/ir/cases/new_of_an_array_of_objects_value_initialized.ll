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
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %m0, align 8
  %t3 = icmp ult i64 %t2, 3
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = getelementptr inbounds [4 x i8], ptr %t1, i64 %t2
  %t5 = call ptr @"??0Own@@QEAA@XZ"(ptr %t4)
  %t6 = add i64 %t2, 1
  store i64 %t6, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t1, ptr %v25, align 8
  %t7 = sext i32 2 to i64
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 16)
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t9 = load i64, ptr %m1, align 8
  %t10 = icmp ult i64 %t9, 2
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = getelementptr inbounds [8 x i8], ptr %t8, i64 %t9
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0Own@@QEAA@XZ"(ptr %t11)
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t8, ptr %v26, align 8
  %t14 = sext i32 4 to i64
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 1 %t15, i8 0, i64 32, i1 false)
  store ptr %t15, ptr %v27, align 8
  %t16 = load ptr, ptr %v25, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = load ptr, ptr %v26, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t20, %t25
  %t27 = load ptr, ptr %v26, align 8
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 8
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t26, %t33
  %t35 = load ptr, ptr %v27, align 8
  %t36 = sext i32 3 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 1000
  %t42 = add nsw i32 %t34, %t41
  %t43 = load i32, ptr @"?made@@3HA", align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v28, align 4
  %t46 = load ptr, ptr %v25, align 8
  %t47 = icmp ne ptr %t46, null
  br i1 %t47, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t46)
  br label %L8
L8:
  %t48 = load ptr, ptr %v26, align 8
  %t49 = icmp ne ptr %t48, null
  br i1 %t49, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t48)
  br label %L10
L10:
  %t50 = load ptr, ptr %v27, align 8
  %t51 = icmp ne ptr %t50, null
  br i1 %t51, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t50)
  br label %L12
L12:
  %t52 = load i32, ptr %v28, align 4
  ret i32 %t52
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

