target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %v46, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v49, align 4
  %t7 = mul nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  %v47 = alloca [8 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m0, i64 1, i1 false)
  store i32 10, ptr %v46, align 4
  store ptr %v46, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 %m1, i64 8, i1 false)
  %t0 = call i32 @"??$A1@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v44)
  %t1 = call i32 @"??$A2@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v44)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  store i32 4, ptr %m2, align 4
  %t4 = call i32 @"??$A3@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %v44, ptr %m2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 4, ptr %m3, align 4
  %t7 = call i32 @"??$A4@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %v44, ptr %m3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 1, ptr %m4, align 4
  store i32 2, ptr %m5, align 4
  %t10 = call i32 @"??$A5@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z"(ptr %v47, ptr %m4, ptr %m5)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store i32 4, ptr %m6, align 4
  %t13 = call i32 @"??$A6@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %v44, ptr %m6)
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  store i32 2, ptr %m7, align 4
  store i32 3, ptr %m8, align 4
  %t16 = call i32 @"??$A4@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z"(ptr %v47, ptr %m7, ptr %m8)
  %t17 = mul nsw i32 %t16, 10000000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"??$A1@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 4)
  ret i32 %t1
}

$"??$A1@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A2@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 4)
  ret i32 %t1
}

$"??$A2@AEAV<lambda_1>@?0??run@@YAHXZ@@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A3@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %v22, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.0"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$A3@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A4@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.0"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$A4@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A5@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v51, align 8
  store ptr %a2, ptr %v52, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v52, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.1"(ptr %t0, i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$A5@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A6@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.0"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"??$A6@AEAV<lambda_1>@?0??run@@YAHXZ@H@@YAHAEAV<lambda_1>@?0??run@@YAHXZ@$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$A4@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v51, align 8
  store ptr %a2, ptr %v52, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v52, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"lambda.1"(ptr %t0, i32 %t2, i32 %t4)
  ret i32 %t5
}

$"??$A4@AEAV<lambda_2>@?0??run@@YAHXZ@HH@@YAHAEAV<lambda_2>@?0??run@@YAHXZ@$$QEAH1@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

