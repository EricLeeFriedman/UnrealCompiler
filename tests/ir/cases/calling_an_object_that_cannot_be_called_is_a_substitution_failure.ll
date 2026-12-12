target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v94 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$Make@H@@YAHHAEBU?$Arr@H@@@Z"(i32 0, ptr %v94)
  %t1 = call i32 @"??$Make@V<lambda_1>@?0??run@@YAHXZ@H@@YAHH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(i32 0, ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = sext i32 10 to i64
  %t5 = mul i64 4, %t4
  %t6 = add i64 4, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$Make@H@@YAHHAEBU?$Arr@H@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca ptr, align 8
  store i32 %a0, ptr %v65, align 4
  store ptr %a1, ptr %v66, align 8
  ret i32 2
}

$"??$Make@H@@YAHHAEBU?$Arr@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Make@V<lambda_1>@?0??run@@YAHXZ@H@@YAHH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  store i32 %a0, ptr %v60, align 4
  store ptr %a1, ptr %v61, align 8
  ret i32 1
}

$"??$Make@V<lambda_1>@?0??run@@YAHXZ@H@@YAHH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

