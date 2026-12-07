target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [16 x i8], align 8
  %v27 = alloca [16 x i8], align 8
  %t0 = call ptr @"??$?0$04@Lazy@@QEAA@AEAY04$$CBD@Z"(ptr %v26, ptr @.str.0)
  %t1 = call ptr @"??0Lazy@@QEAA@XZ"(ptr %v27)
  %t2 = getelementptr inbounds i8, ptr %v26, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v26, align 8
  %t5 = sext i32 2 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = sext i8 99 to i32
  %t10 = icmp eq i32 %t8, %t9
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t3, %t12
  %t14 = load i64, ptr %v27, align 8
  %t15 = sext i32 0 to i64
  %t16 = icmp eq i64 %t14, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$?0$04@Lazy@@QEAA@AEAY04$$CBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$04@Lazy@@QEAA@AEAY04$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Lazy@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Lazy@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

