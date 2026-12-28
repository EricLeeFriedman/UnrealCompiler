target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?N@@3UNode@@A" = internal global [16 x i8] zeroinitializer, align 8

@"?G@@3UNode@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?N@@3UNode@@A", align 4
  %t1 = load i32, ptr @"?G@@3UNode@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?g2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@@YAHXZ"()
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  store i32 3, ptr @"?G@@3UNode@@A", align 4
  %t0 = call i32 @"?g2@@YAHXZ"()
  ret i32 %t0
}

