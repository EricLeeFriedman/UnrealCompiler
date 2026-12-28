target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?invalid@@YAPEAXXZ"() {
L0:
  %t0 = load ptr, ptr @"static.23.0", align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  %t0 = call ptr @"?allocating@?$Table@H@@QEAAPEAUBucket@@XZ"(ptr %m0)
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = sext i32 2 to i64
  %t3 = icmp eq i64 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v25, align 4
  %t5 = or i32 %t4, 1
  store i32 %t5, ptr %v25, align 4
  br label %L2
L2:
  %t6 = call ptr @"?invalid@@YAPEAXXZ"()
  %t7 = ptrtoint ptr %t6 to i64
  %t8 = sub nsw i32 0, 1
  %t9 = sext i32 %t8 to i64
  %t10 = icmp eq i64 %t7, %t9
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load i32, ptr %v25, align 4
  %t12 = or i32 %t11, 2
  store i32 %t12, ptr %v25, align 4
  br label %L4
L4:
  %t13 = load i32, ptr %v25, align 4
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"?allocating@?$Table@H@@QEAAPEAUBucket@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr @"?is_allocating@?1??allocating@?$Table@H@@QEAAPEAUBucket@@XZ@4QEAU3@EA", align 8
  ret ptr %t0
}

$"?allocating@?$Table@H@@QEAAPEAUBucket@@XZ" = comdat any

@"static.23.0" = internal constant [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 8

$"?is_allocating@?1??allocating@?$Table@H@@QEAAPEAUBucket@@XZ@4QEAU3@EA" = comdat any

@"?is_allocating@?1??allocating@?$Table@H@@QEAAPEAUBucket@@XZ@4QEAU3@EA" = linkonce_odr dso_local constant [8 x i8] c"\02\00\00\00\00\00\00\00", comdat, align 8

