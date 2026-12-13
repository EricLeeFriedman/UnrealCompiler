target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?ReadEarly@@YAHXZ"()
  store i32 %t0, ptr @"?Early@@3HA", align 4
  ret void
}

@"?Early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?RenderThread@Statics@@2V?$TAtomic@W4Type@Threads@@@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?RenderThread_Local@Statics@@2V?$TAtomic@W4Type@Threads@@@@A" = dso_local global [4 x i8] c"\01\01\00\00", align 4

@"?Plain@@3U?$Basic@H@Atomic@Impl@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

@"?Both@@3U?$Counted@_J@Atomic@Impl@@A" = dso_local global [16 x i8] c"\03\00\00\00\00\00\00\00(\00\00\00)\00\00\00", align 8

define dso_local i32 @"?ReadEarly@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Load@?$TAtomic@W4Type@Threads@@@@QEBA?AW4Type@Threads@@XZ"(ptr @"?RenderThread@Statics@@2V?$TAtomic@W4Type@Threads@@@@A")
  %t1 = call i32 @"?Load@?$TAtomic@W4Type@Threads@@@@QEBA?AW4Type@Threads@@XZ"(ptr @"?RenderThread_Local@Statics@@2V?$TAtomic@W4Type@Threads@@@@A")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?Plain@@3U?$Basic@H@Atomic@Impl@@A", align 4
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i64, ptr @"?Both@@3U?$Counted@_J@Atomic@Impl@@A", align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr @"?Both@@3U?$Counted@_J@Atomic@Impl@@A", i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000000
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr @"?Both@@3U?$Counted@_J@Atomic@Impl@@A", i64 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10000000
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca i32, align 4
  %t0 = add nsw i32 1, 2570
  %t1 = add nsw i32 %t0, 70000
  %t2 = add nsw i32 %t1, 300000
  %t3 = add nsw i32 %t2, 40000000
  %t4 = add nsw i32 %t3, 410000000
  store i32 %t4, ptr %v77, align 4
  %t5 = load i32, ptr @"?Early@@3HA", align 4
  %t6 = load i32, ptr %v77, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?Load@?$TAtomic@W4Type@Threads@@@@QEBA?AW4Type@Threads@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Load@?$TAtomic@W4Type@Threads@@@@QEBA?AW4Type@Threads@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

