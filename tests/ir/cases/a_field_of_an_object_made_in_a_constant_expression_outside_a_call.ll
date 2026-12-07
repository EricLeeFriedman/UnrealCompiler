target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$store@UWithAssign@@@@YAHAEAUWithAssign@@@Z"(ptr %v41)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$store@UPlain@@@@YAHAEAUPlain@@@Z"(ptr %v42)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v43, align 4
  %t4 = load i32, ptr %v43, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v43, align 4
  %t6 = load i32, ptr %v43, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v43, align 4
  %t8 = load i32, ptr %v43, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v43, align 4
  %t10 = load i32, ptr %v43, align 4
  %t11 = load i32, ptr %v41, align 4
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v42, align 4
  %t15 = mul nsw i32 %t14, 1000000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$store@UWithAssign@@@@YAHAEAUWithAssign@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  call void @"?Assign@WithAssign@@QEAAXH@Z"(ptr %t0, i32 7)
  ret i32 1
}

$"??$store@UWithAssign@@@@YAHAEAUWithAssign@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$store@UPlain@@@@YAHAEAUPlain@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  store i32 9, ptr %t0, align 4
  ret i32 2
}

$"??$store@UPlain@@@@YAHAEAUPlain@@@Z" = comdat any

define linkonce_odr dso_local void @"?Assign@WithAssign@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?Assign@WithAssign@@QEAAXH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

