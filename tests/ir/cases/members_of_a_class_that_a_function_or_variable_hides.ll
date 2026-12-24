target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v@@3HA" = dso_local global i32 5, align 4

@"?a@v@@2HA" = dso_local global i32 7, align 4

@"?q@n@@3HA" = dso_local global i32 1, align 4

@"?w@u@n@@2HA" = dso_local global i32 3, align 4

define dso_local void @"?One@@YAXH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret void
}

define dso_local i32 @"?g@One@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?m@in@v@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?a@v@@2HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?f@q@n@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?q@n@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  store i32 4, ptr %v40, align 4
  %t0 = call i32 @"?g@One@@QEAAHXZ"(ptr %v40)
  %t1 = load i32, ptr @"?v@@3HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr @"?a@v@@2HA", align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?m@in@v@@QEAAHXZ"(ptr %v41)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f@q@n@@QEAAHXZ"(ptr %v42)
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr @"?w@u@n@@2HA", align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

