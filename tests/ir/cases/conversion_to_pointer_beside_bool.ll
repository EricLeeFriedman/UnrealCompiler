target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHPEAUB@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 40, ptr %v30, align 4
  store ptr %v30, ptr %v31, align 8
  store ptr %v31, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call ptr @"??BA@@QEBAPEAUB@@XZ"(ptr %t0)
  %t2 = call i32 @"?take@@YAHPEAUB@@H@Z"(ptr %t1, i32 2)
  store i32 %t2, ptr %v33, align 4
  %t3 = call zeroext i1 @"??BA@@QEBA_NXZ"(ptr %v31)
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v33, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v33, align 4
  br label %L2
L2:
  %t6 = load i32, ptr %v33, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??BA@@QEBAPEAUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BA@@QEBAPEAUB@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BA@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??BA@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

