target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  store i32 5, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v53, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = call ptr @"??0S@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 12
  %t4 = call ptr @"??0S@@QEAA@XZ"(ptr %t3)
  call void @"?Send@P@@QEAAXUM1@@@Z"(ptr %v52, ptr %m0)
  %t5 = load i32, ptr %v52, align 4
  store i32 %t5, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  store i32 0, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t6, ptr align 4 %v53, i64 4, i1 false)
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  %t8 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %t7, ptr @.str.0)
  %t9 = getelementptr inbounds i8, ptr %m1, i64 12
  %t10 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %t9, ptr @.str.1)
  call void @"?Send@P@@QEAAXUM1@@@Z"(ptr %v52, ptr %m1)
  %t11 = load i32, ptr %v54, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v52, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Send@P@@QEAAXUM1@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 1, %t2
  %t4 = load ptr, ptr %v47, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

$"?Send@P@@QEAAXUM1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

