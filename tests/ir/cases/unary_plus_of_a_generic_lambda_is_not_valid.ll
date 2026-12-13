target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %t0 = call i32 @"??$pick@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m0)
  store i32 %t0, ptr %v41, align 4
  %t1 = call i32 @"??$pick@V<lambda_2>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %m1)
  store i32 %t1, ptr %v43, align 4
  %t2 = call i32 @"??$pick@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z"(ptr %m2)
  store i32 %t2, ptr %v45, align 4
  store i32 4, ptr %v48, align 4
  %t3 = load i32, ptr %v48, align 4
  store i32 %t3, ptr %m3, align 4
  %t4 = call i32 @"??$pick@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z"(ptr %m3)
  store i32 %t4, ptr %v49, align 4
  %t5 = load i32, ptr %v41, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v43, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v45, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v49, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$pick@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$kind@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$pick@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_2>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$kind@XH@@YAHP6AXH@Z@Z"(ptr @"lambda.1.invoke")
  ret i32 %t1
}

$"??$pick@V<lambda_2>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$kind@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$pick@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$kind@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$pick@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

$"??$kind@V<lambda_1>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@XH@@YAHP6AXH@Z@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 2
}

$"??$kind@XH@@YAHP6AXH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

$"??$kind@V<lambda_3>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_3>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

$"??$kind@V<lambda_4>@?0??run@@YAHXZ@@@YAH$$QEAV<lambda_4>@?0??run@@YAHXZ@@Z" = comdat any

define internal void @"lambda.1.invoke"(i32 %a0) {
L0:
  call void @"lambda.1"(ptr null, i32 %a0)
  ret void
}

