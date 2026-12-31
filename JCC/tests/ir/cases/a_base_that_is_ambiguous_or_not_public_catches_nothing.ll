target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v62 = alloca [16 x i8], align 8
  %v63 = alloca ptr, align 8
  call void @"??$t@UA@@UPriv@@@@YAXPEBD@Z"(ptr @.str.0)
  call void @"??$t@UB@@UPriv@@@@YAXPEBD@Z"(ptr @.str.1)
  call void @"??$t@UB@@UProt@@@@YAXPEBD@Z"(ptr @.str.2)
  call void @"??$t@UA@@UD@@@@YAXPEBD@Z"(ptr @.str.3)
  call void @"??$t@UL@@UD@@@@YAXPEBD@Z"(ptr @.str.4)
  call void @"??$t@UV@@UBoth@@@@YAXPEBD@Z"(ptr @.str.5)
  call void @"??$t@UV@@UOnlyPriv@@@@YAXPEBD@Z"(ptr @.str.6)
  call void @"??$t@UA@@UM@@@@YAXPEBD@Z"(ptr @.str.7)
  call void @"??$t@UPriv@@UM@@@@YAXPEBD@Z"(ptr @.str.8)
  call void @"??$tp@UA@@UPriv@@@@YAXPEBD@Z"(ptr @.str.9)
  call void @"??$tp@UB@@UPriv@@@@YAXPEBD@Z"(ptr @.str.10)
  call void @"??$tp@UA@@UD@@@@YAXPEBD@Z"(ptr @.str.11)
  call void @"??$tp@UV@@UBoth@@@@YAXPEBD@Z"(ptr @.str.12)
  call void @"??$tp@XUD@@@@YAXPEBD@Z"(ptr @.str.13)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t0 = invoke ptr @"??0VD@@QEAA@XZ"(ptr %m0, i32 1)
          to label %L8 unwind label %L1
L8:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI4?AUVD@@")
          to label %L9 unwind label %L1
L9:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUVA@@@8", i32 0, ptr %v62]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %v62, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v62, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 5
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t2, %t10
  store i32 %t11, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L2:
  store ptr null, ptr %m1, align 8
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI2$$T")
          to label %L10 unwind label %L4
L10:
  unreachable
L4:
  %cs4 = catchswitch within none [label %L6, label %L7] unwind to caller
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0PEAX@8", i32 0, ptr null]
  %t12 = load i32, ptr @"?seen@@3HA", align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr @"?seen@@3HA", align 4
  catchret from %cp6 to label %L5
L7:
  %cp7 = catchpad within %cs4 [ptr null, i32 64, ptr null]
  %t15 = load i32, ptr @"?seen@@3HA", align 4
  %t16 = mul nsw i32 %t15, 2
  store i32 %t16, ptr @"?seen@@3HA", align 4
  catchret from %cp7 to label %L5
L5:
  %t17 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0VD@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VD@@7BVA@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8VD@@7BVB@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 5, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0VA@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = call ptr @"??0VB@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0VD@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0VA@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VA@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0VA@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0VB@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VB@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0VB@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$t@UA@@UPriv@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUPriv@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUA@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UA@@UPriv@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UB@@UPriv@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUPriv@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUB@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UB@@UPriv@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UB@@UProt@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUProt@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUB@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UB@@UProt@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UA@@UD@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUD@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUA@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UA@@UD@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UL@@UD@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 1, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUD@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUL@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UL@@UD@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UV@@UBoth@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [24 x i8], align 8
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t0 = invoke ptr @"??0Both@@QEAA@XZ"(ptr %m0, i32 1)
          to label %L5 unwind label %L1
L5:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI4?AUBoth@@")
          to label %L6 unwind label %L1
L6:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUV@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UV@@UBoth@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UV@@UOnlyPriv@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = invoke ptr @"??0OnlyPriv@@QEAA@XZ"(ptr %m0, i32 1)
          to label %L5 unwind label %L1
L5:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUOnlyPriv@@")
          to label %L6 unwind label %L1
