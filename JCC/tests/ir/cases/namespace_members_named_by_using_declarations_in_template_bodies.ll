target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 4, ptr %v32, align 4
  %t0 = call i32 @"??$make@H@@YAHAEBUM@G@@H@Z"(ptr %v32, i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$make@H@@YAHAEBUM@G@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??0?$Tree@UM@G@@@G@@QEAA@PEBUM@1@_N@Z"(ptr %v30, ptr %t0, i1 zeroext true)
  %t2 = call i32 @"?get@?$Tree@UM@G@@@G@@QEBAHXZ"(ptr %v30)
  %t3 = load i32, ptr %v26, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$make@H@@YAHAEBUM@G@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tree@UM@G@@@G@@QEAA@PEBUM@1@_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v21, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v20, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Tree@UM@G@@@G@@QEAA@PEBUM@1@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Tree@UM@G@@@G@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@?$Tree@UM@G@@@G@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

