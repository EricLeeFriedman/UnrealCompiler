target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca [8 x i8], align 4
  store i32 0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v34, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v34, align 4
  %t4 = call i64 @"??__Kif@lits@@YA?AUImaginary@@O@Z"(double 0x4008000000000000)
  store i64 %t4, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %m0, i64 8, i1 false)
  %t5 = load i32, ptr %v34, align 4
  %t6 = getelementptr inbounds i8, ptr %v35, i64 4
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i64 @"??__Kif@lits@@YA?AUImaginary@@O@Z"(double %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v30 = alloca double, align 8
  store double %a0, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store float 0x0000000000000000, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load double, ptr %v30, align 8
  %t2 = fptrunc double %t1 to float
  store float %t2, ptr %t0, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??__Kif@lits@@YA?AUImaginary@@O@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