L6:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUV@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UV@@UOnlyPriv@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UA@@UM@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUM@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUA@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UA@@UM@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$t@UPriv@@UM@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %v50 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUM@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUPriv@@@8", i32 8, ptr null]
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$t@UPriv@@UM@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$tp@UA@@UPriv@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr @"?x@?1???$tp@UA@@UPriv@@@@YAXPEBD@Z@4UPriv@@A", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3PEAUPriv@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAUA@@@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$tp@UA@@UPriv@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$tp@UB@@UPriv@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr @"?x@?1???$tp@UB@@UPriv@@@@YAXPEBD@Z@4UPriv@@A", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI3PEAUPriv@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAUB@@@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$tp@UB@@UPriv@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$tp@UA@@UD@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr @"?x@?1???$tp@UA@@UD@@@@YAXPEBD@Z@4UD@@A", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI4PEAUD@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAUA@@@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$tp@UA@@UD@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$tp@UV@@UBoth@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v59 = getelementptr inbounds i8, ptr @"?x@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4UBoth@@A", i64 0
  %t6 = call ptr @"??0Both@@QEAA@XZ"(ptr %v59, i32 1)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA")
  br label %L3
L3:
  store ptr @"?x@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4UBoth@@A", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI5PEAUBoth@@")
          to label %L8 unwind label %L4
L8:
  unreachable
L4:
  %cs4 = catchswitch within none [label %L6, label %L7] unwind to caller
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0PEAUV@@@8", i32 0, ptr null]
  %t7 = load i32, ptr @"?seen@@3HA", align 4
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?seen@@3HA", align 4
  catchret from %cp6 to label %L5
L7:
  %cp7 = catchpad within %cs4 [ptr null, i32 64, ptr null]
  %t10 = load i32, ptr @"?seen@@3HA", align 4
  %t11 = mul nsw i32 %t10, 2
  store i32 %t11, ptr @"?seen@@3HA", align 4
  catchret from %cp7 to label %L5
L5:
  ret void
}

$"??$tp@UV@@UBoth@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$tp@XUD@@@@YAXPEBD@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr @"?x@?1???$tp@XUD@@@@YAXPEBD@Z@4UD@@A", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI4PEAUD@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAX@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr @"?seen@@3HA", align 4
  catchret from %cp4 to label %L2
L2:
  ret void
}

$"??$tp@XUD@@@@YAXPEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Both@@7BP1@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Both@@7BP2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 5, ptr %t1, align 4
  br label %L2
L2:
  %t2 = call ptr @"??0P1@@QEAA@XZ"(ptr %this, i32 0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = call ptr @"??0P2@@QEAA@XZ"(ptr %t3, i32 0)
  ret ptr %this
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0OnlyPriv@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8OnlyPriv@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0OnlyPriv@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P1@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8P1@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0P1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8P2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 5, ptr %t0, align 4
  br label %L2
L2:
  ret ptr %this
}

$"??0P2@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"c\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"d\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"g\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"i\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"j\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"k\00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"l\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"m\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"n\00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_8VD@@7BVA@@@" = comdat any

@"??_8VD@@7BVA@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8VD@@7BVB@@@" = comdat any

@"??_8VD@@7BVB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0VD@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VD@@7BVA@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8VD@@7BVB@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t6, i64 4, i1 false)
  br label %L2
L2:
  %t7 = call ptr @"??0VA@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t8 = getelementptr inbounds i8, ptr %this, i64 8
  %t9 = getelementptr inbounds i8, ptr %other, i64 8
  %t10 = call ptr @"??0VB@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9, i32 0)
  ret ptr %this
}

$"??0VD@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUVD@@@8" = comdat any

@"??_R0?AUVD@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUVD@@\00" }, comdat

$"_CT??_R0?AUVD@@@8??0VD@@QEAA@AEBU0@@Z24" = comdat any

@"_CT??_R0?AUVD@@@8??0VD@@QEAA@AEBU0@@Z24" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUVD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 24, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0VD@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8VA@@7B@" = comdat any

