target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?stat@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?mode@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?mode@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?open@N@@YAHH@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 30
  ret i32 %t1
}

define dso_local i32 @"?given@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %v52, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [1 x i8], align 1
  %v80 = alloca i32, align 4
  store ptr @"?stat@@YAHH@Z", ptr %v56, align 8
  store ptr @"?stat@@YAHH@Z", ptr %v58, align 8
  store ptr @"?stat@@YAHH@Z", ptr %v60, align 8
  store ptr @"?stat@@YAHH@Z", ptr %v61, align 8
  store ptr @"?stat@@YAHH@Z", ptr %v62, align 8
  store ptr @"?mode@@YAHH@Z", ptr %v64, align 8
  store ptr @"?mode@@YAHHH@Z", ptr %v67, align 8
  store ptr @"?item@Holder@@SAHH@Z", ptr %v69, align 8
  store ptr @"?part@Holder@@QEAAHHH@Z", ptr %v72, align 8
  store ptr @"?open@N@@YAHH@Z", ptr %v74, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 3, ptr %v75, align 4
  store i32 0, ptr %v76, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 4, ptr %v77, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  store i32 5, ptr %v78, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %v58, align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v60, align 8
  %t7 = call i32 %t6(i32 3)
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v61, align 8
  %t11 = call i32 %t10(i32 4)
  %t12 = mul nsw i32 %t11, 7
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v62, align 8
  %t15 = call i32 %t14(i32 5)
  %t16 = mul nsw i32 %t15, 11
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v80, align 4
  %t18 = load ptr, ptr %v64, align 8
  %t19 = call i32 %t18(i32 6)
  %t20 = mul nsw i32 %t19, 13
  %t21 = load ptr, ptr %v67, align 8
  %t22 = call i32 %t21(i32 9, i32 2)
  %t23 = mul nsw i32 %t22, 17
  %t24 = add nsw i32 %t20, %t23
  %t25 = load ptr, ptr %v69, align 8
  %t26 = call i32 %t25(i32 1)
  %t27 = mul nsw i32 %t26, 19
  %t28 = add nsw i32 %t24, %t27
  %t29 = load ptr, ptr %v72, align 8
  %t30 = call i32 %t29(ptr %v79, i32 3, i32 4)
  %t31 = mul nsw i32 %t30, 23
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v74, align 8
  %t34 = call i32 %t33(i32 2)
  %t35 = mul nsw i32 %t34, 29
  %t36 = add nsw i32 %t32, %t35
  %t37 = load i32, ptr %v80, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v80, align 4
  %t39 = load i32, ptr %v75, align 4
  %t40 = mul nsw i32 %t39, 31
  %t41 = load i32, ptr %v76, align 4
  %t42 = add nsw i32 %t40, %t41
  %t43 = load i32, ptr %v77, align 4
  %t44 = mul nsw i32 %t43, 37
  %t45 = add nsw i32 %t42, %t44
  %t46 = load i32, ptr %v78, align 4
  %t47 = mul nsw i32 %t46, 41
  %t48 = add nsw i32 %t45, %t47
  %t49 = call i32 @"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z"(ptr @"?stat@@YAHH@Z", i32 6)
  %t50 = mul nsw i32 %t49, 43
  %t51 = add nsw i32 %t48, %t50
  %t52 = call i32 @"?given@@YAHP6AHH@ZH@Z"(ptr @"?mode@@YAHH@Z", i32 7)
  %t53 = mul nsw i32 %t52, 47
  %t54 = add nsw i32 %t51, %t53
  %t55 = call i32 @"?given@@YAHP6AHH@ZH@Z"(ptr @"?open@N@@YAHH@Z", i32 1)
  %t56 = mul nsw i32 %t55, 53
  %t57 = add nsw i32 %t54, %t56
  %t58 = load i32, ptr %v80, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v80, align 4
  %t60 = load i32, ptr %v80, align 4
  ret i32 %t60
}

define linkonce_odr dso_local i32 @"?item@Holder@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"?item@Holder@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?part@Holder@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"?part@Holder@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %v47, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$call@P6AHH@Z@@YAHP6AHH@ZH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

