target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [24 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr @"?twice@@YAHH@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v33, i64 16
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?go@?$G@UT@@@@QEAAHXZ"(ptr %v33)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$G@UT@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %v31, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??RF@@QEBAHH@Z"(ptr %t1, i32 5)
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(i32 5)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t3, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 16
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v31, align 8
  %t15 = call i32 @"??RF@@QEBAHH@Z"(ptr %t14, i32 1)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = call i32 @"??RF@@QEBAHH@Z"(ptr %t17, i32 2)
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

$"?go@?$G@UT@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??RF@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??RF@@QEBAHH@Z" = comdat any

