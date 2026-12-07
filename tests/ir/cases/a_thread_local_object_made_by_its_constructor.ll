target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.13.0")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.13.0.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v13 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call i32 @"?seed@@YAHXZ"()
  store i32 %t6, ptr %v13, align 4
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.13.0")
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = load i32, ptr %t7, align 4
  ret i32 %t10
}

define dso_local i32 @"?seed@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %t0 = call i32 @"?f@@YAHXZ"()
  store i32 %t0, ptr %v22, align 4
  %t1 = call i32 @"?f@@YAHXZ"()
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v22, align 4
  %t4 = load i32, ptr %v22, align 4
  %t5 = call i32 @"?g@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?g@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?g@@YAHXZ"() comdat {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"?p@?1??g@@YAHXZ@4UP@@A")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"??__J?1??g@@YAHXZ@51")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v19 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call ptr @"??0P@@QEAA@XZ"(ptr %v19)
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"?p@?1??g@@YAHXZ@4UP@@A")
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  ret i32 %t8
}

$"?g@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?seed@@YAHXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0P@@QEAA@XZ" = comdat any

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.13.0" = internal thread_local global i32 0, align 4

@"static.13.0.thread" = internal thread_local global i32 0, align 4

$"?p@?1??g@@YAHXZ@4UP@@A" = comdat any

@"?p@?1??g@@YAHXZ@4UP@@A" = linkonce_odr dso_local thread_local global [4 x i8] zeroinitializer, comdat, align 4

@"??__J?1??g@@YAHXZ@51" = linkonce_odr thread_local global i32 0, comdat, align 4

$"??__J?1??g@@YAHXZ@51" = comdat any

