target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 1, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 2, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  %t0 = sext i32 30 to i64
  store i64 %t0, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  %t1 = sext i32 40 to i64
  store i64 %t1, ptr %v30, align 8
  %t2 = call ptr @"??0?$S@H@@QEAA@AEBU?$V@H@@0@Z"(ptr %m0, ptr %v27, ptr %v28)
  %t3 = call i32 @"?Solve@?$S@H@@QEBAHXZ"(ptr %m0)
  %t4 = call ptr @"??0?$S@_J@@QEAA@AEBU?$V@_J@@0@Z"(ptr %m1, ptr %v29, ptr %v30)
  %t5 = call i64 @"?Solve@?$S@_J@@QEBA_JXZ"(ptr %m1)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$S@H@@QEAA@AEBU?$V@H@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v22, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$S@H@@QEAA@AEBU?$V@H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?Solve@?$S@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Solve@?$S@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$S@_J@@QEAA@AEBU?$V@_J@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = load ptr, ptr %v22, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = add nsw i64 %t3, %t5
  store i64 %t6, ptr %t1, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$S@_J@@QEAA@AEBU?$V@_J@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"?Solve@?$S@_J@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?Solve@?$S@_J@@QEBA_JXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

