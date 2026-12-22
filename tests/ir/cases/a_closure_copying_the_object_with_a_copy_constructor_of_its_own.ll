target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v23)
  %t1 = call i32 @"?use@A@@QEAAHXZ"(ptr %v23)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@XZ" = comdat any

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?use@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v19 = alloca [8 x i8], align 4
  %v20 = alloca [8 x i8], align 4
  %v21 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v19, ptr align 4 %m0, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v21, ptr align 8 %m2, i64 8, i1 false)
  %t5 = call ptr @"lambda.0"(ptr %v19)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = icmp eq ptr %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  ret i32 0
L2:
  %t8 = call ptr @"lambda.0"(ptr %v19)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 4
  br i1 %t10, label %L3, label %L4
L3:
  ret i32 0
L4:
  %t11 = call i32 @"lambda.1"(ptr %v20)
  %t12 = icmp ne i32 %t11, 5
  br i1 %t12, label %L6, label %L5
L5:
  %t13 = call i32 @"lambda.2"(ptr %v21)
  %t14 = icmp ne i32 %t13, 4
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L7, label %L8
L7:
  ret i32 0
L8:
  ret i32 7
}

$"?use@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

