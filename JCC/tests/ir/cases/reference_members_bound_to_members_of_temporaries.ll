target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?dead@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [16 x i8], align 8
  store i32 0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 16, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 6, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t2, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %v26, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr @"?dead@@3HA", align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v25, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t9)
  %t10 = load i32, ptr %v25, align 4
  %t11 = load i32, ptr @"?dead@@3HA", align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?dead@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?dead@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

