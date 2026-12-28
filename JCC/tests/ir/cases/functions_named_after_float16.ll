target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHU_Float16@__clang@@@Z"(half %a0) {
L0:
  %v11 = alloca half, align 2
  store half %a0, ptr %v11, align 2
  %t0 = load half, ptr %v11, align 2
  %t1 = fptosi half %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?two@@YAHPEAU_Float16@__clang@@U12@1@Z"(ptr %a0, half %a1, half %a2) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca half, align 2
  %v15 = alloca half, align 2
  store ptr %a0, ptr %v13, align 8
  store half %a1, ptr %v14, align 2
  store half %a2, ptr %v15, align 2
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load half, ptr %t0, align 2
  %t2 = load half, ptr %v14, align 2
  %t3 = load half, ptr %v15, align 2
  %t4 = fpext half %t2 to float
  %t5 = fpext half %t3 to float
  %t6 = fmul float %t4, %t5
  %t7 = fptrunc float %t6 to half
  %t8 = fpext half %t1 to float
  %t9 = fpext half %t7 to float
  %t10 = fadd float %t8, %t9
  %t11 = fptrunc float %t10 to half
  %t12 = fptosi half %t11 to i32
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca half, align 2
  %v31 = alloca [2 x i8], align 2
  %t0 = sitofp i32 3 to half
  store half %t0, ptr %v30, align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v31, i8 0, i64 2, i1 false)
  %t1 = load half, ptr %v30, align 2
  store half %t1, ptr %v31, align 2
  %t2 = load half, ptr %v30, align 2
  %t3 = call i32 @"?one@@YAHU_Float16@__clang@@@Z"(half %t2)
  %t4 = load half, ptr %v30, align 2
  %t5 = load half, ptr %v30, align 2
  %t6 = call i32 @"?two@@YAHPEAU_Float16@__clang@@U12@1@Z"(ptr %v30, half %t5, half %t4)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  %t9 = load half, ptr %v30, align 2
  %t10 = call i32 @"?add@?$Holds@U_Float16@__clang@@@@QEAAHU_Float16@__clang@@PEAU23@@Z"(ptr %v31, half %t9, ptr %v30)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load half, ptr %v30, align 2
  %t14 = call i32 @"??$any@U_Float16@__clang@@@@YAHU_Float16@__clang@@@Z"(half %t13)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?add@?$Holds@U_Float16@__clang@@@@QEAAHU_Float16@__clang@@PEAU23@@Z"(ptr %this, half %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca half, align 2
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store half %a0, ptr %v22, align 2
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load half, ptr %t0, align 2
  %t2 = load half, ptr %v22, align 2
  %t3 = fpext half %t1 to float
  %t4 = fpext half %t2 to float
  %t5 = fadd float %t3, %t4
  %t6 = fptrunc float %t5 to half
  %t7 = load ptr, ptr %v23, align 8
  %t8 = load half, ptr %t7, align 2
  %t9 = fpext half %t6 to float
  %t10 = fpext half %t8 to float
  %t11 = fadd float %t9, %t10
  %t12 = fptrunc float %t11 to half
  %t13 = fptosi half %t12 to i32
  ret i32 %t13
}

$"?add@?$Holds@U_Float16@__clang@@@@QEAAHU_Float16@__clang@@PEAU23@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any@U_Float16@__clang@@@@YAHU_Float16@__clang@@@Z"(half %a0) comdat {
L0:
  %v26 = alloca half, align 2
  store half %a0, ptr %v26, align 2
  %t0 = load half, ptr %v26, align 2
  %t1 = fptosi half %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$any@U_Float16@__clang@@@@YAHU_Float16@__clang@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

