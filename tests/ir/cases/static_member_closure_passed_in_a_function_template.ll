target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$test@H@inst@@SA_NHH@Z"(i32 3, i32 2)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = icmp eq i32 %t0, %t2
  ret i1 %t3
}

define linkonce_odr dso_local zeroext i1 @"??$test@H@inst@@SA_NHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load i32, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?pred@inst@@2V<lambda_1>@01@B", i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call zeroext i1 @"??$call@V<lambda_1>@pred@inst@@H@@YA_NHHV<lambda_1>@pred@inst@@@Z"(i32 %t0, i32 %t1, i8 %t2)
  ret i1 %t3
}

$"??$test@H@inst@@SA_NHH@Z" = comdat any

define internal zeroext i1 @"??$call@V<lambda_1>@pred@inst@@H@@YA_NHHV<lambda_1>@pred@inst@@@Z"(i32 %a0, i32 %a1, i8 %a2) {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  store i8 %a2, ptr %v15, align 1
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = call zeroext i1 @"lambda.0"(ptr %v15, i32 %t0, i32 %t1)
  ret i1 %t2
}

@"?pred@inst@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?pred@inst@@2V<lambda_1>@01@B" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

