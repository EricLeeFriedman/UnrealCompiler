target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v26 = alloca [16 x i8], align 8
  %v27 = alloca [16 x i8], align 8
  %v28 = alloca [16 x i8], align 8
  %v29 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 1)
  store ptr %m0, ptr %v26, align 8
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %t1, i32 2)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?log@@YAXH@Z"(i32 30)
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  %t3 = call ptr @"??0T@@QEAA@H@Z"(ptr %m1, i32 3)
  store ptr %m1, ptr %v27, align 8
  %t4 = getelementptr inbounds i8, ptr %v27, i64 8
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %t4, i32 4)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  call void @"?log@@YAXH@Z"(i32 31)
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 16, i1 false)
  %t6 = call ptr @"??0T@@QEAA@H@Z"(ptr %m2, i32 5)
  store ptr %m2, ptr %v28, align 8
  %t7 = getelementptr inbounds i8, ptr %v28, i64 8
  %t8 = call ptr @"??0T@@QEAA@XZ"(ptr %t7)
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  call void @"?log@@YAXH@Z"(i32 32)
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 16, i1 false)
  %t9 = call ptr @"??0T@@QEAA@H@Z"(ptr %m3, i32 6)
  store ptr %m3, ptr %v29, align 8
  %t10 = getelementptr inbounds i8, ptr %v29, i64 8
  %t11 = call ptr @"??0T@@QEAA@H@Z"(ptr %t10, i32 7)
  call void @"?log@@YAXH@Z"(i32 33)
  %t12 = getelementptr inbounds i8, ptr %v29, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t12)
  call void @"??1T@@QEAA@XZ"(ptr %m3)
  %t13 = getelementptr inbounds i8, ptr %v28, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t13)
  %t14 = getelementptr inbounds i8, ptr %v27, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t14)
  %t15 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t15)
  %t16 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?log@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 10, %t1
  call void @"?log@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

