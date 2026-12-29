target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 2, i32 80, i32 1628)
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 54347, i32 5, i32 7)
  %t2 = call i32 @"?ended@@YAHH@Z"(i32 4)
  %t3 = call i32 @"?with_init@@YAHH@Z"(i32 1)
  %t4 = call i32 @"?declared@@YAHH@Z"(i32 3)
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t4, i32 %t3, i32 %t2)
  ret i32 0
}

define linkonce_odr dso_local i32 @"?ended@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v26, align 4
  store i32 0, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 16, i1 false)
  store ptr %v28, ptr %v29, align 8
  %t0 = getelementptr inbounds i8, ptr %v29, i64 8
  %t1 = load i32, ptr %v26, align 4
  store i32 %t1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 16, i1 false)
  store ptr %v28, ptr %v30, align 8
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"??BEnds@@QEBAHXZ"(ptr %v30)
  switch i32 %t3, label %L1 [
    i32 3, label %L2
  ]
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 16, i1 false)
  store ptr %v28, ptr %v31, align 8
  %t4 = getelementptr inbounds i8, ptr %v31, i64 8
  %t5 = call i32 @"??BEnds@@QEBAHXZ"(ptr %v29)
  store i32 %t5, ptr %t4, align 4
  store i32 5, ptr %v28, align 4
  call void @"??1Ends@@QEAA@XZ"(ptr %v31)
  br label %L1
L1:
  call void @"??1Ends@@QEAA@XZ"(ptr %v30)
  call void @"??1Ends@@QEAA@XZ"(ptr %v29)
  %t6 = load i32, ptr %v28, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t7, 7
  ret i32 %t8
}

$"?ended@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?with_init@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v20, align 4
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v24, align 4
  %t5 = load i32, ptr %v24, align 4
  store i32 %t5, ptr %v25, align 4
  %t6 = load i32, ptr %v25, align 4
  switch i32 %t6, label %L8 [
    i32 2, label %L6
    i32 3, label %L7
  ]
L6:
  %t7 = load i32, ptr %v24, align 4
  %t8 = load i32, ptr %v22, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v22, align 4
  br label %L3
L7:
  %t10 = load i32, ptr %v22, align 4
  %t11 = add nsw i32 %t10, 5
  store i32 %t11, ptr %v22, align 4
  br label %L5
L8:
  %t12 = load i32, ptr %v25, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load i32, ptr %v22, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v22, align 4
  br label %L5
L5:
  %t16 = load i32, ptr %v22, align 4
  %t17 = mul nsw i32 %t16, 2
  store i32 %t17, ptr %v22, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v23, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v23, align 4
  br label %L1
L4:
  %t20 = load i32, ptr %v22, align 4
  ret i32 %t20
}

$"?with_init@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?declared@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %v19, align 4
  %t1 = load i32, ptr %v19, align 4
  switch i32 %t1, label %L4 [
    i32 2, label %L2
    i32 3, label %L3
  ]
L2:
  %t2 = load i32, ptr %v19, align 4
  ret i32 %t2
L3:
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %v19, align 4
  br label %L4
L4:
  %t5 = load i32, ptr %v19, align 4
  %t6 = mul nsw i32 %t5, 10
  ret i32 %t6
L1:
  ret i32 9
}

$"?declared@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??BEnds@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??BEnds@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Ends@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %t8, align 8
  store i32 %t7, ptr %t9, align 4
  br label %L1
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ends@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

