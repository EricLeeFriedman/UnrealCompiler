target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 3, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 40, ptr %v44, align 4
  %t0 = call ptr @"??0?$D@US@@@@QEAA@PEAUS@@@Z"(ptr %v45, ptr %v43)
  %t1 = call ptr @"??0E@@QEAA@PEAUS@@@Z"(ptr %v46, ptr %v44)
  %t2 = call ptr @"??C?$B@US@@$0A@@@QEBAPEAUS@@XZ"(ptr %v45)
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = call ptr @"??C?$B@US@@$0A@@@QEBAPEAUS@@XZ"(ptr %v45)
  %t6 = load i32, ptr %t5, align 4
  %t7 = call ptr @"??D?$B@US@@$0A@@@QEBAAEAUS@@XZ"(ptr %v45)
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %v46, i64 16
  %t12 = call ptr @"??C?$B@US@@$00@@QEBAPEAUS@@XZ"(ptr %t11)
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i64, ptr %v46, align 8
  %t17 = sext i32 %t15 to i64
  %t18 = add nsw i64 %t17, %t16
  %t19 = getelementptr inbounds i8, ptr %v46, i64 8
  %t20 = load i64, ptr %t19, align 8
  %t21 = add nsw i64 %t18, %t20
  %t22 = trunc i64 %t21 to i32
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0?$D@US@@@@QEAA@PEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$D@US@@@@QEAA@PEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@PEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v40, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  store ptr %t3, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = sext i32 1 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = sext i32 2 to i64
  store i64 %t10, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0E@@QEAA@PEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??C?$B@US@@$0A@@@QEBAPEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$B@US@@$0A@@@QEBAPEAUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??D?$B@US@@$0A@@@QEBAAEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??D?$B@US@@$0A@@@QEBAAEAUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$B@US@@$00@@QEBAPEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$B@US@@$00@@QEBAPEAUS@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

