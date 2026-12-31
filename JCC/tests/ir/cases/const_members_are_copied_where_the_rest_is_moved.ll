target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v37 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [4 x i8], align 1
  %v43 = alloca [4 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i32 0, ptr %v37, align 4
  %t0 = call ptr @"??0Mv@@QEAA@XZ"(ptr %v38)
  %t1 = call ptr @"??0Mv@@QEAA@XZ"(ptr %v39)
  %t2 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v38)
  call void @"??$add@V<lambda_1>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0)
  %t3 = load i32, ptr %v37, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = call i32 @"?took@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v37, align 4
  %t7 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v39)
  call void @"??$add@V<lambda_2>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m1)
  %t8 = load i32, ptr %v37, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = call i32 @"?took@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v37, align 4
  %t12 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v38)
  call void @"??$add@V<lambda_3>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %m2)
  %t13 = load i32, ptr %v37, align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = call i32 @"?took@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v37, align 4
  %t17 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %v41, ptr %v39)
  %t18 = call i32 @"?took@@YAHXZ"()
  %t19 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v41)
  call void @"??$add@V<lambda_5>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %m3)
  %t20 = load i32, ptr %v37, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = call i32 @"?took@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v37, align 4
  %t24 = call ptr @"??0Mv@@QEAA@XZ"(ptr %v42)
  %t25 = getelementptr inbounds i8, ptr %v42, i64 1
  %t26 = call ptr @"??0Mv@@QEAA@XZ"(ptr %t25)
  %t27 = getelementptr inbounds i8, ptr %v42, i64 2
  %t28 = call ptr @"??0Mv@@QEAA@XZ"(ptr %t27)
  %t29 = getelementptr inbounds i8, ptr %t27, i64 1
  %t30 = call ptr @"??0Mv@@QEAA@XZ"(ptr %t29)
  %t31 = call ptr @"??0Two@@QEAA@$$QEAU0@@Z"(ptr %v43, ptr %v42)
  %t32 = load i32, ptr %v37, align 4
  %t33 = mul nsw i32 %t32, 5
  %t34 = call i32 @"?took@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v37, align 4
  %t36 = call ptr @"??0Mv@@QEAA@XZ"(ptr %v44)
  call void @"?t@H@@QEBAXXZ"(ptr %v44)
  %t37 = load i32, ptr %v37, align 4
  %t38 = mul nsw i32 %t37, 7
  %t39 = call i32 @"?took@@YAHXZ"()
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v37, align 4
  call void @"?u@H@@QEAAXXZ"(ptr %v44)
  %t41 = load i32, ptr %v37, align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = call i32 @"?took@@YAHXZ"()
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v37, align 4
  %t45 = load i32, ptr %v37, align 4
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0Two@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 1
  %t2 = getelementptr inbounds i8, ptr %other, i64 1
  %t3 = call ptr @"??0Mv@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 2
  %t5 = getelementptr inbounds i8, ptr %other, i64 2
  %t6 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 1
  %t8 = getelementptr inbounds i8, ptr %t5, i64 1
  %t9 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??0Two@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Mv@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Mv@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mv@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@V<lambda_1>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_1>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"?took@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  %t0 = load i32, ptr @"?log@@3HA", align 4
  store i32 %t0, ptr %v35, align 4
  store i32 0, ptr @"?log@@3HA", align 4
  %t1 = load i32, ptr %v35, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$add@V<lambda_2>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@$$QEAU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_2>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@V<lambda_3>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@$$QEAU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_3>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@V<lambda_5>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_5>@?1??run@@YAHXZ@@@YAX$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define internal void @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  ret void
}

define linkonce_odr dso_local void @"?t@H@@QEBAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$add@V<lambda_1>@?1??t@H@@QEBAXXZ@@@YAX$$QEAV<lambda_1>@?1??t@H@@QEBAXXZ@@Z"(ptr %m0)
  ret void
}

$"?t@H@@QEBAXXZ" = comdat any

define internal void @"lambda.6"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  ret void
}

define linkonce_odr dso_local void @"?u@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @"??$add@V<lambda_1>@?1??u@H@@QEAAXXZ@@@YAX$$QEAV<lambda_1>@?1??u@H@@QEAAXXZ@@Z"(ptr %m0)
  ret void
}

$"?u@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mv@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr @"?log@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mv@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@V<lambda_1>@?1??t@H@@QEBAXXZ@@@YAX$$QEAV<lambda_1>@?1??t@H@@QEBAXXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@AEBU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_1>@?1??t@H@@QEBAXXZ@@@YAX$$QEAV<lambda_1>@?1??t@H@@QEBAXXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@V<lambda_1>@?1??u@H@@QEAAXXZ@@@YAX$$QEAV<lambda_1>@?1??u@H@@QEAAXXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call ptr @"??0Mv@@QEAA@$$QEAU0@@Z"(ptr %v23, ptr %t0)
  ret void
}

$"??$add@V<lambda_1>@?1??u@H@@QEAAXXZ@@@YAX$$QEAV<lambda_1>@?1??u@H@@QEAAXXZ@@Z" = comdat any

