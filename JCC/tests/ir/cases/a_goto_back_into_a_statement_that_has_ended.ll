target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v22 = alloca [8 x i8], align 8
  store i32 0, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  store ptr null, ptr %v20, align 8
  store i32 0, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L3:
  store ptr %v21, ptr %v20, align 8
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v19, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0K@@QEAA@PEAH@Z"(ptr %v22, ptr %v18)
  %t5 = load i32, ptr %v19, align 4
  %t6 = icmp slt i32 %t5, 3
  br i1 %t6, label %L4, label %L5
L4:
  call void @"??1K@@QEAA@XZ"(ptr %v22)
  br label %L3
L5:
  call void @"??1K@@QEAA@XZ"(ptr %v22)
  %t7 = load i32, ptr %v19, align 4
  %t8 = load i32, ptr %v18, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1K@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1K@@QEAA@XZ" = comdat any

