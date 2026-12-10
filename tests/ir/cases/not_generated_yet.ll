target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kept@@YAHXZ"() {
L0:
  %v25 = alloca [2 x [4 x i8]], align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v25, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v25, i64 4
  call void @"??1Kept@@QEAA@XZ"(ptr %t5)
  call void @"??1Kept@@QEAA@XZ"(ptr %v25)
  ret i32 %t4
}

define dso_local i32 @"?made@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Made@@QEAA@XZ"(ptr %v27)
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = sext i3 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?owned@@YAHUOwner@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local ptr @"?text@@YAPEB_WXZ"() {
L0:
  ret ptr @.str.0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?closure@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v39)
  ret i32 %t1
}

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.41.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.41.0", align 4
  %t2 = load i32, ptr @"static.41.0", align 4
  ret i32 %t2
}

define dso_local i32 @"?fine@@YAHH@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?fine@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local void @"??1Kept@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Kept@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 1 to i8
  %t3 = load i8, ptr %t1, align 1
  %t4 = and i8 %t3, -8
  %t5 = and i8 %t2, 7
  %t6 = shl i8 %t5, 0
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr %t1, align 1
  %t8 = trunc i32 2 to i8
  %t9 = load i8, ptr %t1, align 1
  %t10 = and i8 %t9, -249
  %t11 = and i8 %t8, 31
  %t12 = shl i8 %t11, 3
  %t13 = or i8 %t10, %t12
  store i8 %t13, ptr %t1, align 1
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Made@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@"static.41.0" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

