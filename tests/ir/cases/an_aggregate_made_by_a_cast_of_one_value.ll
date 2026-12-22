target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  store i32 42, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 8, i1 false)
  store i32 5, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr %v25, i32 9)
  %t1 = load i32, ptr %v23, align 4
  %t2 = icmp ne i32 %t1, 42
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = getelementptr inbounds i8, ptr %v23, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 0
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = load i32, ptr %v24, align 4
  %t8 = icmp ne i32 %t7, 5
  br label %L4
L4:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = getelementptr inbounds i8, ptr %v24, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 0
  br label %L6
L6:
  %t13 = phi i1 [ true, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = load i32, ptr %v25, align 4
  %t15 = icmp ne i32 %t14, 9
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L9, label %L10
L9:
  ret i32 0
L10:
  ret i32 7
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

