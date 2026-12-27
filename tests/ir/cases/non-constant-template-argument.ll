target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$f@H@@YA?AU?$e@$03@@H@Z"(i32 0)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$g@H@@YA?AU?$e@$0A@@@H@Z"(i32 0)
  store i32 %t2, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"??$h@H@@YA?AU?$e@$0A@@@H@Z"(i32 0)
  store i32 %t6, ptr %m2, align 4
  %t7 = load i32, ptr %m2, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$f@H@@YA?AU?$e@$03@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$f@H@@YA?AU?$e@$03@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YA?AU?$e@$0A@@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$g@H@@YA?AU?$e@$0A@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YA?AU?$e@$0A@@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$h@H@@YA?AU?$e@$0A@@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

