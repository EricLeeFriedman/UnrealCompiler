target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v27 = alloca i32, align 4
  %v28 = alloca [16 x i8], align 8
  %v29 = alloca [16 x i8], align 8
  store i32 5, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0Base@@QEAA@PEBH@Z"(ptr %v28, ptr %v27)
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0Base@@QEAA@PEBH@Z"(ptr %v29, ptr %v27)
  %t2 = call i32 @"?count@@YAHAEBUBase@@@Z"(ptr %v28)
  %t3 = call i32 @"?count@@YAHAEBUBase@@@Z"(ptr %v29)
  %t4 = add nsw i32 %t2, %t3
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t5 = call ptr @"??0Base@@QEAA@PEBH@Z"(ptr %m0, ptr %v27)
  %t6 = call i32 @"?count@@YAHAEBUBase@@@Z"(ptr %m0)
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t8 = call ptr @"??0Base@@QEAA@PEBH@Z"(ptr %m1, ptr null)
  %t9 = call i32 @"?count@@YAHAEBUBase@@@Z"(ptr %m1)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@PEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v16, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v16, align 8
  %t7 = load i32, ptr %t6, align 4
  br label %L3
L2:
  %t8 = sub nsw i32 0, 1
  br label %L3
L3:
  %t9 = phi i32 [ %t7, %L1 ], [ %t8, %L2 ]
  store i32 %t9, ptr %t3, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Base@@QEAA@PEBH@Z" = comdat any

define internal i32 @"?count@@YAHAEBUBase@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

