target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?usage@@YAXXZ"() {
L0:
  %v15 = alloca <4 x i8>, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?usage@@YAXXZ"()
  ret i32 7
}

