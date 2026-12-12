target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Construct@S@@QEAAHAEBUA@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call i32 @"??R<unnamed-type-Det>@?1??Construct@S@@QEAAHAEBUA@@@Z@QEBAH0@Z"(ptr %v23, ptr %t0)
  %t2 = call i32 @"??R<unnamed-type-ClearOut>@?2??Construct@S@@QEAAHAEBUA@@@Z@QEBAHH@Z"(ptr %v27, i32 3)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 4, ptr %v32, align 4
  %t0 = call i32 @"?get@<unnamed-type-u>@?1??g@@YAHXZ@QEBAHXZ"(ptr %v32)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = call i32 @"?Construct@S@@QEAAHAEBUA@@@Z"(ptr %v34, ptr %m0)
  %t1 = call i32 @"?g@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??R<unnamed-type-Det>@?1??Construct@S@@QEAAHAEBUA@@@Z@QEBAH0@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??R<unnamed-type-Det>@?1??Construct@S@@QEAAHAEBUA@@@Z@QEBAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??R<unnamed-type-ClearOut>@?2??Construct@S@@QEAAHAEBUA@@@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??R<unnamed-type-ClearOut>@?2??Construct@S@@QEAAHAEBUA@@@Z@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@<unnamed-type-u>@?1??g@@YAHXZ@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@<unnamed-type-u>@?1??g@@YAHXZ@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

