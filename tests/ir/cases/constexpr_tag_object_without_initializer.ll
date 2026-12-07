target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?AcquireLock@UE@@3UFAcquireLock@1@B" = comdat any

@"?AcquireLock@UE@@3UFAcquireLock@1@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Holder@@QEAA@H@Z"(ptr %v29, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?AcquireLock@UE@@3UFAcquireLock@1@B", i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??0FMutex@UE@@QEAA@UFAcquireLock@1@@Z"(ptr %v30, i8 %t1)
  %t3 = load i32, ptr %v29, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v29, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v30, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?AcquireLock@UE@@3UFAcquireLock@1@B", i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0FMutex@UE@@QEAA@UFAcquireLock@1@@Z"(ptr %t1, i8 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v26, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Holder@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FMutex@UE@@QEAA@UFAcquireLock@1@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FMutex@UE@@QEAA@UFAcquireLock@1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

