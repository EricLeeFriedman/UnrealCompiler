target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?take@@YAPEAXXZ"() {
L0:
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca ptr, align 8
  %t0 = call ptr @"?take@@YAPEAXXZ"()
  store ptr %t0, ptr %v14, align 8
  %t1 = load ptr, ptr %v14, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX@Z"(ptr %t1)
  br label %L2
L2:
  %t3 = load ptr, ptr %v14, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t3)
  br label %L4
L4:
  ret i32 0
}

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

