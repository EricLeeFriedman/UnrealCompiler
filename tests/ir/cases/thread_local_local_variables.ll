target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.12.0")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.12.0")
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i32, align 4
  %t0 = call i32 @"?f@@YAHXZ"()
  store i32 %t0, ptr %v18, align 4
  %t1 = call i32 @"?f@@YAHXZ"()
  %t2 = load i32, ptr %v18, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v18, align 4
  %t4 = call ptr @"?g@@YAPEAXPEAX@Z"(ptr %v18)
  %t5 = load i32, ptr %v18, align 4
  %t6 = call ptr @"?g@@YAPEAXPEAX@Z"(ptr null)
  %t7 = icmp eq ptr %t6, %v18
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"?g@@YAPEAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"?b@?1??g@@YAPEAXPEAX@Z@4PEAXEA")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"?b@?1??g@@YAPEAXPEAX@Z@4PEAXEA")
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %v16, align 8
  %t3 = load ptr, ptr %v13, align 8
  %t4 = call ptr @llvm.threadlocal.address.p0(ptr @"?b@?1??g@@YAPEAXPEAX@Z@4PEAXEA")
  store ptr %t3, ptr %t4, align 8
  %t5 = load ptr, ptr %v16, align 8
  ret ptr %t5
}

$"?g@@YAPEAXPEAX@Z" = comdat any

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.12.0" = internal thread_local global i32 3, align 4

$"?b@?1??g@@YAPEAXPEAX@Z@4PEAXEA" = comdat any

@"?b@?1??g@@YAPEAXPEAX@Z@4PEAXEA" = linkonce_odr dso_local thread_local global ptr null, comdat, align 8

