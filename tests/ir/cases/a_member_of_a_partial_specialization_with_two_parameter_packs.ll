target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v65 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  store i32 4, ptr %m0, align 4
  store i32 3, ptr %m1, align 4
  store i32 2, ptr %m2, align 4
  %t0 = call i32 @"?ForEach@?$Impl@HU?$MetaData@H@@HH@@QEBAHHAEBH00@Z"(ptr %v65, i32 1, ptr %m2, ptr %m1, ptr %m0)
  %t1 = call i32 @"?F@?$Two@HU?$List@HH@@H@@QEBAHHHH@Z"(ptr %v66, i32 1, i32 2, i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?F@?$Two@HU?$List@$$V@@HH@@QEBAHHH@Z"(ptr %v67, i32 5, i32 6)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?ForEach@?$Impl@HU?$MetaData@H@@HH@@QEBAHHAEBH00@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v69 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store ptr %a1, ptr %v69, align 8
  store ptr %a2, ptr %v165, align 8
  store ptr %a3, ptr %v166, align 8
  %t0 = load i32, ptr %v37, align 4
  %t1 = load ptr, ptr %v69, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 0, %t2
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %v165, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 0, %t6
  %t8 = load ptr, ptr %v166, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

$"?ForEach@?$Impl@HU?$MetaData@H@@HH@@QEBAHHAEBH00@Z" = comdat any

define linkonce_odr dso_local i32 @"?F@?$Two@HU?$List@HH@@H@@QEBAHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v165 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  store i32 %a1, ptr %v70, align 4
  store i32 %a2, ptr %v165, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v70, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v165, align 4
  %t6 = add nsw i32 0, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = trunc i64 2 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = trunc i64 1 to i32
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

$"?F@?$Two@HU?$List@HH@@H@@QEBAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?F@?$Two@HU?$List@$$V@@HH@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  store i32 %a1, ptr %v70, align 4
  %t0 = mul nsw i32 0, 10
  %t1 = load i32, ptr %v69, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load i32, ptr %v70, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t0, %t4
  %t6 = trunc i64 0 to i32
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = trunc i64 2 to i32
  %t10 = mul nsw i32 %t9, 10000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"?F@?$Two@HU?$List@$$V@@HH@@QEBAHHH@Z" = comdat any

