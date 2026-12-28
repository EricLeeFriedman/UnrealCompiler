target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 3
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 2, ptr %m0, align 4
  %t0 = call zeroext i1 @"lambda.1"(ptr @"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B", ptr %m0)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  ret i32 %t1
}

@"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$less_than@$02@@3V<lambda_1>@?$less_than@$02@@B" = comdat any

