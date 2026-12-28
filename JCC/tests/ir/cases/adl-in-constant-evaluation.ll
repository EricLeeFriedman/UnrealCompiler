target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?call_g@B@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i8 @"??$call_deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@@YA?A_TV<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@Z"(i8 %t0)
  %t2 = call i32 @"??$g@$0EM@$0EE@@A@@YAHD@Z"(i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i8, align 1
  %v51 = alloca i8, align 1
  store i8 65, ptr %v50, align 1
  store i8 65, ptr %v51, align 1
  %t0 = load i8, ptr %v50, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i8, ptr %v51, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"?call_g@B@@YAHXZ"()
  %t8 = srem i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i8 @"??$call_deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@@YA?A_TV<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v21, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i8 @"??$deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@A@@YADV<lambda_0>@?1???$g@$0EM@$0EE@@0@YAHD@Z@@Z"(i8 %t0)
  ret i8 %t1
}

$"??$call_deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@@YA?A_TV<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$0EM@$0EE@@A@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v40 = alloca i8, align 1
  store i8 %a0, ptr %v40, align 1
  %t0 = sext i8 76 to i32
  %t1 = mul nsw i32 %t0, 10000
  %t2 = sext i8 68 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %v40, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$g@$0EM@$0EE@@A@@YAHD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@A@@YADV<lambda_0>@?1???$g@$0EM@$0EE@@0@YAHD@Z@@Z"(i8 %a0) comdat {
L0:
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  ret i8 68
}

$"??$deleted@V<lambda_0>@?1???$g@$0EM@$0EE@@A@@YAHD@Z@@A@@YADV<lambda_0>@?1???$g@$0EM@$0EE@@0@YAHD@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

