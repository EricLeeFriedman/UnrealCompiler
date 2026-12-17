target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"??$is_less_than@$02@@3V<lambda_1>@?$is_less_than@$02@@B", i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@?$is_less_than@$02@@@@YAHV<lambda_1>@?$is_less_than@$02@@@Z"(i8 %t0)
  %t2 = call i32 @"??$size_of@V<lambda_1>@?$is_less_than@$02@@@@YAHXZ"()
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$truth@$00@@YAHXZ"()
  %t6 = mul nsw i32 100, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$truth@$00@@YAHXZ"()
  %t9 = mul nsw i32 1000, %t8
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 3
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?$is_less_than@$02@@@@YAHV<lambda_1>@?$is_less_than@$02@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v27, align 1
  store i32 2, ptr %m0, align 4
  %t0 = call zeroext i1 @"lambda.1"(ptr %v27, ptr %m0)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  ret i32 %t1
}

$"??$call@V<lambda_1>@?$is_less_than@$02@@@@YAHV<lambda_1>@?$is_less_than@$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@V<lambda_1>@?$is_less_than@$02@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$size_of@V<lambda_1>@?$is_less_than@$02@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$truth@$00@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t0
}

$"??$truth@$00@@YAHXZ" = comdat any

@"??$is_less_than@$02@@3V<lambda_1>@?$is_less_than@$02@@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"??$is_less_than@$02@@3V<lambda_1>@?$is_less_than@$02@@B" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

