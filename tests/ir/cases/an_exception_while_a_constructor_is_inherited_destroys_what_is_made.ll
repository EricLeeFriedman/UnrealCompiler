target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

define dso_local void @"?step@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr @"?throw_at@@3HA", align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v13, align 4
  store i32 %t3, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define dso_local void @"?ended@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = icmp slt i32 %t0, 10000000
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?log@@3HA", align 4
  br label %L2
L2:
  ret void
}

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  %v66 = alloca [12 x i8], align 4
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  store i32 0, ptr @"?log@@3HA", align 4
  %t0 = load i32, ptr %v64, align 4
  store i32 %t0, ptr @"?throw_at@@3HA", align 4
  %t1 = getelementptr inbounds i8, ptr %v66, i64 1
  %t2 = invoke ptr @"??0Arg@@QEAA@H@Z"(ptr %m0, i32 2)
          to label %L12 unwind label %L1
L12:
  %t3 = invoke ptr @"??0A@@QEAA@XZ"(ptr %v66)
          to label %L13 unwind label %L3
L13:
  %t4 = invoke ptr @"??0B@@QEAA@AEBUArg@@@Z"(ptr %t1, ptr %m0)
          to label %L14 unwind label %L4
L14:
  %t5 = getelementptr inbounds i8, ptr %v66, i64 1
  %t6 = getelementptr inbounds i8, ptr %v66, i64 2
  %t7 = invoke ptr @"??0C@@QEAA@XZ"(ptr %t6)
          to label %L15 unwind label %L5
L15:
  %t8 = getelementptr inbounds i8, ptr %v66, i64 2
  %t9 = getelementptr inbounds i8, ptr %v66, i64 2
  %t10 = invoke ptr @"??0Arg@@QEAA@H@Z"(ptr %m1, i32 4)
          to label %L16 unwind label %L6
L16:
  %t11 = invoke ptr @"??0M@@QEAA@AEBUArg@@@Z"(ptr %t9, ptr %m1)
          to label %L17 unwind label %L7
L17:
  call void @"??1Arg@@QEAA@XZ"(ptr %m1)
  %t12 = getelementptr inbounds i8, ptr %v66, i64 2
  %t13 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 7, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v66, i64 8
  %t15 = invoke ptr @"??0N@@QEAA@XZ"(ptr %t14)
          to label %L18 unwind label %L8
L18:
  %t16 = getelementptr inbounds i8, ptr %v66, i64 8
  call void @"??1Arg@@QEAA@XZ"(ptr %m0)
  invoke void @"?ended@@YAXH@Z"(i32 0)
          to label %L19 unwind label %L10
L19:
  call void @"??1D@@QEAA@XZ"(ptr %v66)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L11] unwind to caller
L11:
  %cp11 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp11 to label %L2
L2:
  %t17 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t17
L3:
  %cl3 = cleanuppad within none []
  call void @"??1Arg@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  call void @"??1A@@QEAA@XZ"(ptr %v66) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  call void @"??1B@@QEAA@XZ"(ptr %t5) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  call void @"??1C@@QEAA@XZ"(ptr %t8) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L5
L7:
  %cl7 = cleanuppad within none []
  call void @"??1Arg@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl7) ]
  cleanupret from %cl7 unwind label %L6
L8:
  %cl8 = cleanuppad within none []
  call void @"??1M@@QEAA@XZ"(ptr %t12) [ "funclet"(token %cl8) ]
  cleanupret from %cl8 unwind label %L6
L9:
  %cl9 = cleanuppad within none []
  call void @"??1N@@QEAA@XZ"(ptr %t16) [ "funclet"(token %cl9) ]
  cleanupret from %cl9 unwind label %L8
