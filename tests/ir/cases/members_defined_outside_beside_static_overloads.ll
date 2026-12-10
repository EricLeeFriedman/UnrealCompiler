target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 7, align 4

define dso_local ptr @"?F@S@@SAPEAHHHJ@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  store i32 %a2, ptr %v31, align 4
  ret ptr @"?g@@3HA"
}

define dso_local ptr @"?F@S@@QEBAPEAHHJH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  store i32 %a2, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  ret ptr @"?g@@3HA"
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v33, align 4
  %t5 = load i32, ptr %v34, align 4
  %t6 = load i32, ptr %v35, align 4
  %t7 = call ptr @"?F@S@@QEBAPEAHHJH@Z"(ptr %t3, i32 %t4, i32 %t5, i32 %t6)
  ret ptr %t7
}

define dso_local i32 @"?G@S@@SAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?G@S@@QEAAHHF@Z"(ptr %this, i32 %a0, i16 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i16 %a1, ptr %v41, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i16, ptr %v41, align 2
  %t5 = sext i16 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 4, ptr %v44, align 4
  %t0 = call ptr @"?F@S@@QEBAPEAHHJH@Z"(ptr %v44, i32 1, i32 2, i32 3)
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i32 2 to i16
  %t3 = call i32 @"?G@S@@QEAAHHF@Z"(ptr %v44, i32 1, i16 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?G@S@@SAHHH@Z"(i32 5, i32 6)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

