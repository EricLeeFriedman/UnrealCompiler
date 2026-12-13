target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store i32 5, ptr %v36, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t1 = call ptr @"??0?$Base@H@N@@QEAA@PEAH@Z"(ptr %t0, ptr %v36)
  store ptr %t0, ptr %v37, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v38, align 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 8)
  br label %L2
L2:
  %t7 = load i32, ptr %v38, align 4
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$Base@H@N@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@H@N@@QEAA@PEAH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

