target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@S@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?h@S@@SAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %v34, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 4, ptr %v35, align 4
  %t1 = call i32 @"?f@S@@QEAAHXZ"(ptr %v34)
  %t2 = call i32 @"?g@S@@QEAAHH@Z"(ptr %v34, i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?h@S@@SAHH@Z"(i32 3)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?get@?$V@H@@QEAAHXZ"(ptr %v35)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?twice@?$V@H@@QEAAHXZ"(ptr %v35)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?g@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$V@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$V@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$V@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@?$V@H@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

