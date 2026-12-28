target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 4, ptr %v48, align 4
  %t0 = call i32 @"??$make@UShared@@@@YAHPEAUShared@@@Z"(ptr %v48)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$make2@UShared@@@@YAHPEAUShared@@@Z"(ptr %v48)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$make@UShared@@@@YAHPEAUShared@@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v41, align 8
  %t1 = call i32 @"?get@?$Holder@UShared@@$01@@QEAAHXZ"(ptr %v41)
  ret i32 %t1
}

$"??$make@UShared@@@@YAHPEAUShared@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make2@UShared@@@@YAHPEAUShared@@@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %v46, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = icmp eq i32 2, 2
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 7, %L1 ], [ 3, %L2 ]
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v43, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$make2@UShared@@@@YAHPEAUShared@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Holder@UShared@@$01@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 2, 10
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?get@?$Holder@UShared@@$01@@QEAAHXZ" = comdat any

