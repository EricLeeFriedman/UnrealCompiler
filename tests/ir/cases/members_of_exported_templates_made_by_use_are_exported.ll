target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport ptr @"?GetInstance@?$TC@UFG@@@@SAAEAU?$W@UFG@@@@XZ"() {
L0:
  ret ptr @"static.52.4"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [1 x i8], align 1
  %t0 = call ptr @"?Create@?$F@$00H@@SAPEAU?$R@$00@@XZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?f@?$D@H@@QEAAHXZ"(ptr %v54)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"?g@?$D@H@@QEAAHXZ"(ptr %v54)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?Use@?$TC@UFG@@@@SAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define weak_odr dso_local dllexport ptr @"?Create@?$F@$00H@@SAPEAU?$R@$00@@XZ"() comdat {
L0:
  ret ptr @"?x@?1??Create@?$F@$00H@@SAPEAU?$R@$00@@XZ@4U3@A"
}

$"?Create@?$F@$00H@@SAPEAU?$R@$00@@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?f@?$D@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$D@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$D@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?g@?$D@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Use@?$TC@UFG@@@@SAHXZ"() comdat {
L0:
  %t0 = call ptr @"?GetInstance@?$TC@UFG@@@@SAAEAU?$W@UFG@@@@XZ"()
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

$"?Use@?$TC@UFG@@@@SAHXZ" = comdat any

@"static.52.4" = internal global [8 x i8] zeroinitializer, align 8

$"?x@?1??Create@?$F@$00H@@SAPEAU?$R@$00@@XZ@4U3@A" = comdat any

@"?x@?1??Create@?$F@$00H@@SAPEAU?$R@$00@@XZ@4U3@A" = weak_odr dso_local dllexport global [4 x i8] c"\01\00\00\00", comdat, align 4

