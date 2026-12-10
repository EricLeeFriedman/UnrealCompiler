target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?touch@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  ret void
}

define dso_local void @"?nothing@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  call void @"?nothing@@YAXXZ"()
  %t0 = call i32 @"??$make@X$$V@@YAHXZ"()
  %t1 = call i32 @"??$make@H$$V@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  store i32 5, ptr %m0, align 4
  %t3 = call i32 @"??$make@JH@@YAH$$QEAH@Z"(ptr %m0)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v30, align 4
  %t5 = load i32, ptr %v30, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"??$value@H$$V@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  store i32 7, ptr %m1, align 4
  %t10 = call i32 @"??$value@HH@@YAH$$QEAH@Z"(ptr %m1)
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr @"?calls@@3HA", align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  store double 0x4004000000000000, ptr %m2, align 8
  %t15 = call double @"??$value@NN@@YAN$$QEAN@Z"(ptr %m2)
  %t16 = sitofp i32 2 to double
  %t17 = fmul double %t15, %t16
  %t18 = fptosi double %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define linkonce_odr dso_local i32 @"??$make@X$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$launch@V<lambda_1>@?0???$make@X$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@X$$V@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

$"??$make@X$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$make@H$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$launch@V<lambda_1>@?0???$make@H$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@H$$V@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t0
}

$"??$make@H$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$make@JH@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"??$launch@V<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@@YAH$$QEAV<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@Z"(ptr %m0)
  ret i32 %t1
}

$"??$make@JH@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$value@H$$V@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$value@H$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$value@HH@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$value@HH@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local double @"??$value@NN@@YAN$$QEAN@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

$"??$value@NN@@YAN$$QEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$launch@V<lambda_1>@?0???$make@X$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@X$$V@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  call void @"lambda.0"(ptr %t0)
  ret i32 1
}

$"??$launch@V<lambda_1>@?0???$make@X$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@X$$V@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$launch@V<lambda_1>@?0???$make@H$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@H$$V@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  ret i32 1
}

$"??$launch@V<lambda_1>@?0???$make@H$$V@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0???$make@H$$V@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$launch@V<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@@YAH$$QEAV<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0)
  ret i32 1
}

$"??$launch@V<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@@YAH$$QEAV<lambda_1>@?0???$make@JH@@YAH$$QEAH@Z@@Z" = comdat any

