target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHPEBUAlloc@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 1, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  store ptr %v28, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v29, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"?run@Task@@QEBAHUProxy@@@Z"(ptr %v30, i64 %t0)
  %t2 = call i32 @"?run_const@Task@@QEBAHAEBUProxy@@@Z"(ptr %v30, ptr %v29)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?run@Task@@QEBAHUProxy@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v23, align 8
  %t0 = call ptr @"??BProxy@@QEAAPEAUAlloc@@XZ"(ptr %v23)
  %t1 = call i32 @"?take@@YAHPEBUAlloc@@@Z"(ptr %t0)
  %t2 = call ptr @"??BProxy@@QEAAPEAUAlloc@@XZ"(ptr %v23)
  %t3 = call i32 @"?take@@YAHPEBUAlloc@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?run@Task@@QEBAHUProxy@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?run_const@Task@@QEBAHAEBUProxy@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??BProxy@@QEBAPEBUAlloc@@XZ"(ptr %t0)
  %t2 = call i32 @"?take@@YAHPEBUAlloc@@@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 100
  ret i32 %t3
}

$"?run_const@Task@@QEBAHAEBUProxy@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BProxy@@QEAAPEAUAlloc@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  ret ptr %t5
}

$"??BProxy@@QEAAPEAUAlloc@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BProxy@@QEBAPEBUAlloc@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi ptr [ %t6, %L1 ], [ null, %L2 ]
  ret ptr %t7
}

$"??BProxy@@QEBAPEBUAlloc@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

