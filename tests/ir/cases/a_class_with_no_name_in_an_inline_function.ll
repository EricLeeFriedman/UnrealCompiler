target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %t0 = call i32 @"?A@H@@QEAAHH@Z"(ptr %v40, i32 1)
  %t1 = call i32 @"?B@H@@QEAAHH@Z"(ptr %v40, i32 2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?C@@YAHH@Z"(i32 3)
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?A@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 @"?S@<unnamed-type-Local>@?1??A@H@@QEAAHH@Z@QEAAHH@Z"(ptr %v20, i32 %t0)
  ret i32 %t1
}

$"?A@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?B@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v24 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = call i32 @"?U@<unnamed-type-L3>@?2??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %v32, i32 1)
  %t1 = load i32, ptr %v15, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v15, align 4
  %t3 = load i32, ptr %v15, align 4
  %t4 = call i32 @"?S@<unnamed-type-L1>@?1??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %v24, i32 %t3)
  %t5 = load i32, ptr %v15, align 4
  %t6 = call i32 @"?T@<unnamed-type-L2>@?1??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %v28, i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

$"?B@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?C@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  %v38 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = call i32 @"?S@<unnamed-type-Local>@?1??C@@YAHH@Z@QEAAHH@Z"(ptr %v38, i32 %t0)
  ret i32 %t1
}

$"?C@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?S@<unnamed-type-Local>@?1??A@H@@QEAAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?S@<unnamed-type-Local>@?1??A@H@@QEAAHH@Z@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?U@<unnamed-type-L3>@?2??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

$"?U@<unnamed-type-L3>@?2??B@H@@QEAAHH@Z@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?S@<unnamed-type-L1>@?1??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?S@<unnamed-type-L1>@?1??B@H@@QEAAHH@Z@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?T@<unnamed-type-L2>@?1??B@H@@QEAAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?T@<unnamed-type-L2>@?1??B@H@@QEAAHH@Z@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?S@<unnamed-type-Local>@?1??C@@YAHH@Z@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?S@<unnamed-type-Local>@?1??C@@YAHH@Z@QEAAHH@Z" = comdat any

