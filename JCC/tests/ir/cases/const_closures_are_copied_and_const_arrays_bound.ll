target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?failed@@3HA" = dso_local global i32 0, align 4

@"?at@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?is@@YAXHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  %t0 = load i32, ptr @"?at@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?at@@3HA", align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = load i32, ptr %v47, align 4
  %t4 = icmp ne i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr @"?failed@@3HA", align 4
  %t6 = icmp eq i32 %t5, 0
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load i32, ptr @"?at@@3HA", align 4
  store i32 %t8, ptr @"?failed@@3HA", align 4
  br label %L4
L4:
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v50 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [2 x [4 x i8]], align 4
  %v63 = alloca [2 x [4 x i8]], align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %t0 = call ptr @"??0Text@@QEAA@H@Z"(ptr %v50, i32 1)
  %t1 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v51, ptr %v50)
  %t2 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v52, ptr %v51)
  %t3 = call i32 @"lambda.0"(ptr %v52)
  call void @"?is@@YAXHH@Z"(i32 %t3, i32 3)
  %t4 = call ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %v52)
  %t5 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v53, ptr %t4)
  %t6 = call ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %v52)
  %t7 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v54, ptr %t6)
  %t8 = call i32 @"lambda.0"(ptr %v53)
  call void @"?is@@YAXHH@Z"(i32 %t8, i32 4)
  %t9 = call i32 @"lambda.0"(ptr %v54)
  call void @"?is@@YAXHH@Z"(i32 %t9, i32 4)
  %t10 = call ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %v52)
  %t11 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t10)
  %t12 = call i32 @"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0)
  call void @"?is@@YAXHH@Z"(i32 %t12, i32 4)
  call void @"??$back@V<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v52)
  %t13 = call i32 @"lambda.0"(ptr %m1)
  call void @"?is@@YAXHH@Z"(i32 %t13, i32 4)
  call void @"??1Text@@QEAA@XZ"(ptr %m1)
  %t14 = call ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %v52)
  %t15 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v55, ptr %t14)
  %t16 = call i32 @"lambda.1"(ptr %v55)
  call void @"?is@@YAXHH@Z"(i32 %t16, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v57, ptr %v51)
  %t18 = getelementptr inbounds i8, ptr %v57, i64 4
  %t19 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %t18, ptr %v51)
  %t20 = call ptr @"??$give@$$BY01$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAY01$$CBV<lambda_1>@?1??run@@YAHXZ@AEAY01$$CBV0?1??1@YAHXZ@@Z"(ptr %v57)
  %t21 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v58, ptr %t20)
  %t22 = getelementptr inbounds i8, ptr %v58, i64 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 4
  %t24 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %t22, ptr %t23)
  store ptr %v58, ptr %v59, align 8
  %t25 = getelementptr inbounds i8, ptr %v58, i64 4
  store ptr %t25, ptr %v60, align 8
  %t26 = load ptr, ptr %v59, align 8
  %t27 = call i32 @"lambda.0"(ptr %t26)
  %t28 = load ptr, ptr %v60, align 8
  %t29 = call i32 @"lambda.0"(ptr %t28)
  %t30 = add nsw i32 %t27, %t29
  call void @"?is@@YAXHH@Z"(i32 %t30, i32 8)
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v57, i64 %t32
  %t34 = call i32 @"lambda.0"(ptr %t33)
  call void @"?is@@YAXHH@Z"(i32 %t34, i32 3)
  %t35 = call i32 @"lambda.0"(ptr %v52)
  call void @"?is@@YAXHH@Z"(i32 %t35, i32 3)
  %t36 = call ptr @"??$give@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v51)
  %t37 = call ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %v61, ptr %t36)
  %t38 = call i32 @"lambda.0"(ptr %v61)
  call void @"?is@@YAXHH@Z"(i32 %t38, i32 102)
  %t39 = sub nsw i32 0, 1000
  %t40 = call i32 @"lambda.0"(ptr %v51)
  call void @"?is@@YAXHH@Z"(i32 %t40, i32 %t39)
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  %t41 = call ptr @"??0Taken@@QEAA@H@Z"(ptr %v62, i32 1)
  %t42 = getelementptr inbounds i8, ptr %v62, i64 4
  %t43 = call ptr @"??0Taken@@QEAA@H@Z"(ptr %t42, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v63, ptr align 4 %v62, i64 4, i1 false)
  %t44 = getelementptr inbounds i8, ptr %v63, i64 4
  %t45 = getelementptr inbounds i8, ptr %v62, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t44, ptr align 4 %t45, i64 4, i1 false)
  store ptr %v63, ptr %v64, align 8
  %t46 = getelementptr inbounds i8, ptr %v63, i64 4
  store ptr %t46, ptr %v65, align 8
  %t47 = load ptr, ptr %v64, align 8
  %t48 = load i32, ptr %t47, align 4
  %t49 = load ptr, ptr %v65, align 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t48, %t50
  call void @"?is@@YAXHH@Z"(i32 %t51, i32 3)
  %t52 = load i32, ptr @"?failed@@3HA", align 4
  call void @"??1Text@@QEAA@XZ"(ptr %v61)
  %t53 = getelementptr inbounds i8, ptr %v58, i64 4
  call void @"??1Text@@QEAA@XZ"(ptr %t53)
  call void @"??1Text@@QEAA@XZ"(ptr %v58)
  %t54 = getelementptr inbounds i8, ptr %v57, i64 4
  call void @"??1Text@@QEAA@XZ"(ptr %t54)
  call void @"??1Text@@QEAA@XZ"(ptr %v57)
  call void @"??1Text@@QEAA@XZ"(ptr %v55)
  call void @"??1Text@@QEAA@XZ"(ptr %v54)
  call void @"??1Text@@QEAA@XZ"(ptr %v53)
  call void @"??1Text@@QEAA@XZ"(ptr %v52)
  call void @"??1Text@@QEAA@XZ"(ptr %v51)
  call void @"??1Text@@QEAA@XZ"(ptr %v50)
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Text@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  call void @"??1Text@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$back@V<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??$give@$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEBV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z"(ptr %t0)
  %t2 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

$"??$back@V<lambda_1>@?1??run@@YAHXZ@@@YA?AV<lambda_1>@?1??run@@YAHXZ@AEBV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$give@$$BY01$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAY01$$CBV<lambda_1>@?1??run@@YAHXZ@AEAY01$$CBV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$give@$$BY01$$CBV<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAY01$$CBV<lambda_1>@?1??run@@YAHXZ@AEAY01$$CBV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$give@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$give@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = sub nsw i32 0, 1000
  %t6 = load ptr, ptr %v22, align 8
  store i32 %t5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Text@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Taken@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Taken@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

