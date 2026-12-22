target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?check@@YA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  ret i32 %t1
}

define linkonce_odr dso_local zeroext i1 @"?check@@YA_NXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@PEAH@@YA?AW4which@@PEAH@Z"(ptr null)
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?f@@YA?AW4which@@_K@Z"(i64 0)
  %t3 = icmp eq i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"??$f@H@@YA?AW4which@@H@Z"(i32 3)
  %t6 = icmp eq i32 %t5, 0
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  ret i1 %t7
}

$"?check@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAH@@YA?AW4which@@PEAH@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i32 0
}

$"??$f@PEAH@@YA?AW4which@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@@YA?AW4which@@_K@Z"(i64 %a0) comdat {
L0:
  %v18 = alloca i64, align 8
  store i64 %a0, ptr %v18, align 8
  ret i32 1
}

$"?f@@YA?AW4which@@_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YA?AW4which@@H@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 0
}

$"??$f@H@@YA?AW4which@@H@Z" = comdat any

