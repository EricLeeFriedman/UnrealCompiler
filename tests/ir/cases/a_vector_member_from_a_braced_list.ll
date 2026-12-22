target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [16 x i8], align 8
  %v20 = alloca [32 x i8], align 8
  %v21 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v19, i8 0, i64 16, i1 false)
  store <4 x i32> zeroinitializer, ptr %v19, align 1
  store i32 0, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v19, i64 12
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v20, i8 0, i64 32, i1 false)
  store <8 x i32> zeroinitializer, ptr %v20, align 1
  store i32 0, ptr %v20, align 4
  %t3 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v20, i64 8
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v20, i64 12
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v20, i64 16
  store i32 4, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v20, i64 20
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v20, i64 24
  store i32 6, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v20, i64 28
  store i32 7, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v21, i8 0, i64 16, i1 false)
  store <4 x i32> zeroinitializer, ptr %v21, align 1
  store i32 9, ptr %v21, align 4
  %t10 = call i32 @"?f1@?$D@$03@@QEAAHXZ"(ptr %v19)
  %t11 = call i32 @"?f2@?$D@$03@@QEAAHXZ"(ptr %v19)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?f1@?$D@$07@@QEAAHXZ"(ptr %v20)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?f2@?$D@$07@@QEAAHXZ"(ptr %v20)
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?f1@?$D@$03@@QEAAHXZ"(ptr %v21)
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?f1@?$D@$03@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sub nsw i32 4, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f1@?$D@$03@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f2@?$D@$03@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sub nsw i32 4, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f2@?$D@$03@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f1@?$D@$07@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sub nsw i32 8, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f1@?$D@$07@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f2@?$D@$07@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sub nsw i32 8, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?f2@?$D@$07@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