L10:
  %cl10 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v66) [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind label %L1
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [20 x i8], align 4
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  store i32 0, ptr @"?log@@3HA", align 4
  %t0 = load i32, ptr %v68, align 4
  store i32 %t0, ptr @"?throw_at@@3HA", align 4
  %t1 = invoke ptr @"??0Arg@@QEAA@H@Z"(ptr %v70, i32 0)
          to label %L16 unwind label %L1
L16:
  %t2 = getelementptr inbounds i8, ptr %v71, i64 5
  %t3 = invoke ptr @"??0Arg@@QEAA@H@Z"(ptr %m0, i32 2)
          to label %L17 unwind label %L3
L17:
  %t4 = invoke ptr @"??0F@@QEAA@XZ"(ptr %v71)
          to label %L18 unwind label %L4
L18:
  %t5 = getelementptr inbounds i8, ptr %v71, i64 4
  %t6 = invoke ptr @"??0A@@QEAA@XZ"(ptr %t5)
          to label %L19 unwind label %L5
L19:
  %t7 = invoke ptr @"??0B@@QEAA@AEBUArg@@@Z"(ptr %t2, ptr %m0)
          to label %L20 unwind label %L6
L20:
  %t8 = getelementptr inbounds i8, ptr %v71, i64 5
  %t9 = getelementptr inbounds i8, ptr %v71, i64 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 2
  %t11 = invoke ptr @"??0C@@QEAA@XZ"(ptr %t10)
          to label %L21 unwind label %L7
L21:
  %t12 = getelementptr inbounds i8, ptr %t9, i64 2
  %t13 = getelementptr inbounds i8, ptr %t9, i64 2
  %t14 = invoke ptr @"??0Arg@@QEAA@H@Z"(ptr %m1, i32 4)
          to label %L22 unwind label %L8
L22:
  %t15 = invoke ptr @"??0M@@QEAA@AEBUArg@@@Z"(ptr %t13, ptr %m1)
          to label %L23 unwind label %L9
L23:
  call void @"??1Arg@@QEAA@XZ"(ptr %m1)
  %t16 = getelementptr inbounds i8, ptr %t9, i64 2
  %t17 = getelementptr inbounds i8, ptr %t9, i64 4
  store i32 7, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t9, i64 8
  %t19 = invoke ptr @"??0N@@QEAA@XZ"(ptr %t18)
          to label %L24 unwind label %L10
L24:
  %t20 = getelementptr inbounds i8, ptr %t9, i64 8
  %t21 = getelementptr inbounds i8, ptr %v71, i64 16
  %t22 = invoke ptr @"??0G@@QEAA@XZ"(ptr %t21)
          to label %L25 unwind label %L12
L25:
  %t23 = getelementptr inbounds i8, ptr %v71, i64 16
  call void @"??1Arg@@QEAA@XZ"(ptr %m0)
  invoke void @"?ended@@YAXH@Z"(i32 0)
          to label %L26 unwind label %L14
L26:
  %t24 = getelementptr inbounds i8, ptr %v71, i64 16
  call void @"??1G@@QEAA@XZ"(ptr %t24)
  %t25 = getelementptr inbounds i8, ptr %v71, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t25)
  call void @"??1F@@QEAA@XZ"(ptr %v71)
  call void @"??1Arg@@QEAA@XZ"(ptr %v70)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp15 to label %L2
L2:
  %t26 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t26
L3:
  %cl3 = cleanuppad within none []
  call void @"??1Arg@@QEAA@XZ"(ptr %v70) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  call void @"??1Arg@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  call void @"??1F@@QEAA@XZ"(ptr %v71) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L4
L6:
  %cl6 = cleanuppad within none []
  call void @"??1A@@QEAA@XZ"(ptr %t5) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L5
L7:
  %cl7 = cleanuppad within none []
  call void @"??1B@@QEAA@XZ"(ptr %t8) [ "funclet"(token %cl7) ]
  cleanupret from %cl7 unwind label %L6
L8:
  %cl8 = cleanuppad within none []
  call void @"??1C@@QEAA@XZ"(ptr %t12) [ "funclet"(token %cl8) ]
  cleanupret from %cl8 unwind label %L7
