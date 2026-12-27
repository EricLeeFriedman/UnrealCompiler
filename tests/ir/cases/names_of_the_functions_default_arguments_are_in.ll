target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?text@@YAIPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v13, align 4
  %t4 = mul i32 %t3, 33
  %t5 = load ptr, ptr %v11, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v11, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v13, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v13, align 4
  ret i32 %t10
}

define dso_local ptr @"?name@@YAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  ret ptr %t0
}

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %t0 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.1)
  ret ptr %t0
}

define internal ptr @"lambda.1"(ptr %closure) {
L0:
  ret ptr @.str.2
}

define internal ptr @"lambda.2"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  ret ptr %t0
}

define internal ptr @"lambda.4"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.5)
  %t3 = call i32 @"?text@@YAIPEBD@Z"(ptr %t2)
  %t4 = add i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  store ptr %v35, ptr %m0, align 8
  %t0 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t0
}

define internal ptr @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Q@@QEAA@XZ"(ptr %m0)
  %t1 = load ptr, ptr %m0, align 8
  ret ptr %t1
}

define internal ptr @"lambda.8"(ptr %closure) {
L0:
  %t0 = call ptr @"?f@L@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@XZ@SAPEBDXZ"()
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %v36 = alloca [8 x i8], align 8
  %t0 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.0)
  %t1 = call i32 @"?text@@YAIPEBD@Z"(ptr %t0)
  store i32 %t1, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m3, i64 1, i1 false)
  %t2 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.3)
  store ptr %t2, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m4, i64 8, i1 false)
  %t3 = load i32, ptr %v28, align 4
  %t4 = mul i32 %t3, 31
  %t5 = call ptr @"lambda.0"(ptr %v29)
  %t6 = call i32 @"?text@@YAIPEBD@Z"(ptr %t5)
  %t7 = add i32 %t4, %t6
  store i32 %t7, ptr %v28, align 4
  %t8 = load i32, ptr %v28, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call ptr @"lambda.1"(ptr %v30)
  %t11 = call i32 @"?text@@YAIPEBD@Z"(ptr %t10)
  %t12 = add i32 %t9, %t11
  store i32 %t12, ptr %v28, align 4
  %t13 = load i32, ptr %v28, align 4
  %t14 = mul i32 %t13, 31
  %t15 = call ptr @"lambda.2"(ptr %v31, i32 1, ptr @.str.4)
  %t16 = call i32 @"?text@@YAIPEBD@Z"(ptr %t15)
  %t17 = add i32 %t14, %t16
  store i32 %t17, ptr %v28, align 4
  %t18 = load i32, ptr %v28, align 4
  %t19 = mul i32 %t18, 31
  %t20 = call i32 @"lambda.5"(ptr %v34, i32 2)
  %t21 = add i32 %t19, %t20
  store i32 %t21, ptr %v28, align 4
  %t22 = load i32, ptr %v28, align 4
  %t23 = mul i32 %t22, 31
  %t24 = call ptr @"lambda.4"(ptr %v36)
  %t25 = call i32 @"?text@@YAIPEBD@Z"(ptr %t24)
  %t26 = add i32 %t23, %t25
  store i32 %t26, ptr %v28, align 4
  %t27 = load i32, ptr %v28, align 4
  %t28 = mul i32 %t27, 31
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %m6, i64 1, i1 false)
  %t29 = load i8, ptr %m5, align 1
  %t30 = call ptr @"??$called@V<lambda_6>@?1??run@@YAHXZ@@@YAPEBDV<lambda_6>@?1??run@@YAHXZ@@Z"(i8 %t29)
  %t31 = call i32 @"?text@@YAIPEBD@Z"(ptr %t30)
  %t32 = add i32 %t28, %t31
  store i32 %t32, ptr %v28, align 4
  %t33 = load i32, ptr %v28, align 4
  %t34 = mul i32 %t33, 31
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %m8, i64 1, i1 false)
  %t35 = load i8, ptr %m7, align 1
  %t36 = call ptr @"??$called@V<lambda_7>@?1??run@@YAHXZ@@@YAPEBDV<lambda_7>@?1??run@@YAHXZ@@Z"(i8 %t35)
  %t37 = call i32 @"?text@@YAIPEBD@Z"(ptr %t36)
  %t38 = add i32 %t34, %t37
  store i32 %t38, ptr %v28, align 4
  %t39 = load i32, ptr %v28, align 4
  %t40 = mul i32 %t39, 31
  %t41 = call ptr @"??0Q@@QEAA@XZ"(ptr %m9)
  %t42 = call i32 @"??BQ@@QEAAIXZ"(ptr %m9)
  %t43 = mul i32 %t42, 3
  %t44 = add i32 %t40, %t43
  %t45 = call ptr @"??0Q@@QEAA@H@Z"(ptr %m10, i32 1)
  %t46 = call i32 @"??BQ@@QEAAIXZ"(ptr %m10)
  %t47 = add i32 %t44, %t46
  store i32 %t47, ptr %v28, align 4
  %t48 = load i32, ptr %v28, align 4
  %t49 = urem i32 %t48, 1000000007
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??0Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @.str.6, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$called@V<lambda_6>@?1??run@@YAHXZ@@@YAPEBDV<lambda_6>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = call ptr @"lambda.7"(ptr %v17)
  ret ptr %t0
}

$"??$called@V<lambda_6>@?1??run@@YAHXZ@@@YAPEBDV<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"?f@L@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@XZ@SAPEBDXZ"() comdat {
L0:
  %t0 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.7)
  ret ptr %t0
}

$"?f@L@?1???R<lambda_7>@?1??run@@YAHXZ@QEBA@XZ@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$called@V<lambda_7>@?1??run@@YAHXZ@@@YAPEBDV<lambda_7>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v17 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = call ptr @"lambda.8"(ptr %v17)
  ret ptr %t0
}

$"??$called@V<lambda_7>@?1??run@@YAHXZ@@@YAPEBDV<lambda_7>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BQ@@QEAAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.8)
  %t1 = call i32 @"?text@@YAIPEBD@Z"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 @"?text@@YAIPEBD@Z"(ptr %t3)
  %t5 = add i32 %t1, %t4
  ret i32 %t5
}

$"??BQ@@QEAAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"?name@@YAPEBDPEBD@Z"(ptr @.str.9)
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Q@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.1 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.5 = private unnamed_addr constant [11 x i8] c"operator()\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"Q\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.8 = private unnamed_addr constant [22 x i8] c"operator unsigned int\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"Q\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

