target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

@"?bang@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [12 x i8], align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp slt i32 %t0, 5
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr @"?bang@@3HA", align 4
  %t3 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v36, i32 1)
          to label %L18 unwind label %L5
L18:
  %t4 = getelementptr inbounds i8, ptr %v36, i64 4
  %t5 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t4, i32 2)
          to label %L19 unwind label %L5
L19:
  invoke void @"??1Quiet@@QEAA@XZ"(ptr %v36)
          to label %L20 unwind label %L5
L20:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v37]
  %t6 = load i32, ptr %v37, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr @"?seen@@3HA", align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr @"?seen@@3HA", align 4
  catchret from %cp7 to label %L6
L6:
  store i32 0, ptr %v38, align 4
  br label %L8
L8:
  %t10 = load i32, ptr %v38, align 4
  %t11 = icmp slt i32 %t10, 3
  br i1 %t11, label %L9, label %L11
L9:
  %t12 = load i32, ptr %v38, align 4
  %t13 = icmp eq i32 %t12, 1
  br i1 %t13, label %L14, label %L15
L14:
  br label %L16
L15:
  %t14 = load i32, ptr %v35, align 4
  br label %L16
L16:
  %t15 = phi i32 [ 0, %L14 ], [ %t14, %L15 ]
  store i32 %t15, ptr @"?bang@@3HA", align 4
  %t16 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v39, i32 1)
          to label %L21 unwind label %L12
L21:
  %t17 = getelementptr inbounds i8, ptr %v39, i64 4
  %t18 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t17, i32 3)
          to label %L22 unwind label %L12
L22:
  %t19 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 0, ptr %t19, align 4
  %t20 = load i32, ptr %v38, align 4
  %t21 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 %t20, ptr %t21, align 4
  invoke void @"??1Goes@@QEAA@XZ"(ptr %v39)
          to label %L23 unwind label %L12
L23:
  br label %L13
L12:
  %cs12 = catchswitch within none [label %L17] unwind to caller
L17:
  %cp17 = catchpad within %cs12 [ptr @"??_R0H@8", i32 0, ptr %v40]
  %t22 = load i32, ptr %v40, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = load i32, ptr @"?seen@@3HA", align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr @"?seen@@3HA", align 4
  catchret from %cp17 to label %L13
L13:
  br label %L10
L10:
  %t26 = load i32, ptr %v38, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v38, align 4
  br label %L8
L11:
  br label %L3
L3:
  %t28 = load i32, ptr %v35, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v35, align 4
  br label %L1
L4:
  %t30 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Quiet@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?bang@@3HA", align 4
  %t1 = icmp eq i32 %t0, 4
  br i1 %t1, label %L4, label %L5
L4:
  store i32 4, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L8 unwind label %L2
L8:
  unreachable
L5:
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  invoke void @"??1D@@QEAA@XZ"(ptr %t3)
          to label %L9 unwind label %L2
L9:
  invoke void @"??1D@@QEAA@XZ"(ptr %t2)
          to label %L10 unwind label %L2
L10:
  br label %L3
L2:
  %cs2 = catchswitch within none [label %L6] unwind to caller
L6:
  %cp6 = catchpad within %cs2 [ptr @"??_R0H@8", i32 0, ptr %v26]
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr @"?seen@@3HA", align 4
  catchret from %cp6 to label %L7
L7:
  ret void
L3:
  ret void
}

$"??1Quiet@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Goes@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v32, i32 2)
          to label %L12 unwind label %L2
L12:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L4, label %L5
L4:
  store i32 7, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L13 unwind label %L2
L13:
  unreachable
L5:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 2
  br i1 %t8, label %L6, label %L7
L6:
  invoke void @"??1D@@QEAA@XZ"(ptr %v32)
          to label %L14 unwind label %L2
L14:
  br label %L1
L7:
  invoke void @"??1D@@QEAA@XZ"(ptr %v32)
          to label %L15 unwind label %L2
L15:
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  invoke void @"??1D@@QEAA@XZ"(ptr %t10)
          to label %L16 unwind label %L2
L16:
  invoke void @"??1D@@QEAA@XZ"(ptr %t9)
          to label %L17 unwind label %L2
L17:
  br label %L3
L2:
  %cs2 = catchswitch within none [label %L8] unwind to caller
L8:
  %cp8 = catchpad within %cs2 [ptr @"??_R0H@8", i32 0, ptr %v33]
  %t11 = load i32, ptr @"?seen@@3HA", align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = load i32, ptr %v33, align 4
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr @"?seen@@3HA", align 4
  %t15 = load i32, ptr %v33, align 4
  %t16 = icmp eq i32 %t15, 7
  br i1 %t16, label %L9, label %L10
L9:
  catchret from %cp8 to label %L11
L11:
  ret void
L10:
  call void @_CxxThrowException(ptr null, ptr null) [ "funclet"(token %cp8) ]
  unreachable
L3:
  ret void
}

$"??1Goes@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr @"?bang@@3HA", align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L3:
  br label %L1
L1:
  %t11 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

