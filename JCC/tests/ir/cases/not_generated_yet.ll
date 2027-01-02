target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kept@@YAHXZ"() {
L0:
  %v25 = alloca [2 x [4 x i8]], align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v25, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v25, i64 4
  call void @"??1Kept@@QEAA@XZ"(ptr %t4)
  call void @"??1Kept@@QEAA@XZ"(ptr %v25)
  ret i32 %t3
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
  %t2 = load i32, ptr %t1, align 1
  %t3 = and i32 %t2, -8
  %t4 = and i32 1, 7
  %t5 = shl i32 %t4, 0
  %t6 = or i32 %t3, %t5
  store i32 %t6, ptr %t1, align 1
  %t7 = load i32, ptr %t1, align 1
  %t8 = and i32 %t7, -249
  %t9 = and i32 2, 31
  %t10 = shl i32 %t9, 3
  %t11 = or i32 %t8, %t10
  store i32 %t11, ptr %t1, align 1
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Made@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 98, i16 99, i16 0], align 2

@"static.41.0" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

