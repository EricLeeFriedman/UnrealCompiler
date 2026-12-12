target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [1 x i8], align 1
  %t0 = call ptr @"?Get@Mesh@@QEBAPEBUIdx@@XZ"(ptr %v28)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"?Get@Mesh@@QEBAPEBUIdx@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?InvalidTriangle@Mesh@@2UIdx@@B"
}

$"?Get@Mesh@@QEBAPEBUIdx@@XZ" = comdat any

$"?InvalidTriangle@Mesh@@2UIdx@@B" = comdat any

@"?InvalidTriangle@Mesh@@2UIdx@@B" = linkonce_odr dso_local constant [12 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF", comdat, align 4

