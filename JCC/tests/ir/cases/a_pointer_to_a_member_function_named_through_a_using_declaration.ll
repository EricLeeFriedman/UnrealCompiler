target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca ptr, align 8
  store i32 4, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr %v46, ptr %v47, align 8
  store ptr @"?Get@Base@@IEAAHXZ", ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v47, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Call@UDerived@@$$V@Del@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z"(i64 %t1, ptr @"?Get@Base@@IEAAHXZ")
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v48, align 8
  %t5 = call i32 %t4(ptr %v46)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?Get@Base@@IEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?Get@Base@@IEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Call@UDerived@@$$V@Del@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca ptr, align 8
  store i64 %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

$"??$Call@UDerived@@$$V@Del@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

