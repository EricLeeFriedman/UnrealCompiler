target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?dead@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.20.0")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.20.0.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v20 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call ptr @"??0Q@@QEAA@XZ"(ptr %v20)
  %t7 = call i32 @__tlregdtor(ptr @"static.end.0")
  br label %L2
L2:
  %t8 = call ptr @llvm.threadlocal.address.p0(ptr @"static.20.0")
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHXZ"()
  %t1 = call i32 @"?h@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Q@@QEAA@XZ"(ptr @"static.20.0")
  ret void
}

define linkonce_odr dso_local ptr @"??0Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?g@@YAHXZ"() comdat {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"?q@?1??g@@YAHXZ@4UQ@@A")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"??__J?1??g@@YAHXZ@51")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v18 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call ptr @"??0Q@@QEAA@XZ"(ptr %v18)
  %t7 = call i32 @__tlregdtor(ptr @"static.end.1")
  br label %L2
L2:
  %t8 = call ptr @llvm.threadlocal.address.p0(ptr @"?q@?1??g@@YAHXZ@4UQ@@A")
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  ret i32 %t9
}

$"?g@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?dead@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?dead@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@QEAA@XZ" = comdat any

define internal void @"static.end.1"() {
L0:
  call void @"??1Q@@QEAA@XZ"(ptr @"?q@?1??g@@YAHXZ@4UQ@@A")
  ret void
}

declare dso_local i32 @__tlregdtor(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.20.0" = internal thread_local global [4 x i8] zeroinitializer, align 4

@"static.20.0.thread" = internal thread_local global i32 0, align 4

$"?q@?1??g@@YAHXZ@4UQ@@A" = comdat any

@"?q@?1??g@@YAHXZ@4UQ@@A" = linkonce_odr dso_local thread_local global [4 x i8] zeroinitializer, comdat, align 4

@"??__J?1??g@@YAHXZ@51" = linkonce_odr thread_local global i32 0, comdat, align 4

$"??__J?1??g@@YAHXZ@51" = comdat any

