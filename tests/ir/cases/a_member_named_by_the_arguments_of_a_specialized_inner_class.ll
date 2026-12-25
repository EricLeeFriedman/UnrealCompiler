target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?use@@YA_NAEAVResult@?$Proxy@HJ@@J@Z"(ptr %a0, i32 %a1) noinline {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call zeroext i1 @"?inv@Result@?$Proxy@HJ@@QEAA_NAEAJ@Z"(ptr %t0, ptr %v26)
  ret i1 %t1
}

define dso_local zeroext i1 @"?inv@Result@?$Proxy@HJ@@QEAA_NAEAJ@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [4 x i8], align 4
  store i32 2, ptr %v31, align 4
  %t0 = call zeroext i1 @"?use@@YA_NAEAVResult@?$Proxy@HJ@@J@Z"(ptr %v31, i32 2)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

