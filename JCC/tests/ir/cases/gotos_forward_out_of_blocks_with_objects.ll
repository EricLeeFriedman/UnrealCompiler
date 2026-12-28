target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %t0 = call i32 @"?find@@YAHH@Z"(i32 1)
  store i32 %t0, ptr %v22, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t1 = call i32 @"?find@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %v23, align 4
  store i32 0, ptr @"?ended@@3HA", align 4
  %t2 = call i32 @"?find@@YAHH@Z"(i32 3)
  store i32 %t2, ptr %v24, align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = sub nsw i32 %t3, %t4
  %t6 = load i32, ptr %v24, align 4
  %t7 = sub nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"?find@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca [4 x i8], align 4
  %v20 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v16, align 4
  store i32 0, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  store i32 1, ptr %v19, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 4, i1 false)
  store i32 10, ptr %v20, align 4
  %t2 = load i32, ptr %v16, align 4
  %t3 = icmp eq i32 %t2, 2
  br i1 %t3, label %L3, label %L4
L3:
  call void @"??1Lock@@QEAA@XZ"(ptr %v20)
  call void @"??1Lock@@QEAA@XZ"(ptr %v19)
  br label %L5
L4:
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %v18, align 4
  call void @"??1Lock@@QEAA@XZ"(ptr %v20)
  br label %L2
L2:
  %t5 = load i32, ptr %v16, align 4
  %t6 = icmp eq i32 %t5, 3
  br i1 %t6, label %L6, label %L7
L6:
  call void @"??1Lock@@QEAA@XZ"(ptr %v19)
  br label %L5
L7:
  %t7 = load i32, ptr %v18, align 4
  %t8 = add nsw i32 %t7, 100
  store i32 %t8, ptr %v18, align 4
  call void @"??1Lock@@QEAA@XZ"(ptr %v19)
  br label %L5
L5:
  %t9 = load i32, ptr %v18, align 4
  %t10 = load i32, ptr @"?ended@@3HA", align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"??1Lock@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Lock@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

