target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i64], align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca [72 x i8], align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 32, i1 false)
  %t0 = sext i32 6 to i64
  store ptr %v23, ptr %v24, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v25, align 4
  %t2 = icmp slt i32 %t1, 6
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v24, align 8
  %t6 = load i32, ptr %v25, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  store i32 %t4, ptr %t9, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v25, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v25, align 4
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 72, i1 false)
  %t12 = sext i32 5 to i64
  %t13 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 10, ptr %v26)
  store ptr %t13, ptr %v27, align 8
  %t14 = load ptr, ptr %v27, align 8
  %t15 = sext i32 4 to i64
  %t16 = mul i64 %t15, 2
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = trunc i32 7 to i16
  store i16 %t18, ptr %t17, align 2
  store i32 3, ptr %v28, align 4
  %t19 = load i32, ptr %v28, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 8
  %t22 = icmp ugt i64 %t20, 2305843009213693951
  %t23 = select i1 %t22, i64 -1, i64 %t21
  %t24 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %t23, ptr %v26)
  store ptr %t24, ptr %v29, align 8
  %t25 = load ptr, ptr %v29, align 8
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  store double 0x4004000000000000, ptr %t28, align 8
  %t29 = load ptr, ptr %v24, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = load ptr, ptr %v24, align 8
  %t35 = ptrtoint ptr %t34 to i64
  %t36 = ptrtoint ptr %v23 to i64
  %t37 = sub i64 %t35, %t36
  %t38 = trunc i64 %t37 to i32
  %t39 = add nsw i32 %t33, %t38
  %t40 = getelementptr inbounds i8, ptr %v26, i64 64
  %t41 = load i64, ptr %t40, align 8
  %t42 = trunc i64 %t41 to i32
  %t43 = mul nsw i32 %t42, 10
  %t44 = add nsw i32 %t39, %t43
  %t45 = load ptr, ptr %v29, align 8
  %t46 = sext i32 2 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = load double, ptr %t48, align 8
  %t50 = sitofp i32 2 to double
  %t51 = fmul double %t49, %t50
  %t52 = fptosi double %t51 to i32
  %t53 = add nsw i32 %t44, %t52
  %t54 = load ptr, ptr %v27, align 8
  %t55 = ptrtoint ptr %t54 to i64
  %t56 = ptrtoint ptr %v26 to i64
  %t57 = sub i64 %t55, %t56
  %t58 = trunc i64 %t57 to i32
  %t59 = add nsw i32 %t53, %t58
  ret i32 %t59
}

define linkonce_odr dso_local ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v19 = alloca i64, align 8
  %v20 = alloca ptr, align 8
  store i64 %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = load ptr, ptr %v20, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i64 %t0, ptr %t2, align 8
  %t3 = load ptr, ptr %v20, align 8
  ret ptr %t3
}

$"??_U@YAPEAX_KAEAUArena@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

