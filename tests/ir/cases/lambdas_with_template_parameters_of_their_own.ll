target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHAEAU?$Base@D@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define internal ptr @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = trunc i32 %t2 to i8
  %t4 = call ptr @"?Append@?$Base@D@@QEAAAEAU1@D@Z"(ptr %t0, i8 %t3)
  %t5 = load ptr, ptr %v30, align 8
  ret ptr %t5
}

define internal ptr @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = trunc i32 %t2 to i16
  %t4 = call ptr @"?Append@?$Base@F@@QEAAAEAU1@F@Z"(ptr %t0, i16 %t3)
  %t5 = load ptr, ptr %v30, align 8
  ret ptr %t5
}

define internal i8 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i32 %t1 to i8
  store i8 %t2, ptr %v34, align 1
  %t3 = load i8, ptr %v34, align 1
  %t4 = load ptr, ptr %v33, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t3 to i32
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = trunc i32 %t8 to i8
  ret i8 %t9
}

define internal i64 @"lambda.6"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = load ptr, ptr %v39, align 8
  store i64 %t2, ptr %t3, align 8
  ret i64 8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v35 = alloca [1 x i8], align 1
  %v40 = alloca [9 x i8], align 1
  %v41 = alloca [2 x i8], align 2
  %v42 = alloca i8, align 1
  %v43 = alloca i64, align 8
  %v44 = alloca i32, align 4
  store i32 3, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %m0, i64 4, i1 false)
  %t1 = load i32, ptr %v27, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %m1, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 9, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v41, i8 0, i64 2, i1 false)
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %v42, align 1
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %v43, align 8
  %t4 = call ptr @"lambda.3"(ptr %v28, ptr %v40)
  %t5 = call i32 @"?use@@YAHAEAU?$Base@D@@@Z"(ptr %t4)
  store i32 %t5, ptr %v44, align 4
  %t6 = call ptr @"lambda.4"(ptr %v28, ptr %v41)
  %t7 = trunc i32 4 to i16
  %t8 = call ptr @"?Append@?$Base@F@@QEAAAEAU1@F@Z"(ptr %t6, i16 %t7)
  %t9 = load i32, ptr %v44, align 4
  %t10 = load i16, ptr %v41, align 2
  %t11 = sext i16 %t10 to i32
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i8 @"lambda.5"(ptr %v31, ptr %v42)
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  store i32 7, ptr %m3, align 4
  %t16 = call i64 @"lambda.6"(ptr %v35, ptr %m3, ptr %v43)
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i64, ptr %v43, align 8
  %t20 = trunc i64 %t19 to i32
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"?Append@?$Base@D@@QEAAAEAU1@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v16, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load i8, ptr %v16, align 1
  %t3 = sext i8 %t1 to i32
  %t4 = sext i8 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %this.addr, align 8
  store i8 %t6, ptr %t7, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"?Append@?$Base@D@@QEAAAEAU1@D@Z" = comdat any

define linkonce_odr dso_local ptr @"?Append@?$Base@F@@QEAAAEAU1@F@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v16, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = load i16, ptr %v16, align 2
  %t3 = sext i16 %t1 to i32
  %t4 = sext i16 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i32 %t5 to i16
  %t7 = load ptr, ptr %this.addr, align 8
  store i16 %t6, ptr %t7, align 2
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"?Append@?$Base@F@@QEAAAEAU1@F@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

