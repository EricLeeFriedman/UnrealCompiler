target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?outer_return@@YAPEAXH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = call ptr @llvm.returnaddress(i32 0)
  ret ptr %t1
L3:
  %t2 = call ptr @llvm.returnaddress(i32 1)
  ret ptr %t2
L4:
  %t3 = call ptr @llvm.returnaddress(i32 2)
  ret ptr %t3
L1:
  unreachable
}

define dso_local ptr @"?outer_frame@@YAPEAXXZ"() {
L0:
  %t0 = call ptr @llvm.frameaddress.p0(i32 2)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?outer_return@@YAPEAXH@Z"(i32 0)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"?outer_frame@@YAPEAXXZ"()
  %t3 = icmp ne ptr %t2, null
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

declare ptr @llvm.returnaddress(i32)

declare ptr @llvm.frameaddress.p0(i32)

