target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v@@3UV@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??IV@@QEAAPEAPEAHXZ"(ptr @"?v@@3UV@@A")
  store ptr %t0, ptr @"?out@@3PEAPEAHEA", align 8
  ret void
}

@"?out@@3PEAPEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??IV@@QEAAPEAPEAHXZ"(ptr @"?v@@3UV@@A")
  store ptr %t0, ptr @"?bracketed@@3PEAPEAHEA", align 8
  ret void
}

@"?bracketed@@3PEAPEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?rows@@3PAUNext@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?rows@@3PAUNext@@A", i64 %t1
  %t3 = call ptr @"??INext@@QEAAPEAU0@XZ"(ptr %t2)
  store ptr %t3, ptr @"?row@@3PEAUNext@@EA", align 8
  ret void
}

@"?row@@3PEAUNext@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?plain@@3UPlain@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?address@@3PEAUPlain@@EA" = dso_local global <{ ptr }> <{ ptr @"?plain@@3UPlain@@A" }>, align 8

@"?t@@3UT@@B" = internal constant [4 x i8] c"\04\00\00\00", align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??IT@@QEBAPEBHXZ"(ptr @"?t@@3UT@@B")
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?number@@3HA", align 4
  ret void
}

@"?number@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?u@@3UU@@B" = internal global [1 x i8] zeroinitializer, align 1

@"?sized@@3PAHA" = dso_local global [7 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?out@@3PEAPEAHEA", align 8
  %t1 = icmp eq ptr %t0, @"?v@@3UV@@A"
  %t2 = load ptr, ptr @"?row@@3PEAUNext@@EA", align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?rows@@3PAUNext@@A", i64 %t4
  %t6 = icmp eq ptr %t2, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = zext i1 %t1 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = load i32, ptr @"?number@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = sext i32 %t12 to i64
  %t14 = add i64 %t13, 28
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??IV@@QEAAPEAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??IV@@QEAAPEAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??INext@@QEAAPEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??INext@@QEAAPEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??IT@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??IT@@QEBAPEBHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