@"??_8VA@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0VA@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VA@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t5, i64 4, i1 false)
  br label %L2
L2:
  ret ptr %this
}

$"??0VA@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUVA@@@8" = comdat any

@"??_R0?AUVA@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUVA@@\00" }, comdat

$"_CT??_R0?AUVA@@@8??0VA@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUVA@@@8??0VA@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUVA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0VA@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8VB@@7B@" = comdat any

@"??_8VB@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0VB@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8VB@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t5, i64 4, i1 false)
  br label %L2
L2:
  ret ptr %this
}

$"??0VB@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUVB@@@8" = comdat any

@"??_R0?AUVB@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUVB@@\00" }, comdat

$"_CT??_R0?AUVB@@@8??0VB@@QEAA@AEBU0@@Z168" = comdat any

@"_CT??_R0?AUVB@@@8??0VB@@QEAA@AEBU0@@Z168" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUVB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 8, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0VB@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUV@@@8" = comdat any

@"??_R0?AUV@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUV@@\00" }, comdat

$"_CT??_R0?AUV@@@84004" = comdat any

@"_CT??_R0?AUV@@@84004" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUV@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 4, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA4?AUVD@@" = comdat any

@"_CTA4?AUVD@@" = linkonce_odr unnamed_addr constant { i32, [4 x i32] } { i32 4, [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUVD@@@8??0VD@@QEAA@AEBU0@@Z24" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUVA@@@8??0VA@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUVB@@@8??0VB@@QEAA@AEBU0@@Z168" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUV@@@84004" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI4?AUVD@@" = comdat any

@"_TI4?AUVD@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA4?AUVD@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0$$T@8" = comdat any

@"??_R0$$T@8" = linkonce_odr global { ptr, ptr, [5 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [5 x i8] c".$$T\00" }, comdat

$"_CT??_R0$$T@88" = comdat any

@"_CT??_R0$$T@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0$$T@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2$$T" = comdat any

@"_CTA2$$T" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0$$T@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2$$T" = comdat any

@"_TI2$$T" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2$$T" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUPriv@@@8" = comdat any

@"??_R0?AUPriv@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUPriv@@\00" }, comdat

$"_CT??_R0?AUPriv@@@88" = comdat any

@"_CT??_R0?AUPriv@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUPriv@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"_CT??_R0?AUB@@@844" = comdat any

@"_CT??_R0?AUB@@@844" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA2?AUPriv@@" = comdat any

@"_CTA2?AUPriv@@" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUPriv@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUB@@@844" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2?AUPriv@@" = comdat any

@"_TI2?AUPriv@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2?AUPriv@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"??_R0?AUProt@@@8" = comdat any

@"??_R0?AUProt@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUProt@@\00" }, comdat

$"_CT??_R0?AUProt@@@88" = comdat any

@"_CT??_R0?AUProt@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUProt@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA1?AUProt@@" = comdat any

@"_CTA1?AUProt@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUProt@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUProt@@" = comdat any

@"_TI1?AUProt@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUProt@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUD@@@8" = comdat any

@"??_R0?AUD@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUD@@\00" }, comdat

$"_CT??_R0?AUD@@@88" = comdat any

@"_CT??_R0?AUD@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0?AUL@@@8" = comdat any

@"??_R0?AUL@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUL@@\00" }, comdat

$"_CT??_R0?AUL@@@84" = comdat any

@"_CT??_R0?AUL@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUL@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"??_R0?AUR@@@8" = comdat any

@"??_R0?AUR@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUR@@\00" }, comdat

$"_CT??_R0?AUR@@@844" = comdat any

@"_CT??_R0?AUR@@@844" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUR@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA3?AUD@@" = comdat any

@"_CTA3?AUD@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUD@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUL@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUR@@@844" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3?AUD@@" = comdat any

@"_TI3?AUD@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3?AUD@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8Both@@7BP1@@@" = comdat any

@"??_8Both@@7BP1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Both@@7BP2@@@" = comdat any

