target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$G@UTA@@@@SAHAEAUTA@@@Z"(ptr %v43)
  %t1 = call i32 @"?f@?$G@UTB@@@@SAHAEAUTB@@@Z"(ptr %v44)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@?$G@UTA@@@@SAHAEAUTA@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 @"?GetTaskFlags@TA@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@?$G@UTA@@@@SAHAEAUTA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$G@UTB@@@@SAHAEAUTB@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 1
}

$"?f@?$G@UTB@@@@SAHAEAUTB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetTaskFlags@TA@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?GetTaskFlags@TA@@QEAAHXZ" = comdat any

