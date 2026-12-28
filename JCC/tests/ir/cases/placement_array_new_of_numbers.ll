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
  %t22 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %t21, ptr %v26)
  store ptr %t22, ptr %v29, align 8
  %t23 = load ptr, ptr %v29, align 8
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  store double 0x4004000000000000, ptr %t26, align 8
  %t27 = load ptr, ptr %v24, align 8
  %t28 = sext i32 5 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = load ptr, ptr %v24, align 8
  %t33 = ptrtoint ptr %t32 to i64
  %t34 = ptrtoint ptr %v23 to i64
  %t35 = sub i64 %t33, %t34
  %t36 = trunc i64 %t35 to i32
  %t37 = add nsw i32 %t31, %t36
  %t38 = getelementptr inbounds i8, ptr %v26, i64 64
  %t39 = load i64, ptr %t38, align 8
  %t40 = trunc i64 %t39 to i32
  %t41 = mul nsw i32 %t40, 10
  %t42 = add nsw i32 %t37, %t41
  %t43 = load ptr, ptr %v29, align 8
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load double, ptr %t46, align 8
  %t48 = sitofp i32 2 to double
  %t49 = fmul double %t47, %t48
  %t50 = fptosi double %t49 to i32
  %t51 = add nsw i32 %t42, %t50
  %t52 = load ptr, ptr %v27, align 8
  %t53 = ptrtoint ptr %t52 to i64
  %t54 = ptrtoint ptr %v26 to i64
  %t55 = sub i64 %t53, %t54
  %t56 = trunc i64 %t55 to i32
  %t57 = add nsw i32 %t51, %t56
  ret i32 %t57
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

