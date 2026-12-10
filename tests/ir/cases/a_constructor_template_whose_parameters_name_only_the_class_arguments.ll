target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr @.str.0, ptr %v71, align 8
  store i32 3, ptr %v72, align 4
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %v72, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = call ptr @"??0?$str@DU?$alloc@D@@@@QEAA@PEBD_K@Z"(ptr %m0, ptr %t0, i64 %t2)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0?$str@DU?$alloc@D@@@@QEAA@PEBD_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  store i64 %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v62, align 8
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$str@DU?$alloc@D@@@@QEAA@PEBD_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