L9:
  %cl9 = cleanuppad within none []
  call void @"??1Arg@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl9) ]
  cleanupret from %cl9 unwind label %L8
L10:
  %cl10 = cleanuppad within none []
  call void @"??1M@@QEAA@XZ"(ptr %t16) [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind label %L8
L11:
  %cl11 = cleanuppad within none []
  call void @"??1N@@QEAA@XZ"(ptr %t20) [ "funclet"(token %cl11) ]
  cleanupret from %cl11 unwind label %L10
L12:
  %cl12 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %t9) [ "funclet"(token %cl12) ]
  cleanupret from %cl12 unwind label %L5
L13:
  %cl13 = cleanuppad within none []
  call void @"??1G@@QEAA@XZ"(ptr %t23) [ "funclet"(token %cl13) ]
  cleanupret from %cl13 unwind label %L12
L14:
  %cl14 = cleanuppad within none []
  %t27 = getelementptr inbounds i8, ptr %v71, i64 16
  call void @"??1G@@QEAA@XZ"(ptr %t27) [ "funclet"(token %cl14) ]
  %t28 = getelementptr inbounds i8, ptr %v71, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t28) [ "funclet"(token %cl14) ]
  call void @"??1F@@QEAA@XZ"(ptr %v71) [ "funclet"(token %cl14) ]
  cleanupret from %cl14 unwind label %L3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v74 = alloca i32, align 4
  store i32 0, ptr %v74, align 4
  %t0 = call i32 @"?one@@YAHH@Z"(i32 1)
  %t1 = icmp eq i32 %t0, 9
  %t2 = load i32, ptr %v74, align 4
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v74, align 4
  %t5 = call i32 @"?one@@YAHH@Z"(i32 2)
  %t6 = icmp eq i32 %t5, 19
  %t7 = load i32, ptr %v74, align 4
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v74, align 4
  %t10 = call i32 @"?one@@YAHH@Z"(i32 3)
  %t11 = icmp eq i32 %t10, 219
  %t12 = load i32, ptr %v74, align 4
  %t13 = zext i1 %t11 to i32
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v74, align 4
  %t15 = call i32 @"?one@@YAHH@Z"(i32 4)
  %t16 = icmp eq i32 %t15, 93219
  %t17 = load i32, ptr %v74, align 4
  %t18 = zext i1 %t16 to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v74, align 4
  %t20 = call i32 @"?one@@YAHH@Z"(i32 5)
  %t21 = icmp eq i32 %t20, 943219
  %t22 = load i32, ptr %v74, align 4
  %t23 = zext i1 %t21 to i32
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v74, align 4
  %t25 = call i32 @"?two@@YAHH@Z"(i32 7)
  %t26 = icmp eq i32 %t25, 96543217
  %t27 = load i32, ptr %v74, align 4
  %t28 = zext i1 %t26 to i32
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v74, align 4
  %t30 = load i32, ptr %v74, align 4
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBUArg@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?step@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@AEBUArg@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?step@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?step@@YAXH@Z"(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEBUArg@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?step@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M@@QEAA@AEBUArg@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Arg@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 9)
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

$"??1Arg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?step@@YAXH@Z"(i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 6)
          to label %L3 unwind label %L1
L3:
  br label %L2
L2:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"??1N@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 2
  call void @"??1M@@QEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 2
  call void @"??1C@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 1
  call void @"??1B@@QEAA@XZ"(ptr %t4)
  call void @"??1A@@QEAA@XZ"(ptr %t0)
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 1)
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

$"??1A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 2)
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

$"??1B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 3)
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

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1M@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 4)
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

$"??1M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1N@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 5)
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

$"??1N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?step@@YAXH@Z"(i32 6)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?step@@YAXH@Z"(i32 7)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 8)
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

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1F@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  invoke void @"?ended@@YAXH@Z"(i32 7)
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

$"??1F@@QEAA@XZ" = comdat any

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

