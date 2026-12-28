target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Made@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@XZ"(ptr @"?Names@@3PAUName@@A")
  %t1 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 16
  %t2 = call ptr @"??0Name@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 32
  %t4 = call ptr @"??0Name@@QEAA@XZ"(ptr %t3)
  %t5 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?Names@@3PAUName@@A" = dso_local global [48 x i8] zeroinitializer, align 16

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Point@@QEAA@XZ"(ptr @"?Points@@3PAUPoint@@A")
  %t1 = getelementptr inbounds i8, ptr @"?Points@@3PAUPoint@@A", i64 8
  %t2 = call ptr @"??0Point@@QEAA@XZ"(ptr %t1)
  ret void
}

@"?Points@@3PAUPoint@@A" = internal global [16 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr @"?Points@@3PAUPoint@@A", i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = icmp eq ptr %t21, null
  br i1 %t22, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t23 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t24 = add nsw i32 %t16, %t23
  ret i32 %t24
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 32
  call void @"??1Name@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr @"?Names@@3PAUName@@A", i64 16
  call void @"??1Name@@QEAA@XZ"(ptr %t1)
  call void @"??1Name@@QEAA@XZ"(ptr @"?Names@@3PAUName@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?Made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Made@@3HA", align 4
  %t4 = load i32, ptr @"?Made@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Point@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Point@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Name@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

