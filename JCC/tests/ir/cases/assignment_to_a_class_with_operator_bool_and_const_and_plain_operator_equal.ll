target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v35, i8 0, i64 1, i1 false)
  %t0 = call zeroext i1 @"??$?B_N$0A@@Conv@@QEBA_NXZ"(ptr %m0)
  %t1 = call ptr @"??4Bit@@QEAAAEAU0@_N@Z"(ptr %v35, i1 zeroext %t0)
  %t2 = call ptr @"??4Bit@@QEAAAEAU0@_N@Z"(ptr %v35, i1 zeroext true)
  %t3 = call zeroext i1 @"??BBit@@QEBA_NXZ"(ptr %v35)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t4
}

define linkonce_odr dso_local zeroext i1 @"??$?B_N$0A@@Conv@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??$?B_N$0A@@Conv@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??4Bit@@QEAAAEAU0@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  %t1 = load i8, ptr %v30, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = zext i1 %t2 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4Bit@@QEAAAEAU0@_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBit@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"??BBit@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

