target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?none@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = sext i32 2 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr null, ptr @.str.0, i64 %t2, i1 false)
  %t3 = call i64 @strlen(ptr null)
  %t4 = trunc i64 %t3 to i32
  %t5 = call i64 @wcslen(ptr null)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
L2:
  ret i32 7
}

define dso_local i32 @"?copies@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr null, ptr null, i64 %t0, i1 false)
  %t1 = sext i32 0 to i64
  call void @llvm.memmove.p0.p0.i64(ptr null, ptr null, i64 %t1, i1 false)
  %t2 = sext i32 0 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr null, ptr null, i64 %t2, i1 false)
  call void @llvm.prefetch.p0(ptr null, i32 0, i32 3, i32 1)
  %t3 = sext i32 0 to i64
  %t4 = call i32 @memcmp(ptr null, ptr null, i64 %t3)
  ret i32 %t4
}

define dso_local i32 @"?cls@@YAHXZ"() {
L0:
  %v19 = alloca [3 x i8], align 1
  %t0 = call ptr @"??BAsPointer@@QEAAPEADXZ"(ptr %v19)
  %t1 = sext i32 3 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %t0, ptr @.str.1, i64 %t1, i1 false)
  %t2 = sext i32 3 to i64
  %t3 = call ptr @"??BAsPointer@@QEAAPEADXZ"(ptr %v19)
  %t4 = call i32 @memcmp(ptr %t3, ptr @.str.2, i64 %t2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call ptr @"??BAsPointer@@QEAAPEADXZ"(ptr %v19)
  %t7 = call i64 @strlen(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??BAsPointer@@QEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BAsPointer@@QEAAPEADXZ" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?none@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?copies@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?cls@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v21, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare i64 @strlen(ptr)

declare i64 @wcslen(ptr)

declare void @llvm.memmove.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.prefetch.p0(ptr, i32, i32, i32)

declare i32 @memcmp(ptr, ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

