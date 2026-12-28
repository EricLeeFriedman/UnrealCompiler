target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %v20, ptr @.str.0)
  %t1 = getelementptr inbounds i8, ptr %v20, i64 4
  %t2 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.1)
  %t3 = getelementptr inbounds i8, ptr %v20, i64 8
  %t4 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %t3, ptr @.str.2)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v20, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v20, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t9, %t14
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v20, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = icmp ne i8 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  br label %L1
L3:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"cats\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"go\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"meow\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

