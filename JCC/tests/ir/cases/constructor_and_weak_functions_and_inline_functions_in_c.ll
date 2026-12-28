target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"started" = internal global i32 0, align 4

define internal void @"at_start"() {
L0:
  store i32 42, ptr @"started", align 4
  ret void
}

define weak dso_local i32 @"hook"() {
L0:
  ret i32 7
}

define weak_odr dso_local i32 @"cube"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"cube" = comdat any

define dso_local i32 @"run"() {
L0:
  %t0 = load i32, ptr @"started", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"hook"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"sq"(i32 3)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"cube"(i32 2)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"sq"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"at_start", ptr null }]

