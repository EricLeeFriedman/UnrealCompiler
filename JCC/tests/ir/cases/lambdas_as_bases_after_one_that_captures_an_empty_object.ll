target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v57 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v60 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v62 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v62, align 4
  ret i32 1
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v65 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i16 %a0) {
L0:
  %v66 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v66, align 2
  ret i32 1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  ret i32 %t0
}

define internal i32 @"lambda.10"(ptr %closure, i16 %a0) {
L0:
  %v70 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v70, align 2
  ret i32 1
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

define internal i32 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v72 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v52, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load ptr, ptr %v54, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i16 @"lambda.13"(ptr %closure, i16 %a0) {
L0:
  %v75 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v75, align 2
  %t0 = load i16, ptr %v75, align 2
  ret i16 %t0
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  ret i32 %t0
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v74 = alloca ptr, align 8
  %v77 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v74, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v77, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"lambda.12"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 25
  %t2 = load i32, ptr %v80, align 4
  %t3 = call i32 @"lambda.14"(ptr %t1, i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 2
  %t2 = load i32, ptr %v82, align 4
  %t3 = call i32 @"lambda.1"(ptr %t1, i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [16 x i8], align 4
  %m14 = alloca [16 x i8], align 4
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [20 x i8], align 4
  %m18 = alloca [1 x i8], align 1
  %m19 = alloca [1 x i8], align 1
  %m20 = alloca [24 x i8], align 4
  %m21 = alloca [24 x i8], align 4
  %m22 = alloca [28 x i8], align 4
  %m23 = alloca [2 x i8], align 1
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  %v54 = alloca [3 x i32], align 4
  %v55 = alloca double, align 8
  %v56 = alloca [2 x i8], align 1
  %v59 = alloca [8 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v67 = alloca [8 x i8], align 4
  %v71 = alloca [20 x i8], align 4
  %v74 = alloca [24 x i8], align 4
  %v76 = alloca [28 x i8], align 4
  %v79 = alloca [32 x i8], align 4
  %v81 = alloca [8 x i8], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca [9 x i32], align 4
  %v85 = alloca i32, align 4
  store i32 3, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 12, i1 false)
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v55, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v56, i8 0, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v52, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v56, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v52, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m2, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v59, i64 4
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %m3, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v53, align 4
  store i32 %t3, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m6, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 8, i1 false)
  %t4 = load i32, ptr %v53, align 4
  store i32 %t4, ptr %m8, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m8, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m11, ptr align 1 %m12, i64 1, i1 false)
  %t5 = load i8, ptr %m11, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m14, ptr align 1 %v54, i64 12, i1 false)
  %t6 = getelementptr inbounds i8, ptr %m14, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t6, ptr align 1 %v52, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m13, ptr align 4 %m14, i64 16, i1 false)
  %t7 = call ptr @"??0?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@QEAA@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@Z"(ptr %v71, ptr %m13, i8 %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m15, ptr align 1 %m16, i64 1, i1 false)
  %t8 = load i8, ptr %m15, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m17, ptr align 4 %v71, i64 20, i1 false)
  %t9 = call ptr @"??0?$Two@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@@QEAA@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@Z"(ptr %v74, ptr %m17, i8 %t8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m18, ptr align 1 %m19, i64 1, i1 false)
  %t10 = load i8, ptr %m18, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m21, ptr align 1 %v74, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %m21, i64 24, i1 false)
  %t11 = call ptr @"??0?$Two@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@@QEAA@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@Z"(ptr %v76, ptr %m20, i8 %t10)
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m22, ptr align 1 %v76, i64 28, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v79, ptr align 1 %m22, i64 28, i1 false)
  %t12 = getelementptr inbounds i8, ptr %v79, i64 28
  store i32 4, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m23, ptr align 1 %v56, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v81, ptr align 1 %m23, i64 2, i1 false)
  %t13 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 4, ptr %t13, align 4
  store i32 0, ptr %v83, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v84, i8 0, i64 36, i1 false)
  %t14 = trunc i64 2 to i32
  store i32 %t14, ptr %v84, align 4
  %t15 = getelementptr inbounds i8, ptr %v84, i64 4
  %t16 = trunc i64 8 to i32
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v84, i64 8
  %t18 = trunc i64 4 to i32
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v84, i64 12
  %t20 = trunc i64 8 to i32
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v84, i64 16
  %t22 = trunc i64 20 to i32
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v84, i64 20
  %t24 = trunc i64 24 to i32
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v84, i64 24
  %t26 = trunc i64 28 to i32
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v84, i64 28
  %t28 = trunc i64 32 to i32
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v84, i64 32
  %t30 = trunc i64 8 to i32
  store i32 %t30, ptr %t29, align 4
  store ptr %v84, ptr %m24, align 8
  %t31 = getelementptr inbounds i8, ptr %v84, i64 36
  store ptr %t31, ptr %m25, align 8
  br label %L1
L1:
  %t32 = load ptr, ptr %m24, align 8
  %t33 = load ptr, ptr %m25, align 8
  %t34 = icmp ne ptr %t32, %t33
  br i1 %t34, label %L2, label %L4
L2:
  %t35 = load ptr, ptr %m24, align 8
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %v85, align 4
  %t37 = load i32, ptr %v83, align 4
  %t38 = mul nsw i32 %t37, 7
  %t39 = load i32, ptr %v85, align 4
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v83, align 4
  br label %L3
L3:
  %t41 = load ptr, ptr %m24, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  store ptr %t42, ptr %m24, align 8
  br label %L1
L4:
  %t43 = load i32, ptr %v83, align 4
  %t44 = and i32 %t43, 1048575
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??0?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@QEAA@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store i8 %a1, ptr %v49, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@QEAA@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Two@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@@QEAA@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store i8 %a1, ptr %v49, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 20, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Two@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@@QEAA@U?$Two@V<lambda_12>@?1??run@@YAHXZ@V<lambda_13>@?1??2@YAHXZ@@@V<lambda_14>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Two@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@@QEAA@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store i8 %a1, ptr %v49, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v48, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t1, i64 24, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Two@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@@QEAA@V<lambda_15>@?1??run@@YAHXZ@V<lambda_16>@?1??2@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

