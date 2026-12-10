target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [16 x i8], align 8
  %v32 = alloca [2 x i8], align 2
  %t0 = sext i32 1 to i64
  %t1 = trunc i32 3 to i16
  %t2 = call ptr @"??0FPollFd@@QEAA@_KF@Z"(ptr %v31, i64 %t0, i16 %t1)
  call void @llvm.memset.p0.i64(ptr align 2 %v32, i8 0, i64 2, i1 false)
  %t3 = trunc i32 4 to i16
  store i16 %t3, ptr %v32, align 2
  %t4 = call zeroext i1 @"?HasRecv@FPollFd@@QEBA_NXZ"(ptr %v31)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = call i16 @"?f@B2@@QEBAFXZ"(ptr %v32)
  %t8 = sext i16 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0FPollFd@@QEAA@_KF@Z"(ptr %this, i64 %a0, i16 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i64, align 8
  %v20 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v19, align 8
  store i16 %a1, ptr %v20, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v19, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i64 %t2, ptr %t3, align 8
  %t4 = load i16, ptr %v20, align 2
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i16 %t4, ptr %t6, align 2
  %t7 = trunc i32 0 to i16
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 10
  store i16 %t7, ptr %t9, align 2
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0FPollFd@@QEAA@_KF@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?HasRecv@FPollFd@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 10
  %t2 = load i16, ptr %t1, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = sext i16 1 to i32
  %t5 = and i32 %t3, %t4
  %t6 = icmp ne i32 %t5, 0
  %t7 = xor i1 %t6, true
  %t8 = xor i1 %t7, true
  ret i1 %t8
}

$"?HasRecv@FPollFd@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i16 @"?f@B2@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 3 to i16
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %t1, align 2
  %t3 = sext i16 %t0 to i32
  %t4 = sext i16 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i32 %t5 to i16
  ret i16 %t6
}

$"?f@B2@@QEBAFXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

