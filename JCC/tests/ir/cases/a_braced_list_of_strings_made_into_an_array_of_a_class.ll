target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?total@@YAHAEAY01$$CBUname@@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v16, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?total@@YAHAEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0name@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0name@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.1)
  %t3 = call i32 @"?total@@YAHAEAY01$$CBUname@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = call i32 @"?total@@YAHAEAY02$$CBH@Z"(ptr %m1)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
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
  %t8 = sext i8 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  br label %L1
L3:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0name@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"Meow!\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"Purr\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

