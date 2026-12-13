target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [2 x i8], align 2
  %m3 = alloca [4 x i8], align 4
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %m1, align 1
  %t2 = load i8, ptr %m1, align 1
  call void @llvm.memset.p0.i64(ptr align 2 %m2, i8 0, i64 2, i1 false)
  %t3 = trunc i32 4 to i16
  store i16 %t3, ptr %m2, align 2
  %t4 = load i16, ptr %m2, align 2
  %t5 = call i32 @"?Each@?$SetImpl@UTr@@U?$Meta@H@@_NF@@QEBAHHU?$TRead@H@@U?$TRead@_N@@U?$TRead@F@@@Z"(ptr %v45, i32 1, i32 %t0, i8 %t2, i16 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 5, ptr %m3, align 4
  %t6 = load i32, ptr %m3, align 4
  %t7 = call i32 @"?Each@?$SetImpl@UTr@@U?$Meta@$$V@@H@@QEBAHHU?$TRead@H@@@Z"(ptr %v46, i32 2, i32 %t6)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?Each@?$SetImpl@UTr@@U?$Meta@H@@_NF@@QEBAHHU?$TRead@H@@U?$TRead@_N@@U?$TRead@F@@@Z"(ptr %this, i32 %a0, i32 %a1, i8 %a2, i16 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v144 = alloca [1 x i8], align 1
  %v145 = alloca [2 x i8], align 2
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v48, align 4
  store i8 %a2, ptr %v144, align 1
  store i16 %a3, ptr %v145, align 2
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i64 2 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v41, align 4
  %t8 = load i32, ptr %v48, align 4
  %t9 = load i32, ptr %v41, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v41, align 4
  %t11 = load i8, ptr %v144, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = load i32, ptr %v41, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v41, align 4
  %t17 = load i16, ptr %v145, align 2
  %t18 = sext i16 %t17 to i32
  %t19 = mul nsw i32 %t18, 2
  %t20 = load i32, ptr %v41, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v41, align 4
  %t22 = load i32, ptr %v41, align 4
  ret i32 %t22
}

$"?Each@?$SetImpl@UTr@@U?$Meta@H@@_NF@@QEBAHHU?$TRead@H@@U?$TRead@_N@@U?$TRead@F@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Each@?$SetImpl@UTr@@U?$Meta@$$V@@H@@QEBAHHU?$TRead@H@@@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 0 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = trunc i64 1 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v41, align 4
  %t8 = load i32, ptr %v48, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i32, ptr %v41, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v41, align 4
  %t12 = load i32, ptr %v41, align 4
  ret i32 %t12
}

$"?Each@?$SetImpl@UTr@@U?$Meta@$$V@@H@@QEBAHHU?$TRead@H@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

