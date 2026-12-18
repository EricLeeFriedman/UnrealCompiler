target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?len@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v19, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v19, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v19, align 4
  ret i32 %t8
}

define dso_local i32 @"?len@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"?len@@YAHPEAD@Z"(ptr %t0)
  %t2 = add nsw i32 100, %t1
  ret i32 %t2
}

define dso_local i32 @"?pick@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %t0 = call ptr @"??0Name@@QEAA@PEAD@Z"(ptr %v25, ptr @.str.0)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t2 = call ptr @"??0Name@@QEAA@PEAD@Z"(ptr %t1, ptr @.str.1)
  store ptr %t1, ptr %v26, align 8
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v26, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?pick@@YAHPEAD@Z"(ptr @.str.2)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?len@@YAHPEBD@Z"(ptr @.str.3)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v27, align 4
  %t12 = load i32, ptr %v27, align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v15, align 8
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

$"??0Name@@QEAA@PEAD@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"zz\00", align 1

