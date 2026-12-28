target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [4 x i8], align 1
  %v21 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v20, i8 0, i64 4, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v20, align 1
  %t1 = getelementptr inbounds i8, ptr %v20, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v20, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v20, i64 3
  %t6 = trunc i32 4 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = call ptr @"??0?$Scoped@E@@QEAA@PEAE@Z"(ptr %v21, ptr %v20)
  %t8 = call ptr @"??B?$Scoped@E@@QEAAPEAEXZ"(ptr %v21)
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = trunc i32 9 to i8
  store i8 %t11, ptr %t10, align 1
  store i32 2, ptr %v22, align 4
  %t12 = call ptr @"??B?$Scoped@E@@QEAAPEAEXZ"(ptr %v21)
  %t13 = icmp ne ptr %t12, null
  %t14 = xor i1 %t13, true
  br i1 %t14, label %L1, label %L2
L1:
  %t15 = sub nsw i32 0, 1
  ret i32 %t15
L2:
  %t16 = call ptr @"??B?$Scoped@E@@QEAAPEAEXZ"(ptr %v21)
  %t17 = sext i32 1 to i64
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = call ptr @"??B?$Scoped@E@@QEAAPEAEXZ"(ptr %v21)
  %t21 = load i32, ptr %v22, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i8, ptr %t23, align 1
  %t25 = zext i8 %t19 to i32
  %t26 = zext i8 %t24 to i32
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0?$Scoped@E@@QEAA@PEAE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Scoped@E@@QEAA@PEAE@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Scoped@E@@QEAAPEAEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Scoped@E@@QEAAPEAEXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

