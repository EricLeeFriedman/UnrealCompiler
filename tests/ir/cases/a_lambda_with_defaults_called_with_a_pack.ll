target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v18 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  store i32 %a2, ptr %v22, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v21, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v22, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v18, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v18 = alloca i32, align 4
  %v19 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  store i32 7, ptr %v18, align 4
  store ptr %v18, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v19, ptr align 8 %m0, i64 8, i1 false)
  store i32 1, ptr %v23, align 4
  store i32 2, ptr %m1, align 4
  store i32 4, ptr %m2, align 4
  %t0 = call i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH2@Z"(ptr %v19, ptr %v23, ptr %m1, ptr %m2)
  store i32 2, ptr %m3, align 4
  %t1 = call i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH@Z"(ptr %v19, ptr %v23, ptr %m3)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z"(ptr %v19, ptr %v23)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH2@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v25, align 8
  store ptr %a2, ptr %v26, align 8
  store ptr %a3, ptr %v27, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v27, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"lambda.0"(ptr %t0, ptr %t1, i32 %t3, i32 %t5)
  ret i32 %t6
}

$"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH2@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v25, align 8
  store ptr %a2, ptr %v26, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.0"(ptr %t0, ptr %t1, i32 %t3, i32 5)
  ret i32 %t4
}

$"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAHH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call i32 @"lambda.0"(ptr %t0, ptr %t1, i32 3, i32 5)
  ret i32 %t2
}

$"??$call@AEAV<lambda_1>@?0??run@@YAHXZ@AEAH@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@AEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

