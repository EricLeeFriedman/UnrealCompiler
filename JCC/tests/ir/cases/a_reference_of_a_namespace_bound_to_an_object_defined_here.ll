target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?EventImpl@@3UNode@@A" = internal global [16 x i8] zeroinitializer, align 8

@"?Event@@3AEAUNode@@EA" = dso_local constant ptr @"?EventImpl@@3UNode@@A", align 8

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Event@@3AEAUNode@@EA", align 8
  %t1 = call i32 @"?Initialize@Node@@QEAAHH@Z"(ptr %t0, i32 5)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  %t1 = load ptr, ptr @"?Event@@3AEAUNode@@EA", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Initialize@Node@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v15, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?Initialize@Node@@QEAAHH@Z" = comdat any

