target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Probe@@3UCatProbe@@A" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  ret i32 1
L1:
  ret i32 2
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  ret i32 3
L1:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

