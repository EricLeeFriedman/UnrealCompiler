target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Bar@@QEAA@XZ"(ptr %v27)
  %t1 = load i32, ptr %v27, align 4
  store i32 %t1, ptr %v28, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 4
  %t3 = getelementptr inbounds i8, ptr %v27, i64 4
  %t4 = getelementptr inbounds i8, ptr %v28, i64 4
  %t5 = getelementptr inbounds i8, ptr %v27, i64 4
  %t6 = getelementptr inbounds i8, ptr %v28, i64 4
  %t7 = getelementptr inbounds i8, ptr %v27, i64 4
  %t8 = load i32, ptr %v28, align 4
  store i32 %t8, ptr %v27, align 4
  %t9 = getelementptr inbounds i8, ptr %v27, i64 4
  %t10 = getelementptr inbounds i8, ptr %v28, i64 4
  %t11 = getelementptr inbounds i8, ptr %v27, i64 4
  %t12 = getelementptr inbounds i8, ptr %v28, i64 4
  %t13 = getelementptr inbounds i8, ptr %v27, i64 4
  %t14 = getelementptr inbounds i8, ptr %v28, i64 4
  %t15 = load i32, ptr %v28, align 4
  %t16 = getelementptr inbounds i8, ptr %v28, i64 4
  %t17 = getelementptr inbounds i8, ptr %v28, i64 4
  %t18 = getelementptr inbounds i8, ptr %v28, i64 4
  %t19 = getelementptr inbounds i8, ptr %v27, i64 4
  %t20 = getelementptr inbounds i8, ptr %v27, i64 4
  %t21 = getelementptr inbounds i8, ptr %v27, i64 4
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Bar@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Bar@@QEAA@XZ" = comdat any

