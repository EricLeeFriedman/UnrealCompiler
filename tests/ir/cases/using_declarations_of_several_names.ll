target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [3 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca i8, align 1
  %v40 = alloca i16, align 2
  %t0 = getelementptr inbounds i8, ptr %v37, i64 1
  %t1 = getelementptr inbounds i8, ptr %v37, i64 2
  %t2 = getelementptr inbounds i8, ptr %v37, i64 3
  %t3 = trunc i32 0 to i8
  store i8 %t3, ptr %v39, align 1
  %t4 = trunc i32 0 to i16
  store i16 %t4, ptr %v40, align 2
  %t5 = call i32 @"?f@None@@QEAAHXZ"(ptr %v37)
  %t6 = getelementptr inbounds i8, ptr %v37, i64 1
  %t7 = call i32 @"?f@Two@@QEAAHHH@Z"(ptr %t6, i32 1, i32 2)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v37, i64 2
  %t11 = load i16, ptr %v40, align 2
  %t12 = load i8, ptr %v39, align 1
  %t13 = call i32 @"?f@?$Part@DF@@QEAAHDF@Z"(ptr %t10, i8 %t12, i16 %t11)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  %t16 = getelementptr inbounds i8, ptr %v37, i64 3
  %t17 = load i8, ptr %v39, align 1
  %t18 = call i32 @"?f@?$Part@PEAFD@@QEAAHPEAFD@Z"(ptr %t16, ptr %v40, i8 %t17)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t15, %t19
  %t21 = call i32 @"?f@None@@QEAAHXZ"(ptr %v38)
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local i32 @"?f@None@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@None@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Two@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  ret i32 2
}

$"?f@Two@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Part@DF@@QEAAHDF@Z"(ptr %this, i8 %a0, i16 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  %v17 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v16, align 1
  store i16 %a1, ptr %v17, align 2
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?f@?$Part@DF@@QEAAHDF@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$Part@PEAFD@@QEAAHPEAFD@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store i8 %a1, ptr %v17, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 8, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?f@?$Part@PEAFD@@QEAAHPEAFD@Z" = comdat any

