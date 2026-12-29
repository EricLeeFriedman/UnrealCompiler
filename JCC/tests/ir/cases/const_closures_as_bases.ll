target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?three@@3HA" = dso_local global i32 3, align 4

@"?adds_one@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v15, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?three@@3HA", align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v54 = alloca [1 x i8], align 1
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v62 = alloca [8 x i8], align 4
  %v63 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$ByConstRef@$$CBV<lambda_1>@adds_one@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_one@?A0x74C3D617@@@Z"(ptr %v54, ptr @"?adds_one@@3V<lambda_1>@0?A0x74C3D617@@B")
  %t1 = call ptr @"??0?$ByConstRef@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %v55, ptr @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B")
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %v55, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B", i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$ByValue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@V<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %v57, i32 %t2)
  %t4 = call ptr @"??0?$ByRvalue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@$$QEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %v58, ptr @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B")
  %t5 = load i32, ptr @"?three@@3HA", align 4
  %t6 = mul nsw i32 %t5, 3
  store i32 %t6, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %m1, i64 4, i1 false)
  %t7 = call ptr @"??0?$Both@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z"(ptr %v62, ptr @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v59)
  %t8 = call ptr @"??0?$Each@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z"(ptr %v63, ptr @"?adds_three@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v59)
  %t9 = call i32 @"lambda.2"(ptr %v54, i32 1)
  %t10 = call i32 @"lambda.0"(ptr %v55, i32 2)
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.0"(ptr %v56, i32 3)
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"lambda.0"(ptr %v57, i32 4)
  %t17 = getelementptr inbounds i8, ptr %v57, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = mul nsw i32 %t19, 7
  %t21 = add nsw i32 %t15, %t20
  %t22 = call i32 @"lambda.0"(ptr %v58, i32 5)
  %t23 = mul nsw i32 %t22, 11
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"lambda.0"(ptr %v62, i32 6)
  %t26 = getelementptr inbounds i8, ptr %v62, i64 4
  %t27 = call i32 @"lambda.1"(ptr %t26, ptr @.str.0)
  %t28 = add nsw i32 %t25, %t27
  %t29 = mul nsw i32 %t28, 13
  %t30 = add nsw i32 %t24, %t29
  %t31 = call i32 @"lambda.0"(ptr %v63, i32 7)
  %t32 = getelementptr inbounds i8, ptr %v63, i64 4
  %t33 = call i32 @"lambda.1"(ptr %t32, ptr @.str.0)
  %t34 = add nsw i32 %t31, %t33
  %t35 = mul nsw i32 %t34, 17
  %t36 = add nsw i32 %t30, %t35
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??0?$ByConstRef@$$CBV<lambda_1>@adds_one@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_one@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ByConstRef@$$CBV<lambda_1>@adds_one@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_one@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ByConstRef@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ByConstRef@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ByValue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@V<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v28, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ByValue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@V<lambda_1>@adds_three@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ByRvalue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@$$QEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v34, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$ByRvalue@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@@@QEAA@$$QEBV<lambda_1>@adds_three@?A0x74C3D617@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Both@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load ptr, ptr %v44, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Both@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Each@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = load ptr, ptr %v66, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Each@$$CBV<lambda_1>@adds_three@?A0x74C3D617@@$$CBV1?1??run@@YAHXZ@@@QEAA@AEBV<lambda_1>@adds_three@?A0x74C3D617@@AEBV1?1??run@@YAHXZ@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

