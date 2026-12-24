target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store i32 0, ptr %v26, align 4
  call void @"?begin@Tree@@QEBA?AUNodeId@@XZ"(ptr %v25, ptr sret([4 x i8]) align 4 %m0)
  call void @"?end@Tree@@QEBA?AUNodeId@@XZ"(ptr %v25, ptr sret([4 x i8]) align 4 %m1)
  br label %L1
L1:
  %t0 = call i32 @"??BNodeId@@QEBAHXZ"(ptr %m0)
  %t1 = call i32 @"??BNodeId@@QEBAHXZ"(ptr %m1)
  %t2 = icmp ne i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call ptr @"??DNodeId@@QEAAAEAU0@XZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %t3, i64 4, i1 false)
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call i32 @"??BNodeId@@QEBAHXZ"(ptr %v27)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v26, align 4
  br label %L3
L3:
  %t8 = call ptr @"??ENodeId@@QEAAAEAU0@XZ"(ptr %m0)
  br label %L1
L4:
  %t9 = load i32, ptr %v26, align 4
  ret i32 %t9
}

define linkonce_odr dso_local void @"?begin@Tree@@QEBA?AUNodeId@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0NodeId@@QEAA@H@Z"(ptr %ret, i32 0)
  ret void
}

$"?begin@Tree@@QEBA?AUNodeId@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Tree@@QEBA?AUNodeId@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0NodeId@@QEAA@H@Z"(ptr %ret, i32 4)
  ret void
}

$"?end@Tree@@QEBA?AUNodeId@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BNodeId@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BNodeId@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??DNodeId@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??DNodeId@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??ENodeId@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??ENodeId@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0NodeId@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0NodeId@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

