target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?stored@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?checked@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.debugtrap()
  br label %L2
L2:
  %t2 = load i32, ptr %v13, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?checked@@YAHH@Z"(i32 42)
  store i32 %t0, ptr @"?stored@@3HA", align 4
  fence seq_cst
  %t1 = load i32, ptr @"?stored@@3HA", align 4
  ret i32 %t1
}

declare void @llvm.debugtrap()

