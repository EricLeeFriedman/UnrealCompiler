target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Buckets@Params@@2PAEA" = dso_local global [4 x i8] zeroinitializer, align 1

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?Names@Params@@2PAUName@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Name@@QEAA@XZ"(ptr @"?Names@Params@@2PAUName@@A")
  %t1 = getelementptr inbounds i8, ptr @"?Names@Params@@2PAUName@@A", i64 4
  %t2 = call ptr @"??0Name@@QEAA@XZ"(ptr %t1)
  ret void
}

@"?Names@Params@@2PAUName@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @"?Buckets@Params@@2PAEA", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = add i8 %t2, 1
  store i8 %t3, ptr %t1, align 1
  %t4 = sext i32 2 to i64
  %t5 = getelementptr inbounds i8, ptr @"?Buckets@Params@@2PAEA", i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?Names@Params@@2PAUName@@A", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = zext i8 %t6 to i32
  %t12 = add nsw i32 %t11, %t10
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Name@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

