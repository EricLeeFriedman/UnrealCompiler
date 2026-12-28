target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  %t0 = sext i32 32 to i64
  %t1 = shl i64 7, %t0
  %t2 = sext i32 5 to i64
  %t3 = or i64 %t1, %t2
  store i64 %t3, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  %t4 = sext i32 32 to i64
  %t5 = shl i64 9, %t4
  store i64 %t5, ptr %v33, align 8
  %t6 = call i32 @"?flags@Item@@QEBAHXZ"(ptr %v32)
  %t7 = call i32 @"?count@Item@@QEBAHXZ"(ptr %v32)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?both_ways@Item@@QEBAHXZ"(ptr %v32)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?flags@Item2@@QEBAHXZ"(ptr %v33)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?get@Out@@SAHH@Z"(i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?get@Out@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?get@Out@@SAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 20, ptr %v44, align 4
  %t0 = call i32 @"?run1@@YAHXZ"()
  %t1 = call i32 @"?get@Out@@QEBAHXZ"(ptr %v44)
  %t2 = mul nsw i32 %t1, 1000000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?flags@Item@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = add nsw i64 %t1, %t2
  %t4 = call i32 @"?flags@Item@@SAH_J@Z"(i64 %t3)
  ret i32 %t4
}

$"?flags@Item@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@Item@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = call i32 @"?count@Item@@SAH_J@Z"(i64 %t1)
  ret i32 %t2
}

$"?count@Item@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?both_ways@Item@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?flags@Item@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?count@Item@@QEBAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = call i32 @"?flags@Item@@SAH_J@Z"(i64 %t6)
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = call i32 @"?count@Item@@SAH_J@Z"(i64 %t10)
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

$"?both_ways@Item@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?flags@Item2@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?rd@FA@@SA_JPEB_J@Z"(ptr %t0)
  %t2 = call i32 @"?flags@Item2@@SAH_J@Z"(i64 %t1)
  ret i32 %t2
}

$"?flags@Item2@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?flags@Item@@SAH_J@Z"(i64 %a0) comdat {
L0:
  %v14 = alloca i64, align 8
  store i64 %a0, ptr %v14, align 8
  %t0 = load i64, ptr %v14, align 8
  %t1 = sext i32 32 to i64
  %t2 = ashr i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?flags@Item@@SAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?count@Item@@SAH_J@Z"(i64 %a0) comdat {
L0:
  %v17 = alloca i64, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load i64, ptr %v17, align 8
  %t1 = sext i32 65535 to i64
  %t2 = and i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?count@Item@@SAH_J@Z" = comdat any

define linkonce_odr dso_local i64 @"?rd@FA@@SA_JPEB_J@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?rd@FA@@SA_JPEB_J@Z" = comdat any

define linkonce_odr dso_local i32 @"?flags@Item2@@SAH_J@Z"(i64 %a0) comdat {
L0:
  %v28 = alloca i64, align 8
  store i64 %a0, ptr %v28, align 8
  %t0 = load i64, ptr %v28, align 8
  %t1 = sext i32 32 to i64
  %t2 = ashr i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?flags@Item2@@SAH_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

