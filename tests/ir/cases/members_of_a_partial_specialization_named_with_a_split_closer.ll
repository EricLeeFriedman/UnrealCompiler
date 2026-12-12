target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 3, ptr %v41, align 4
  %t0 = call zeroext i1 @"?IsValid@?$Handle@MX@Storage@@QEBA_NXZ"(ptr %v41)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t1
}

define weak_odr dso_local dllexport zeroext i1 @"?IsValid@?$Handle@MX@Storage@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"?IsValid@?$Handle@MX@Storage@@QEBA_NXZ" = comdat any

