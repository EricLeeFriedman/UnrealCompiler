target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Slot@Info@@2HA" = dso_local global i32 4, align 4

define dso_local ptr @"?GetTypeId@Info@@SAQEBXXZ"() {
L0:
  ret ptr @"?Slot@Info@@2HA"
}

define dso_local ptr @"?First@Info@@QEBAQEBHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?Slot@Info@@2HA"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [1 x i8], align 1
  %t0 = call ptr @"?GetTypeId@Info@@SAQEBXXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"?First@Info@@QEBAQEBHXZ"(ptr %v20)
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

