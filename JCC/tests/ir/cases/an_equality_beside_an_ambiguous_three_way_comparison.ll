target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 3, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 3, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 4, ptr %v30, align 4
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v28)
  %t1 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v29)
  %t2 = icmp eq i32 %t0, %t1
  %t3 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v28)
  %t4 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v30)
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 2, %t6
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v28)
  %t11 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v30)
  %t12 = icmp ne i32 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 4, %t13
  %t15 = add nsw i32 %t9, %t14
  %t16 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v29)
  %t17 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v28)
  %t18 = icmp ne i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 8, %t19
  %t21 = add nsw i32 %t15, %t20
  %t22 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v28)
  %t23 = icmp eq i32 %t22, 3
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 16, %t24
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  store i32 0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v40, align 4
  %t4 = load i32, ptr %v40, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v40, align 4
  %t8 = load i32, ptr %v40, align 4
  %t9 = and i32 %t8, 2147483647
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??BNumber@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BNumber@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

