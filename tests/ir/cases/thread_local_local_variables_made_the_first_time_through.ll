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
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.14.0")
  %t8 = call ptr @llvm.threadlocal.address.p0(ptr @"static.13.0.thread")
  %t9 = load i32, ptr %t8, align 4
  %t10 = and i32 %t9, 2
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = or i32 %t9, 2
  store i32 %t12, ptr %t8, align 4
  %v14 = getelementptr inbounds i8, ptr %t7, i64 0
  %t13 = call i32 @"?seed@@YAHXZ"()
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v14, align 4
  br label %L4
L4:
  %t15 = call ptr @llvm.threadlocal.address.p0(ptr @"static.13.0")
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = load i32, ptr %t15, align 4
  %t19 = call ptr @llvm.threadlocal.address.p0(ptr @"static.14.0")
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?seed@@YAHXZ"() {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = call i32 @"?g@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?g@@YAHXZ"() comdat {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"?p@?1??g@@YAHXZ@4HA")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"??__J?1??g@@YAHXZ@51")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v16 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call i32 @"?seed@@YAHXZ"()
  store i32 %t6, ptr %v16, align 4
  br label %L2
L2:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"?q@?1??g@@YAHXZ@4HA")
  %t8 = call ptr @llvm.threadlocal.address.p0(ptr @"??__J?1??g@@YAHXZ@51")
  %t9 = load i32, ptr %t8, align 4
  %t10 = and i32 %t9, 2
  %t11 = icmp eq i32 %t10, 0
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = or i32 %t9, 2
  store i32 %t12, ptr %t8, align 4
  %v17 = getelementptr inbounds i8, ptr %t7, i64 0
  %t13 = call i32 @"?seed@@YAHXZ"()
  store i32 %t13, ptr %v17, align 4
  br label %L4
L4:
  %t14 = call ptr @llvm.threadlocal.address.p0(ptr @"?p@?1??g@@YAHXZ@4HA")
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = call ptr @llvm.threadlocal.address.p0(ptr @"?q@?1??g@@YAHXZ@4HA")
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

$"?g@@YAHXZ" = comdat any

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.13.0" = internal thread_local global i32 0, align 4

@"static.13.0.thread" = internal thread_local global i32 0, align 4

@"static.14.0" = internal thread_local global i32 0, align 4

$"?p@?1??g@@YAHXZ@4HA" = comdat any

@"?p@?1??g@@YAHXZ@4HA" = linkonce_odr dso_local thread_local global i32 0, comdat, align 4

@"??__J?1??g@@YAHXZ@51" = linkonce_odr thread_local global i32 0, comdat, align 4

$"??__J?1??g@@YAHXZ@51" = comdat any

$"?q@?1??g@@YAHXZ@4HA" = comdat any

@"?q@?1??g@@YAHXZ@4HA" = linkonce_odr dso_local thread_local global i32 0, comdat, align 4

