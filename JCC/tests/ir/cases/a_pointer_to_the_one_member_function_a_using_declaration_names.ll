target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 8
  store i32 4, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr %v37, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v38, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$Call@UDerived@@@W@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z"(i64 %t1, ptr @"?Get@Base@@IEAAHXZ")
  ret i32 %t2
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

define linkonce_odr dso_local i32 @"??$Call@UDerived@@@W@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  store i64 %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = call i32 %t1(ptr %t0)
  ret i32 %t2
}

$"??$Call@UDerived@@@W@@SAHU?$Holder@UDerived@@@@P8Derived@@EAAHXZ@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

