target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v75 = alloca [8 x i8], align 8
  store i8 99, ptr %m1, align 1
  %t0 = call ptr @"??0?$vec@DU?$alloc@D@@@@QEAA@_KAEBDAEBU?$alloc@D@@@Z"(ptr %v75, i64 3, ptr %m1, ptr %m0)
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 2, %t1
  %t3 = zext i1 false to i32
  %t4 = add nsw i32 %t3, %t2
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 4, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 8, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 16, %t11
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0?$vec@DU?$alloc@D@@@@QEAA@_KAEBDAEBU?$alloc@D@@@Z"(ptr %this, i64 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i64, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  store ptr %a2, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$vec@DU?$alloc@D@@@@QEAA@_KAEBDAEBU?$alloc@D@@@Z" = comdat any

