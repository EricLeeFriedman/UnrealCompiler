target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"??BZero@@QEBAHXZ"(ptr %v25)
  store i32 %t0, ptr %v26, align 4
  ret i32 1
}

define internal i32 @"lambda.4"(ptr %closure, i8 %a0) {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"??BFive@@QEBAHXZ"(ptr %v25)
  store i32 %t0, ptr %v26, align 4
  %t1 = load i32, ptr %v26, align 4
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca i8, align 1
  store i8 %a0, ptr %v28, align 1
  %t0 = call zeroext i1 @"??BYes@@QEBA_NXZ"(ptr %v28)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v29, align 1
  %t2 = load i8, ptr %v29, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t4, 2
  ret i32 %t5
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca i8, align 1
  store i8 %a0, ptr %v31, align 1
  %t0 = call i8 @"??BLetter@@QEBADXZ"(ptr %v31)
  store i8 %t0, ptr %v32, align 1
  %t1 = load i8, ptr %v32, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t2, 3
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m3, align 1
  %t1 = call i32 @"lambda.3"(ptr %v24, i8 %t0)
  %t2 = load i8, ptr %m4, align 1
  %t3 = call i32 @"lambda.4"(ptr %v24, i8 %t2)
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i8, ptr %m5, align 1
  %t7 = call i32 @"lambda.5"(ptr %v27, i8 %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i8, ptr %m6, align 1
  %t11 = call i32 @"lambda.6"(ptr %v30, i8 %t10)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??BZero@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BZero@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BFive@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BFive@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BYes@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BYes@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i8 @"??BLetter@@QEBADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i8 97
}

$"??BLetter@@QEBADXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

