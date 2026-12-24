target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [28 x i8], align 4
  %v30 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0H@@QEAA@XZ"(ptr %v29)
  store i32 3, ptr %v30, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.0, i64 6, i1 false)
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %v29, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v29, i64 4
  %t6 = sext i32 9 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t4 to i32
  %t10 = sext i8 %t8 to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = getelementptr inbounds i8, ptr %v30, i64 4
  %t13 = sext i32 4 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  %t18 = sext i32 3 to i64
  %t19 = getelementptr inbounds i8, ptr %v29, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 11, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 @.str.2, i64 11, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 15
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 3, i1 false)
  store i8 97, ptr %t3, align 1
  %t4 = getelementptr inbounds i8, ptr %t1, i64 20
  store i32 2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 24
  store i32 1, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0H@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"foo\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"first line\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

