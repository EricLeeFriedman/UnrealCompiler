target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca [4 x i8], align 4
  store i32 0, ptr %v21, align 4
  %t0 = call ptr @"??0Held@@QEAA@H@Z"(ptr %v22, i32 5)
  %t1 = call ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v22)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v23, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.0"(ptr %v23, i32 3)
  store i32 %t2, ptr %v21, align 4
  call void @"??1Held@@QEAA@XZ"(ptr %v23)
  call void @"??1Held@@QEAA@XZ"(ptr %v22)
  %t3 = load i32, ptr %v21, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Held@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Held@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Held@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Held@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Held@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

