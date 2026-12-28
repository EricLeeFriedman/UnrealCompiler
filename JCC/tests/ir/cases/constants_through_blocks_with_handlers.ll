target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 11, i32 5, i32 3, i32 8, i32 5, i32 6)
  ret i32 0
}

@.str.0 = private unnamed_addr constant [19 x i8] c"%d %d %d %d %d %d\0A\00", align 1

declare dso_local i32 @"printf"(ptr, ...)

