target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$go@H@Holder@@SAHH@Z"(i32 10)
  %t1 = call i32 @"??$go@J@Holder@@SAHJ@Z"(i32 20)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$go@H@Holder@@SAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?same@Holder@@2V<lambda_1>@01@B", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@same@Holder@@@@YAHV<lambda_1>@same@Holder@@@Z"(i8 %t0)
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$go@H@Holder@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$go@J@Holder@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?same@Holder@@2V<lambda_1>@01@B", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@same@Holder@@@@YAHV<lambda_1>@same@Holder@@@Z"(i8 %t0)
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$go@J@Holder@@SAHJ@Z" = comdat any

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp eq i32 %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@same@Holder@@@@YAHV<lambda_1>@same@Holder@@@Z"(i8 %a0) comdat {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  %t0 = call zeroext i1 @"lambda.1"(ptr %v21, i32 3, i32 3)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  ret i32 %t1
}

$"??$call@V<lambda_1>@same@Holder@@@@YAHV<lambda_1>@same@Holder@@@Z" = comdat any

@"?same@Holder@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?same@Holder@@2V<lambda_1>@01@B" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

