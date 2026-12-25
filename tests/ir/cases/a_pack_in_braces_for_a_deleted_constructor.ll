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
  %t0 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = trunc i64 7 to i32
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = trunc i64 7 to i32
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t14)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v74, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

