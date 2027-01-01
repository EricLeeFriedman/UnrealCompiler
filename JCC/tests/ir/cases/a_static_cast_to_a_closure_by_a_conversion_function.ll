target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [1 x i8], align 1
  %v43 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca ptr, align 8
  store i32 3, ptr %v39, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %m1, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %v43, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v45, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v43, i64 4, i1 false)
  %t2 = call ptr @"??B?$Box@V<lambda_2>@?1??run@@YAHXZ@@@QEAAAEAV<lambda_2>@?1??run@@YAHXZ@XZ"(ptr %v45)
  store ptr %t2, ptr %v46, align 8
  call void @"lambda.0"(ptr %v40, ptr sret([4 x i8]) align 4 %m3, i32 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  call void @"lambda.0"(ptr %v40, ptr sret([4 x i8]) align 4 %m5, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %m5, i64 4, i1 false)
  %t4 = load i32, ptr %m4, align 4
  %t5 = call i32 @"??$both@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??run@@YAHXZ@QEBA@H@Z@0@Z"(i32 %t4, i32 %t3)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v46, align 8
  %t8 = call i32 @"lambda.1"(ptr %t7, i32 2)
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v46, align 8
  %t11 = icmp eq ptr %t10, %v45
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??B?$Box@V<lambda_2>@?1??run@@YAHXZ@@@QEAAAEAV<lambda_2>@?1??run@@YAHXZ@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Box@V<lambda_2>@?1??run@@YAHXZ@@@QEAAAEAV<lambda_2>@?1??run@@YAHXZ@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??run@@YAHXZ@QEBA@H@Z@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %v31, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v32, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  store ptr %v35, ptr %v36, align 8
  store ptr %v35, ptr %v37, align 8
  %t1 = call i32 @"?next@Cursor@?$View@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAHH@Z"(ptr %v36, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v37, align 8
  %t4 = call ptr @"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEBAAEBV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ"(ptr %t3)
  %t5 = call i32 @"lambda.2"(ptr %t4, i32 1)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$both@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@YAHV<lambda_1>@?1???R0?1??run@@YAHXZ@QEBA@H@Z@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?next@Cursor@?$View@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAAEAV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ"(ptr %t1)
  store ptr %t2, ptr %v29, align 8
  %t3 = load ptr, ptr %v29, align 8
  %t4 = load i32, ptr %v27, align 4
  %t5 = call i32 @"lambda.2"(ptr %t3, i32 %t4)
  ret i32 %t5
}

$"?next@Cursor@?$View@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEBAAEBV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEBAAEBV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAAEAV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Box@V<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@@@QEAAAEAV<lambda_1>@?1???R1?1??run@@YAHXZ@QEBA@H@Z@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

