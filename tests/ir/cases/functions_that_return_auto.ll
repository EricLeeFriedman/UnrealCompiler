target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YA@H@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local ptr @"?f5@@YA@AEAH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

define dso_local i32 @"?p1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YA@H@Z"(i32 2)
  ret i32 %t0
}

define dso_local i32 @"?p2@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  store i32 4, ptr %v31, align 4
  %t0 = call i32 @"?f2@@YA@AEBH@Z"(ptr %v31)
  ret i32 %t0
}

define dso_local i32 @"?p3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f3@H@@YA?A_PH@Z"(i32 5)
  ret i32 %t0
}

define dso_local i32 @"?p4@@YAHAEAY02H@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call ptr @"??$f4@AEAY02H@@YA?A_PAEAY02H@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?p5@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  store i32 6, ptr %v36, align 4
  %t0 = call ptr @"?f5@@YA@AEAH@Z"(ptr %v36)
  store i32 7, ptr %t0, align 4
  %t1 = load i32, ptr %v36, align 4
  ret i32 %t1
}

define dso_local i32 @"?p6@@YAHXZ"() {
L0:
  %v38 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 4, i1 false)
  store i32 8, ptr %v38, align 4
  %t0 = call i32 @"?get@S@@QEBA@XZ"(ptr %v38)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  store i32 4, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 6, ptr %t1, align 4
  %t2 = call i32 @"?p1@@YAHXZ"()
  %t3 = call i32 @"?p2@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?p3@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?p4@@YAHAEAY02H@Z"(ptr %v40)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?p5@@YAHXZ"()
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?p6@@YAHXZ"()
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"?f2@@YA@AEBH@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f2@@YA@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  ret i32 %t0
}

$"??$f3@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f4@AEAY02H@@YA?A_PAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  ret ptr %t0
}

$"??$f4@AEAY02H@@YA?A_PAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@S@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@S@@QEBA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

