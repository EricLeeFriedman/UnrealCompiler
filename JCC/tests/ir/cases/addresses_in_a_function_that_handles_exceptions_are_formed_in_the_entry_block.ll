target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca [8 x i8], align 4
  %v26 = alloca i32, align 4
  %e0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 0, ptr %v23, align 4
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v24, align 4
  %t3 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v25, i32 %t2)
          to label %L16 unwind label %L5
L16:
  %t4 = getelementptr inbounds i8, ptr %v25, i64 4
  %t5 = load i32, ptr %v24, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %t4, i32 %t6)
          to label %L17 unwind label %L7
L17:
  %t8 = getelementptr inbounds i8, ptr %v25, i64 4
  %t9 = load i32, ptr %v24, align 4
  %t10 = and i32 %t9, 1
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L12, label %L13
L12:
  %t12 = getelementptr inbounds i8, ptr %v25, i64 4
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L18 unwind label %L10
L18:
  unreachable
L13:
  %t14 = load i32, ptr %v25, align 4
  %t15 = load i32, ptr %v23, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v23, align 4
  br label %L11
L10:
  %cs10 = catchswitch within none [label %L14] unwind label %L9
L14:
  %cp14 = catchpad within %cs10 [ptr @"??_R0H@8", i32 0, ptr %v26]
  %t17 = load i32, ptr %v26, align 4
  %t18 = mul nsw i32 %t17, 10
  %t20 = load i32, ptr %e0, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t18, %t21
  %t23 = load i32, ptr %v23, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v23, align 4
  catchret from %cp14 to label %L11
L11:
  %t25 = getelementptr inbounds i8, ptr %v25, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t25)
  call void @"??1L@@QEAA@XZ"(ptr %v25)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs5 [ptr null, i32 64, ptr null]
  %t26 = sub nsw i32 0, 1
  store i32 %t26, ptr %v23, align 4
  catchret from %cp15 to label %L6
L6:
  br label %L3
L3:
  %t27 = load i32, ptr %v24, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v24, align 4
  br label %L1
L4:
  %t29 = load i32, ptr %v23, align 4
  %t30 = mul nsw i32 %t29, 16
  %t31 = load i32, ptr @"?alive@@3HA", align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
L7:
  %cl7 = cleanuppad within none []
  call void @"??1L@@QEAA@XZ"(ptr %v25) [ "funclet"(token %cl7) ]
  cleanupret from %cl7 unwind label %L5
L9:
  %cl9 = cleanuppad within none []
  call void @"??1L@@QEAA@XZ"(ptr %e0) [ "funclet"(token %cl9) ]
  call void @"??1L@@QEAA@XZ"(ptr %v25) [ "funclet"(token %cl9) ]
  cleanupret from %cl9 unwind label %L5
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?alive@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?alive@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

