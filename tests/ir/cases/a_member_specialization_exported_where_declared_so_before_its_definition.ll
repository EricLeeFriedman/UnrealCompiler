target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport ptr @"?GetInstance@?$Commands@UViewport@@@@SAAEAU?$Weak@UViewport@@@@XZ"() {
L0:
  ret ptr @"static.25.1"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?GetInstance@?$Commands@UViewport@@@@SAAEAU?$Weak@UViewport@@@@XZ"()
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

@"static.25.1" = internal global [8 x i8] zeroinitializer, align 8