@"??_8Both@@7BP2@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Both@@7BP1@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Both@@7BP2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t6, i64 4, i1 false)
  br label %L2
L2:
  %t7 = call ptr @"??0P1@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t8 = getelementptr inbounds i8, ptr %this, i64 8
  %t9 = getelementptr inbounds i8, ptr %other, i64 8
  %t10 = call ptr @"??0P2@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9, i32 0)
  ret ptr %this
}

$"??0Both@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUBoth@@@8" = comdat any

@"??_R0?AUBoth@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUBoth@@\00" }, comdat

$"_CT??_R0?AUBoth@@@8??0Both@@QEAA@AEBU0@@Z24" = comdat any

@"_CT??_R0?AUBoth@@@8??0Both@@QEAA@AEBU0@@Z24" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBoth@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 24, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Both@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8P1@@7B@" = comdat any

@"??_8P1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0P1@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8P1@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t5, i64 4, i1 false)
  br label %L2
L2:
  ret ptr %this
}

$"??0P1@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUP1@@@8" = comdat any

@"??_R0?AUP1@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUP1@@\00" }, comdat

$"_CT??_R0?AUP1@@@8??0P1@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUP1@@@8??0P1@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP1@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0P1@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8P2@@7B@" = comdat any

@"??_8P2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0P2@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8P2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t5, i64 4, i1 false)
  br label %L2
L2:
  ret ptr %this
}

$"??0P2@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUP2@@@8" = comdat any

@"??_R0?AUP2@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AUP2@@\00" }, comdat

$"_CT??_R0?AUP2@@@8??0P2@@QEAA@AEBU0@@Z168" = comdat any

@"_CT??_R0?AUP2@@@8??0P2@@QEAA@AEBU0@@Z168" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP2@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 8, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0P2@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA4?AUBoth@@" = comdat any

@"_CTA4?AUBoth@@" = linkonce_odr unnamed_addr constant { i32, [4 x i32] } { i32 4, [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUBoth@@@8??0Both@@QEAA@AEBU0@@Z24" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUP1@@@8??0P1@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUP2@@@8??0P2@@QEAA@AEBU0@@Z168" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUV@@@84004" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI4?AUBoth@@" = comdat any

@"_TI4?AUBoth@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA4?AUBoth@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8OnlyPriv@@7B@" = comdat any

@"??_8OnlyPriv@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

define linkonce_odr dso_local ptr @"??0OnlyPriv@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8OnlyPriv@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t5, i64 4, i1 false)
  br label %L2
L2:
  ret ptr %this
}

$"??0OnlyPriv@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUOnlyPriv@@@8" = comdat any

@"??_R0?AUOnlyPriv@@@8" = linkonce_odr global { ptr, ptr, [15 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [15 x i8] c".?AUOnlyPriv@@\00" }, comdat

$"_CT??_R0?AUOnlyPriv@@@8??0OnlyPriv@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUOnlyPriv@@@8??0OnlyPriv@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUOnlyPriv@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0OnlyPriv@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUOnlyPriv@@" = comdat any

@"_CTA1?AUOnlyPriv@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUOnlyPriv@@@8??0OnlyPriv@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUOnlyPriv@@" = comdat any

@"_TI1?AUOnlyPriv@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUOnlyPriv@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUM@@@8" = comdat any

@"??_R0?AUM@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUM@@\00" }, comdat

$"_CT??_R0?AUM@@@88" = comdat any

@"_CT??_R0?AUM@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUM@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA3?AUM@@" = comdat any

@"_CTA3?AUM@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUM@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUPriv@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUB@@@844" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3?AUM@@" = comdat any

@"_TI3?AUM@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3?AUM@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"?x@?1???$tp@UA@@UPriv@@@@YAXPEBD@Z@4UPriv@@A" = comdat any

@"?x@?1???$tp@UA@@UPriv@@@@YAXPEBD@Z@4UPriv@@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"??_R0PEAUPriv@@@8" = comdat any

@"??_R0PEAUPriv@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".PEAUPriv@@\00" }, comdat

$"_CT??_R0PEAUPriv@@@88" = comdat any

@"_CT??_R0PEAUPriv@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUPriv@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUB@@@8" = comdat any

@"??_R0PEAUB@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUB@@\00" }, comdat

