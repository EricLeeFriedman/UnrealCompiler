target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 31)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 22)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 7)
  call void @"?told@@YAXH@Z"(i32 7)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 7)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v173 = alloca i32, align 4
  store i32 %a0, ptr %v173, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v173, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

