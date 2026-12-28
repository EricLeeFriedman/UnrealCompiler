target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$Is@$00@F@@SA_NPEBH@Z"(ptr null)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t1
}

define weak_odr dso_local dllexport zeroext i1 @"??$Is@$00@F@@SA_NPEBH@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp eq ptr %t0, null
  br label %L3
L2:
  %t2 = load ptr, ptr %v22, align 8
  %t3 = icmp ne ptr %t2, null
  br label %L3
L3:
  %t4 = phi i1 [ %t1, %L1 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"??$Is@$00@F@@SA_NPEBH@Z" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"??$Is@$0A@@F@@SA_NPEBH@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp eq ptr %t0, null
  br label %L3
L2:
  %t2 = load ptr, ptr %v22, align 8
  %t3 = icmp ne ptr %t2, null
  br label %L3
L3:
  %t4 = phi i1 [ %t1, %L1 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"??$Is@$0A@@F@@SA_NPEBH@Z" = comdat any

