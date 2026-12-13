target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??$Get@H@Settings@@QEBAHAEAH@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local float @"??$Get@M@Settings@@QEBAMAEAH@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = sitofp i32 %t4 to float
  ret float %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 4, i1 false)
  store i32 3, ptr %v23, align 4
  store i32 4, ptr %v24, align 4
  %t0 = call i32 @"??$Get@H@Settings@@QEBAHAEAH@Z"(ptr %v23, ptr %v24)
  %t1 = call float @"??$Get@M@Settings@@QEBAMAEAH@Z"(ptr %v23, ptr %v24)
  %t2 = fptosi float %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

