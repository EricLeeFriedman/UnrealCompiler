target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0View@@QEAA@PEB_KH@Z"(ptr %this, ptr %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  %t3 = load ptr, ptr %v20, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i64, ptr %t6, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t2, %t8
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

define dso_local i32 @"?Get@View@@QEBAHPEBHH@Z"(ptr %this, ptr %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i64], align 8
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  %t0 = sext i32 2 to i64
  store i64 %t0, ptr %v27, align 8
  %t1 = call ptr @"??0View@@QEAA@PEB_KH@Z"(ptr %v28, ptr %v27, i32 3)
  store i32 1, ptr %v29, align 4
  %t2 = call i32 @"?Get@View@@QEBAHPEBHH@Z"(ptr %v28, ptr %v29, i32 4)
  ret i32 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

