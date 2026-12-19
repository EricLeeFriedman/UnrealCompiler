target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  call void @"?g2@?$S1@UX@@@@QEAAXXZ"(ptr %v27)
  %t0 = load i32, ptr @"?called@@3HA", align 4
  store i32 %t0, ptr %v29, align 4
  call void @"?g2@?$S1@H@@QEAAXXZ"(ptr %v28)
  %t1 = load i32, ptr %v29, align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr @"?called@@3HA", align 4
  %t4 = icmp eq i32 %t3, 2
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi i32 [ 7, %L3 ], [ 0, %L4 ]
  ret i32 %t6
}

define linkonce_odr dso_local void @"?g2@?$S1@UX@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr @"?called@@3HA", align 4
  ret void
}

$"?g2@?$S1@UX@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?g2@?$S1@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr @"?called@@3HA", align 4
  ret void
}

$"?g2@?$S1@H@@QEAAXXZ" = comdat any

