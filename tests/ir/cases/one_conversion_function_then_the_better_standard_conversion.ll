target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?out@@YAHG_J@Z"(i16 %a0, i64 %a1) {
L0:
  %v45 = alloca i16, align 2
  %v46 = alloca i64, align 8
  store i16 %a0, ptr %v45, align 2
  store i64 %a1, ptr %v46, align 8
  %t0 = load i64, ptr %v46, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?out@@YAHGN@Z"(i16 %a0, double %a1) {
L0:
  %v48 = alloca i16, align 2
  %v49 = alloca double, align 8
  store i16 %a0, ptr %v48, align 2
  store double %a1, ptr %v49, align 8
  ret i32 900
}

define dso_local i32 @"?pick@@YAHJ@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  ret i32 10
}

define dso_local i32 @"?pick@@YAHH@Z"(i32 %a0) {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = add nsw i32 20, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca [8 x i8], align 8
  store i32 7, ptr %v56, align 4
  %t0 = call ptr @"??0?$NN@PEAX@@QEAA@PEAX@Z"(ptr %v57, ptr %v56)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  %t1 = sext i32 30 to i64
  store i64 %t1, ptr %v59, align 8
  %t2 = call ptr @"??B?$Base@PEAX@@QEBAPEAXXZ"(ptr %v57)
  %t3 = call i32 @"?get@F@@SAHPEAX@Z"(ptr %t2)
  %t4 = call i32 @"??BNum@@QEBAHXZ"(ptr %v58)
  %t5 = call i32 @"?pick@@YAHH@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = trunc i32 1 to i16
  %t9 = call i64 @"??B?$Atom@_J@@QEBA_JXZ"(ptr %v59)
  %t10 = call i32 @"?out@@YAHG_J@Z"(i16 %t8, i64 %t9)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0?$NN@PEAX@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$NN@PEAX@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Base@PEAX@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Base@PEAX@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@F@@SAHPEAX@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 2, %t1
  ret i32 %t2
}

$"?get@F@@SAHPEAX@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNum@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BNum@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??B?$Atom@_J@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"??B?$Atom@_J@@QEBA_JXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

