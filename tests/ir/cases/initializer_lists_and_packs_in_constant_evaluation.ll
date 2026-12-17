target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  %t0 = add i64 8, 2
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v71 = alloca i64, align 8
  %v72 = alloca i32, align 4
  %v73 = alloca [1 x i8], align 1
  store i64 5, ptr %v71, align 8
  %t0 = load i64, ptr %v71, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v72, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v73, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"lambda.1"(ptr %v73, i8 %t5)
  %t7 = load i32, ptr %v72, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v72, align 4
  store i32 1, ptr %m3, align 4
  store i32 2, ptr %m4, align 4
  %t9 = call i32 @"??$counted@HH@@YA?A_P$$QEAH0@Z"(ptr %m3, ptr %m4)
  %t10 = load i32, ptr %v72, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v72, align 4
  %t12 = load i32, ptr %v72, align 4
  %t13 = srem i32 %t12, 251
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z"(i8 %a0) comdat {
L0:
  %v49 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v49, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$head@$02$03$04@@YAHU?$Seq@_K$02$03$04@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$counted@HH@@YA?A_P$$QEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v79, align 8
  ret i32 1
}

$"??$counted@HH@@YA?A_P$$QEAH0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