$"_CT??_R0PEAUB@@@884" = comdat any

@"_CT??_R0PEAUB@@@884" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA3PEAUPriv@@" = comdat any

@"_CTA3PEAUPriv@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUPriv@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUB@@@884" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3PEAUPriv@@" = comdat any

@"_TI3PEAUPriv@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3PEAUPriv@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEAUA@@@8" = comdat any

@"??_R0PEAUA@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUA@@\00" }, comdat

$"?x@?1???$tp@UB@@UPriv@@@@YAXPEBD@Z@4UPriv@@A" = comdat any

@"?x@?1???$tp@UB@@UPriv@@@@YAXPEBD@Z@4UPriv@@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"?x@?1???$tp@UA@@UD@@@@YAXPEBD@Z@4UD@@A" = comdat any

@"?x@?1???$tp@UA@@UD@@@@YAXPEBD@Z@4UD@@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", comdat, align 4

$"??_R0PEAUD@@@8" = comdat any

@"??_R0PEAUD@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUD@@\00" }, comdat

$"_CT??_R0PEAUD@@@88" = comdat any

@"_CT??_R0PEAUD@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUL@@@8" = comdat any

@"??_R0PEAUL@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUL@@\00" }, comdat

$"_CT??_R0PEAUL@@@88" = comdat any

@"_CT??_R0PEAUL@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUL@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUR@@@8" = comdat any

@"??_R0PEAUR@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUR@@\00" }, comdat

$"_CT??_R0PEAUR@@@884" = comdat any

@"_CT??_R0PEAUR@@@884" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUR@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA4PEAUD@@" = comdat any

@"_CTA4PEAUD@@" = linkonce_odr unnamed_addr constant { i32, [4 x i32] } { i32 4, [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUD@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUL@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUR@@@884" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI4PEAUD@@" = comdat any

@"_TI4PEAUD@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA4PEAUD@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"?x@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4UBoth@@A" = comdat any

@"?x@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4UBoth@@A" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA" = comdat any

@"?$TSS0@?1???$tp@UV@@UBoth@@@@YAXPEBD@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"??_R0PEAUBoth@@@8" = comdat any

@"??_R0PEAUBoth@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".PEAUBoth@@\00" }, comdat

$"_CT??_R0PEAUBoth@@@88" = comdat any

@"_CT??_R0PEAUBoth@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 5, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUBoth@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUP1@@@8" = comdat any

@"??_R0PEAUP1@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".PEAUP1@@\00" }, comdat

$"_CT??_R0PEAUP1@@@88" = comdat any

@"_CT??_R0PEAUP1@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 5, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUP1@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUP2@@@8" = comdat any

@"??_R0PEAUP2@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".PEAUP2@@\00" }, comdat

$"_CT??_R0PEAUP2@@@888" = comdat any

@"_CT??_R0PEAUP2@@@888" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 5, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUP2@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 8, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUV@@@8" = comdat any

@"??_R0PEAUV@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEAUV@@\00" }, comdat

$"_CT??_R0PEAUV@@@88004" = comdat any

@"_CT??_R0PEAUV@@@88004" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUV@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 4, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA5PEAUBoth@@" = comdat any

@"_CTA5PEAUBoth@@" = linkonce_odr unnamed_addr constant { i32, [5 x i32] } { i32 5, [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUBoth@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUP1@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUP2@@@888" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUV@@@88004" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI5PEAUBoth@@" = comdat any

@"_TI5PEAUBoth@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA5PEAUBoth@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"?x@?1???$tp@XUD@@@@YAXPEBD@Z@4UD@@A" = comdat any

@"?x@?1???$tp@XUD@@@@YAXPEBD@Z@4UD@@A" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

