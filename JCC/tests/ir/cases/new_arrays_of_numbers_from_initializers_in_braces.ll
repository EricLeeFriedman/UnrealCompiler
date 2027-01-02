target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %t0 = call ptr @"?make@@YAPEADH@Z"(i32 4)
  store ptr %t0, ptr %v16, align 8
  %t1 = call ptr @"?make2@@YAPEAHH@Z"(i32 3)
  store ptr %t1, ptr %v17, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v16, align 8
  %t7 = sext i32 3 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t5 to i32
  %t11 = sext i8 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %v17, align 8
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v17, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v17, align 8
  %t27 = sext i32 2 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 100
  %t32 = add nsw i32 %t25, %t31
  store i32 %t32, ptr %v18, align 4
  %t33 = load ptr, ptr %v16, align 8
  %t34 = icmp ne ptr %t33, null
  br i1 %t34, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t33)
  br label %L2
L2:
  %t35 = load ptr, ptr %v17, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t35)
  br label %L4
L4:
  %t37 = load i32, ptr %v18, align 4
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"?make@@YAPEADH@Z"(i32 %a0) comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 1
  %t3 = icmp ult i64 %t1, 1
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 1, i1 false)
  %t6 = trunc i32 0 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = sub i64 %t2, 1
  %t8 = getelementptr inbounds i8, ptr %t5, i64 1
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 %t7, i1 false)
  ret ptr %t5
}

$"?make@@YAPEADH@Z" = comdat any

define linkonce_odr dso_local ptr @"?make2@@YAPEAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = icmp ugt i64 %t1, 4611686018427387903
  %t4 = select i1 %t3, i64 -1, i64 %t2
  %t5 = icmp ult i64 %t1, 2
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 6, ptr %t8, align 4
  %t9 = sub i64 %t2, 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t10, i8 0, i64 %t9, i1 false)
  ret ptr %t7
}

$"?make2@@YAPEAHH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

