target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gen@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?gen@@3V<lambda_1>@0@B" = comdat any

define dso_local i32 @"?fi@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 1
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BA@@QEBAP6AHH@ZXZ"(ptr %v37)
  %t1 = icmp eq ptr %t0, @"lambda.0.invoke"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@@QEAAP6AHH@ZXZ"(ptr %v40)
  %t1 = icmp eq ptr %t0, @"lambda.2.invoke"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v42 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@@QEAAP6AHH@ZXZ"(ptr %v42)
  %t1 = icmp ne ptr @"lambda.2.invoke", %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$g@UA@@@@YAHAEAUA@@@Z"(ptr %v44)
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$h@UB@@@@YA_NAEAUB@@@Z"(ptr %v46)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v48 = alloca [1 x i8], align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  ret i32 1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@@QEAAP6AHH@ZXZ"(ptr %v51)
  %t1 = icmp ne ptr @"lambda.3.invoke", %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca i32, align 4
  store i32 0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v54, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v54, align 4
  %t8 = load i32, ptr %v54, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v54, align 4
  %t12 = load i32, ptr %v54, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v54, align 4
  %t16 = load i32, ptr %v54, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v54, align 4
  %t20 = load i32, ptr %v54, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v54, align 4
  %t24 = load i32, ptr %v54, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v54, align 4
  %t28 = load i32, ptr %v54, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??BA@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??BA@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??BB@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@UA@@@@YAHAEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@UA@@@@YAHAEAUA@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$h@UB@@@@YA_NAEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call ptr @"??BB@@QEAAP6AHH@ZXZ"(ptr %t0)
  %t2 = icmp eq ptr %t1, @"lambda.2.invoke"
  ret i1 %t2
}

$"??$h@UB@@@@YA_NAEAUB@@@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

