target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 3, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 3, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 4, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  store ptr %v26, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  store ptr %v27, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr %v28, ptr %v31, align 8
  %t0 = call i32 @"?fold@@YAHAEAURef@@0@Z"(ptr %v29, ptr %v30)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?fold@@YAHAEAURef@@0@Z"(ptr %v29, ptr %v31)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?fold@@YAHAEAURef@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call ptr @"??CRef@@QEBAPEAUV@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v23, align 8
  %t3 = call ptr @"??BRef@@QEBAPEAUV@@XZ"(ptr %t2)
  %t4 = call zeroext i1 @"?Equals@V@@QEBA_NPEBU1@@Z"(ptr %t1, ptr %t3)
  br i1 %t4, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 2
}

define linkonce_odr dso_local ptr @"??CRef@@QEBAPEAUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CRef@@QEBAPEAUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BRef@@QEBAPEAUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BRef@@QEBAPEAUV@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Equals@V@@QEBA_NPEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t3, %t5
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

$"?Equals@V@@QEBA_NPEBU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

