target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?may_throw@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v12, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t3 = load i32, ptr %v12, align 4
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?seen@@3HA", align 4
  ret void
}

define dso_local i32 @"?caught_inside@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v25 = alloca i32, align 4
  %t0 = sub nsw i32 0, 8
  invoke void @"?may_throw@@YAXH@Z"(i32 %t0)
          to label %L6 unwind label %L2
L6:
  br label %L3
L2:
  %cs2 = catchswitch within none [label %L4] unwind label %L1
L4:
  %cp4 = catchpad within %cs2 [ptr @"??_R0H@8", i32 0, ptr %v25]
  %t1 = load i32, ptr %v25, align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr %m0
  catchret from %cp4 to label %L5
L5:
  %t3 = load i32, ptr %m0
  ret i32 %t3
L3:
  ret i32 0
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  invoke void @"??1Holds@@QEAA@XZ"(ptr %v29)
          to label %L3 unwind label %L1
L3:
  call void @"??1Logs@@QEAA@XZ"(ptr %v28)
  %t0 = call i32 @"?caught_inside@@YAHXZ"()
  %t1 = call i32 @"?plain@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Logs@@QEAA@XZ"(ptr %v28) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

define linkonce_odr dso_local void @"??1Holds@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  invoke void @"?may_throw@@YAXH@Z"(i32 4)
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1Throws@@QEAA@XZ"(ptr %t1)
  ret void
L2:
  %cl2 = cleanuppad within none []
  call void @"??1Throws@@QEAA@XZ"(ptr %t0) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??1Holds@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Logs@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?may_throw@@YAXH@Z"(i32 1)
          to label %L3 unwind label %L1
L3:
  br label %L2
L2:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"??1Logs@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Throws@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?may_throw@@YAXH@Z"(i32 2)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Throws@@QEAA@XZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare void @__std_terminate()

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

