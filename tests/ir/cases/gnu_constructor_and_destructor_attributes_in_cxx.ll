target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?early@@YAXXZ"() {
L0:
  store i32 40, ptr @"?g@@3HA", align 4
  ret void
}

define internal void @"?later@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?g@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"?early@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 200, ptr @"?later@@YAXXZ", ptr null }]

