target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?GMap@@3UFMap@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$IsObjectTraceable@$00@FTraceFilter@@SA_NPEBUUObject@@@Z"(ptr null)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = call zeroext i1 @"??$IsObjectTraceable@$0A@@FTraceFilter@@SA_NPEBUUObject@@@Z"(ptr null)
  %t2 = xor i1 %t1, true
  br label %L2
L2:
  %t3 = phi i1 [ false, %L0 ], [ %t2, %L1 ]
  br i1 %t3, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t4 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t4
}

define weak_odr dso_local dllexport zeroext i1 @"??$IsObjectTraceable@$00@FTraceFilter@@SA_NPEBUUObject@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call ptr @"?Find@FMap@@QEBAPEBXPEBUUObject@@@Z"(ptr @"?GMap@@3UFMap@@A", ptr %t0)
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"??$IsObjectTraceable@$00@FTraceFilter@@SA_NPEBUUObject@@@Z" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"??$IsObjectTraceable@$0A@@FTraceFilter@@SA_NPEBUUObject@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  ret i1 false
L2:
  %t3 = load ptr, ptr %v28, align 8
  %t4 = call ptr @"?Find@FMap@@QEBAPEBXPEBUUObject@@@Z"(ptr @"?GMap@@3UFMap@@A", ptr %t3)
  %t5 = icmp eq ptr %t4, null
  ret i1 %t5
}

$"??$IsObjectTraceable@$0A@@FTraceFilter@@SA_NPEBUUObject@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Find@FMap@@QEBAPEBXPEBUUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = sext i32 1 to i64
  %t3 = inttoptr i64 %t2 to ptr
  br label %L3
L3:
  %t4 = phi ptr [ null, %L1 ], [ %t3, %L2 ]
  ret ptr %t4
}

$"?Find@FMap@@QEBAPEBXPEBUUObject@@@Z" = comdat any

