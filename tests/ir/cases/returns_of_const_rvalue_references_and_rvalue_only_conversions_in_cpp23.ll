target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YA?AUS@@U1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  store ptr %t0, ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  ret void
}

define dso_local i64 @"?g@@YA_JUOnly@@@Z"(i8 %a0) {
L0:
  %v26 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v26, align 1
  %t0 = call i32 @"??BOnly@@QEHAAHXZ"(ptr %v26)
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  store ptr %m0, ptr %v30, align 8
  store ptr %v28, ptr %v31, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v31, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?f@@YA?AUS@@U1@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t1 = load i32, ptr %m1, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i64 @"?g@@YA_JUOnly@@@Z"(i8 %t3)
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = call i32 @"?h@@YAHH@Z"(i32 3)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BOnly@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BOnly@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

