target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k@@3QBHB" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?k@@3QBHB", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"?f@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"static.19.0", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = call ptr @"??0S@@QEAA@XZ"(ptr %m0)
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %m0, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?f@@YAHXZ"() comdat {
L0:
  %v13 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v13, i8 0, i64 12, i1 false)
  store i32 4, ptr %v13, align 4
  %t0 = getelementptr inbounds i8, ptr %v13, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v13, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v13, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v13, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"?f@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 8, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@XZ" = comdat any

@"static.19.0" = internal constant [8 x i8] c"\06\00\00\00\07\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

