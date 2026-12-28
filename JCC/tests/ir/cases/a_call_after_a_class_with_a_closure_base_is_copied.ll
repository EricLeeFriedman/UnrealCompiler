target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v50, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 8
  %v55 = alloca i32, align 4
  store i32 3, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %m0, i64 4, i1 false)
  store ptr %v50, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v51, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  %t2 = call i32 @"??$use@US@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v53, i64 8, i1 false)
  %t3 = load i64, ptr %m3, align 8
  %t4 = call i32 @"??$use@US@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %t3)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t2, %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v51, i64 4, i1 false)
  %t7 = load i32, ptr %m4, align 4
  %t8 = call i32 @"??$use@UP@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %t7)
  %t9 = mul nsw i32 %t8, 5
  %t10 = add nsw i32 %t6, %t9
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %v53, i64 8, i1 false)
  %t11 = load i64, ptr %m5, align 8
  %t12 = call i32 @"??$use@UP@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %t11)
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v55, align 4
  %t15 = load i32, ptr %v55, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = load i32, ptr @"?made@@3HA", align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr @"?ended@@3HA", align 4
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$use@US@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [2 x [4 x i8]], align 4
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v40, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v43, i32 %t0)
  %t2 = call ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v43)
  call void @"??$give@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v43)
  %t3 = call i32 @"??$take@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %m1)
  store i32 %t3, ptr %v45, align 4
  %t4 = call ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v46, ptr %v44)
  call void @"??$give@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %v47, ptr %v46)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v48, ptr %v43)
  %t6 = getelementptr inbounds i8, ptr %v48, i64 4
  call void @"??$give@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %t6, ptr %v47)
  %t7 = load i32, ptr %v45, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v48, i64 %t10
  %t12 = call i32 @"lambda.0"(ptr %t11, i32 1)
  %t13 = add nsw i32 %t8, %t12
  %t14 = getelementptr inbounds i8, ptr %v48, i64 4
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %t14)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v48)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v47)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v46)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v44)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v43)
  ret i32 %t13
}

$"??$use@US@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@US@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [2 x [8 x i8]], align 8
  store i64 %a0, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v40, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v43, i64 %t0)
  %t2 = call ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v44, ptr %v43)
  call void @"??$give@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %v43)
  %t3 = call i32 @"??$take@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %m1)
  store i32 %t3, ptr %v45, align 4
  %t4 = call ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v46, ptr %v44)
  call void @"??$give@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %v47, ptr %v46)
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 16, i1 false)
  %t5 = call ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %v48, ptr %v43)
  %t6 = getelementptr inbounds i8, ptr %v48, i64 8
  call void @"??$give@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %t6, ptr %v47)
  %t7 = load i32, ptr %v45, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v48, i64 %t10
  %t12 = call i32 @"lambda.1"(ptr %t11, i32 1)
  %t13 = add nsw i32 %t8, %t12
  %t14 = getelementptr inbounds i8, ptr %v48, i64 8
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %t14)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v48)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v47)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v46)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v44)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v43)
  ret i32 %t13
}

$"??$use@US@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@UP@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [2 x [4 x i8]], align 4
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v40, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??0?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v43, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %v43, i64 4, i1 false)
  call void @"??$give@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %v43)
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"??$take@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(i32 %t2)
  store i32 %t3, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v46, ptr align 4 %v44, i64 4, i1 false)
  call void @"??$give@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %v47, ptr %v46)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %v43, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v48, i64 4
  call void @"??$give@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %t4, ptr %v47)
  %t5 = load i32, ptr %v45, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v48, i64 %t8
  %t10 = call i32 @"lambda.0"(ptr %t9, i32 1)
  %t11 = add nsw i32 %t6, %t10
  %t12 = getelementptr inbounds i8, ptr %v48, i64 4
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %t12)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v48)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v47)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v46)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v44)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v43)
  ret i32 %t11
}

$"??$use@UP@@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@UP@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [2 x [8 x i8]], align 8
  store i64 %a0, ptr %v40, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v40, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call ptr @"??0?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v43, i64 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %v43, i64 8, i1 false)
  call void @"??$give@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %v43)
  %t2 = load i64, ptr %m1, align 8
  %t3 = call i32 @"??$take@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(i64 %t2)
  store i32 %t3, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %v44, i64 8, i1 false)
  call void @"??$give@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %v47, ptr %v46)
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 %v43, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v48, i64 8
  call void @"??$give@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %t4, ptr %v47)
  %t5 = load i32, ptr %v45, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v48, i64 %t8
  %t10 = call i32 @"lambda.1"(ptr %t9, i32 1)
  %t11 = add nsw i32 %t6, %t10
  %t12 = getelementptr inbounds i8, ptr %v48, i64 8
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %t12)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v48)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v47)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v46)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v44)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v43)
  ret i32 %t11
}

$"??$use@UP@@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v17, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t2, i64 4, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??0?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$give@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 2)
  call void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$take@U?$S@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_1>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$S@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v17, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??0?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$give@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$S@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0, i32 2)
  call void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$take@U?$S@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$S@V<lambda_2>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$S@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v26, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"??$give@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_1>@?1??run@@YAHXZ@@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = call i32 @"lambda.0"(ptr %v34, i32 2)
  call void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v34)
  ret i32 %t0
}

$"??$take@U?$P@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_1>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$P@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v26, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$give@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 8, i1 false)
  ret void
}

$"??$give@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YA?AU?$P@V<lambda_2>@?1??run@@YAHXZ@@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(i64 %a0) comdat {
L0:
  %v34 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v34, align 8
  %t0 = call i32 @"lambda.1"(ptr %v34, i32 2)
  call void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %v34)
  ret i32 %t0
}

$"??$take@U?$P@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHU?$P@V<lambda_2>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$P@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

