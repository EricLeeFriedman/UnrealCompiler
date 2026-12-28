target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call i32 @"??RB2@@QEBAHH@Z"(ptr %t1, i32 3)
  %t3 = mul nsw i32 %t2, 100
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  %t6 = call i32 @"??AB2@@QEBAHH@Z"(ptr %t5, i32 1)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t9 = getelementptr inbounds i8, ptr %m2, i64 4
  %t10 = getelementptr inbounds i8, ptr %m2, i64 4
  %t11 = call i32 @"?f@B2@@QEBAHH@Z"(ptr %t10, i32 1)
  %t12 = add nsw i32 %t8, %t11
  %t13 = sext i32 1000 to i64
  %t14 = mul i64 %t13, 4
  %t15 = sext i32 %t12 to i64
  %t16 = add i64 %t15, %t14
  %t17 = sext i32 10000 to i64
  %t18 = mul i64 %t17, 3
  %t19 = add i64 %t16, %t18
  %t20 = trunc i64 %t19 to i32
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??RB2@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  ret i32 2
}

$"??RB2@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AB2@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  ret i32 2
}

$"??AB2@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B2@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  ret i32 2
}

$"?f@B2@@QEBAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

