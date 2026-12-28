target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cpo@@3UCpo@@B" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v44, i32 1)
  %t1 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v45, i32 5)
  %t2 = call ptr @"??0Quiet@@QEAA@H@Z"(ptr %v46, i32 2)
  %t3 = call ptr @"??0Quiet@@QEAA@H@Z"(ptr %v47, i32 7)
  %t4 = call i32 @"??$?RUPlain@@@Cpo@@SAHAEAUPlain@@0@Z"(ptr %v44, ptr %v45)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call i32 @"??$?RUQuiet@@@Cpo@@SAHAEAUQuiet@@0@Z"(ptr %v46, ptr %v47)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v44, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v46, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 2000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Plain@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Quiet@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Quiet@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RUPlain@@@Cpo@@SAHAEAUPlain@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = call ptr @"??4Plain@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t0)
  ret i32 1
}

$"??$?RUPlain@@@Cpo@@SAHAEAUPlain@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RUQuiet@@@Cpo@@SAHAEAUQuiet@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = call ptr @"??4Quiet@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t0)
  ret i32 2
}

$"??$?RUQuiet@@@Cpo@@SAHAEAUQuiet@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Plain@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Plain@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Quiet@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Quiet@@QEAAAEAU0@AEBU0@@Z" = comdat any

