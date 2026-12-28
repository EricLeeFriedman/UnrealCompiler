target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v42, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v50 = alloca i8, align 1
  store i8 %a0, ptr %v50, align 1
  %t0 = load i8, ptr %v50, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 8
  %v45 = alloca [16 x i8], align 8
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v53 = alloca [4 x i8], align 4
  store i32 1, ptr %v42, align 4
  store ptr %v42, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %v43, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"?run@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v45)
  store i32 %t1, ptr %v46, align 4
  %t2 = load i32, ptr %v46, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?several@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v45)
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v46, align 4
  %t6 = load i32, ptr %v46, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = call i32 @"?later@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v45)
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v46, align 4
  %t10 = load i32, ptr %v46, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = call i32 @"?qualified@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHAEAU1@@Z"(ptr %v45, ptr %v45)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v46, align 4
  %t14 = load i32, ptr %v46, align 4
  %t15 = call i32 @"lambda.0"(ptr %v45, i32 1)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v46, align 4
  store ptr %v45, ptr %v47, align 8
  %t17 = load i32, ptr %v46, align 4
  %t18 = load ptr, ptr %v47, align 8
  %t19 = call i32 @"lambda.0"(ptr %t18, i32 1)
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v46, align 4
  %t21 = load i32, ptr %v46, align 4
  %t22 = call i32 @"?both@?$Either@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAAHXZ"(ptr %v48)
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"lambda.2"(ptr %v48, i32 3)
  %t25 = add nsw i32 %t23, %t24
  %t26 = getelementptr inbounds i8, ptr %v48, i64 1
  %t27 = call i32 @"lambda.3"(ptr %t26, i8 98)
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v46, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 2, ptr %v53, align 4
  %t29 = load i32, ptr %v46, align 4
  %t30 = mul nsw i32 %t29, 7
  %t31 = call i32 @"?up@?$Outer@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v53)
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"?run@?$Thread@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %v53)
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"?run@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.0"(ptr %t0, i32 %t3)
  ret i32 %t4
}

$"?run@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?several@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"lambda.0"(ptr %t3, i32 2)
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"lambda.0"(ptr %t6, i32 3)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"?several@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 4)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?later@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v21 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.4"(ptr %v21)
  ret i32 %t1
}

$"?later@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?qualified@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHAEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 5)
  ret i32 %t1
}

$"?qualified@?$Thread@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHAEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?both@?$Either@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 1
  %t4 = call i32 @"lambda.3"(ptr %t3, i8 97)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?both@?$Either@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?up@?$Outer@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.5"(ptr %t0, i32 6)
  ret i32 %t1
}

$"?up@?$Outer@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@?$Thread@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.5"(ptr %t0, i32 %t2)
  ret i32 %t3
}

$"?run@?$Thread@V<lambda_4>@?1??run@@YAHXZ@@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

