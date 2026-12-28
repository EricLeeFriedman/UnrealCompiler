target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v18, align 4
  %t5 = icmp sgt i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr @"static.17.0", align 8
  %t7 = load ptr, ptr %v19, align 8
  %t8 = load i32, ptr %v18, align 4
  %t9 = sub nsw i32 %t8, 1
  call void %t6(i32 %t9, ptr %t7)
  br label %L2
L2:
  ret void
}

define dso_local i32 @"?sum_down@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v14 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 0, ptr %v16, align 4
  %t0 = load ptr, ptr @"static.17.0", align 8
  %t1 = load i32, ptr %v14, align 4
  call void %t0(i32 %t1, ptr %v16)
  %t2 = load i32, ptr %v16, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?sum_down@@YAHH@Z"(i32 4)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?sum_down@@YAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.0.invoke"(i32 %a0, ptr %a1) {
L0:
  call void @"lambda.0"(ptr null, i32 %a0, ptr %a1)
  ret void
}

@"static.17.0" = internal global <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

