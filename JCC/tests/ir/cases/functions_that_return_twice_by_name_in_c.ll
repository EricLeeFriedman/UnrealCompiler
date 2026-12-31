target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"buffer" = dso_local global [64 x i64] zeroinitializer, align 16

define dso_local i32 @"run"() {
L0:
  %v20 = alloca i32, align 4
  store i32 1, ptr %v20, align 4
  %t0 = call i32 @"setjmp"(ptr @"buffer")
  %t1 = icmp ne i32 %t0, 0
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  store i32 2, ptr %v20, align 4
  br label %L2
L2:
  %t3 = load i32, ptr %v20, align 4
  %t4 = icmp sgt i32 %t3, 100
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"vfork"()
  %t6 = load i32, ptr %v20, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v20, align 4
  br label %L4
L4:
  %t8 = load i32, ptr %v20, align 4
  %t9 = call i32 @"__sigsetjmp"(ptr @"buffer", i32 0)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

declare dso_local i32 @"setjmp"(ptr) returns_twice

declare dso_local i32 @"vfork"() returns_twice

declare dso_local i32 @"__sigsetjmp"(ptr, i32) returns_twice

