target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$pick@U?$It@H@@@@YAHU?$It@H@@@Z"(i64 %t0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 8, i1 false)
  %t2 = load i64, ptr %m2, align 8
  %t3 = call i32 (...) @"?pick@@YAHZZ"(i64 %t2)
  %t4 = mul nsw i32 100, %t3
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t6 = load i32, ptr %m3, align 4
  %t7 = call i32 @"??$plain@UPlain@@$00@@YAHUPlain@@@Z"(i32 %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = trunc i64 1 to i32
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$pick@U?$It@H@@@@YAHU?$It@H@@@Z"(i64 %a0) comdat {
L0:
  %v28 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  ret i32 1
}

$"??$pick@U?$It@H@@@@YAHU?$It@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"?pick@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$plain@UPlain@@$00@@YAHUPlain@@@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 10
}

$"??$plain@UPlain@@$00@@YAHUPlain@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

