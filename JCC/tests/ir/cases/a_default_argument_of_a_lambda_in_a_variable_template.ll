target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$fn@D@@YAHXZ"()
  %t1 = call i32 @"lambda.0"(ptr @"??$lam@D@@3V<lambda_1>@?$lam@D@@A", i32 %t0)
  %t2 = call i32 @"??$fn@H@@YAHXZ"()
  %t3 = call i32 @"lambda.1"(ptr @"??$lam@H@@3V<lambda_1>@?$lam@H@@A", i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.1"(ptr @"??$lam@H@@3V<lambda_1>@?$lam@H@@A", i32 5)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$fn@D@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$fn@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fn@H@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$fn@H@@YAHXZ" = comdat any

@"??$lam@D@@3V<lambda_1>@?$lam@D@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$lam@D@@3V<lambda_1>@?$lam@D@@A" = comdat any

@"??$lam@H@@3V<lambda_1>@?$lam@H@@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"??$lam@H@@3V<lambda_1>@?$lam@H@@A" = comdat any

