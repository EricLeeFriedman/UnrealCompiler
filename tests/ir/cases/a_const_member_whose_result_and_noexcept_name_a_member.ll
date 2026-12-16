target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca [8 x i8], align 8
  store i32 5, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  store ptr %v25, ptr %v26, align 8
  %t0 = call ptr @"?begin@?$Outer@UInner@@@@QEBA@XZ"(ptr %v26)
  %t1 = icmp eq ptr %t0, %v25
  %t2 = call ptr @"?end@?$Outer@UInner@@@@QEBA@XZ"(ptr %v26)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v25, i64 %t4
  %t6 = icmp eq ptr %t2, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 10
  %t9 = zext i1 %t1 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = call ptr @"?get@?$Outer@UInner@@@@QEBA@XZ"(ptr %v26)
  %t12 = icmp eq ptr %t11, %v25
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"?begin@?$Outer@UInner@@@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?begin@Inner@@QEBAPEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"?begin@?$Outer@UInner@@@@QEBA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$Outer@UInner@@@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?begin@Inner@@QEBAPEAHXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  ret ptr %t4
}

$"?end@?$Outer@UInner@@@@QEBA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Outer@UInner@@@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?begin@Inner@@QEBAPEAHXZ"(ptr %t0)
  ret ptr %t1
}

$"?get@?$Outer@UInner@@@@QEBA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Inner@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@Inner@@QEBAPEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

