target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?maybe@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"??_7Error@@6B@", ptr %m0, align 8
  store ptr @"??_7Bad@@6B@", ptr %m0, align 8
  call void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUBad@@")
  unreachable
L2:
  %t2 = load i32, ptr %v18, align 4
  ret i32 %t2
}

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define dso_local i32 @"?text@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @.str.0, ptr %m0, align 8
  call void @_CxxThrowException(ptr %m0, ptr @"_TIC2PEAD")
  unreachable
L2:
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

define dso_local zeroext i1 @"?anything@@YA_NH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t0)
          to label %L7 unwind label %L1
L7:
  %t2 = load i32, ptr %v24, align 4
  %t3 = icmp sgt i32 %t2, 3
  br i1 %t3, label %L3, label %L4
L3:
  ret i1 true
L4:
  %t4 = load i32, ptr %v24, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t5)
          to label %L8 unwind label %L1
L8:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  store i1 false, ptr %m0
  catchret from %cp5 to label %L6
L6:
  %t7 = load i1, ptr %m0
  ret i1 %t7
L2:
  ret i1 true
}

define dso_local i32 @"?typed@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %m1 = alloca [64 x i8], align 32
  %m2 = alloca [64 x i8], align 32
  %v26 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t0)
          to label %L11 unwind label %L1
L11:
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L3, label %L4
L3:
  %t3 = load i32, ptr %v26, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = invoke i32 @"?number@@YAHH@Z"(i32 %t4)
          to label %L12 unwind label %L1
L12:
  %t6 = icmp ne i32 %t5, 0
  br label %L4
L4:
  %t7 = phi i1 [ false, %L11 ], [ %t6, %L12 ]
  %t8 = zext i1 %t7 to i32
  ret i32 %t8
L1:
  %cs1 = catchswitch within none [label %L5, label %L6, label %L7] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"??_R0?AUError@@@8", i32 8, ptr %v28]
  %t9 = load ptr, ptr %v28, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 1
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %t9) [ "funclet"(token %cp5) ]
  %t14 = sub nsw i32 0, %t13
  store i32 %t14, ptr %m0
  catchret from %cp5 to label %L8
L8:
  %t15 = load i32, ptr %m0
  ret i32 %t15
L6:
  %cp6 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v29]
  %t16 = load i32, ptr %v29, align 4
  store i32 %t16, ptr %m1
  catchret from %cp6 to label %L9
L9:
  %t17 = load i32, ptr %m1
  ret i32 %t17
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0PEAD@8", i32 1, ptr %v30]
  %t18 = load ptr, ptr %v30, align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  store i32 %t22, ptr %m2
  catchret from %cp7 to label %L10
L10:
  %t23 = load i32, ptr %m2
  ret i32 %t23
L2:
  unreachable
}

define dso_local i32 @"?looped@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %v31 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 0, ptr %v33, align 4
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v34, align 4
  %t4 = mul nsw i32 %t3, 60
  %t5 = invoke i32 @"?text@@YAHH@Z"(i32 %t4)
          to label %L10 unwind label %L5
L10:
  %t6 = load i32, ptr %v33, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v33, align 4
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0PEAD@8", i32 1, ptr null]
  %t8 = load i32, ptr %v34, align 4
  %t9 = icmp sgt i32 %t8, 4
  br i1 %t9, label %L8, label %L9
L8:
  catchret from %cp7 to label %L4
L9:
  catchret from %cp7 to label %L3
L6:
  %t10 = load i32, ptr %v33, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v33, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v34, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v34, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v33, align 4
  ret i32 %t14
}

define dso_local void @"?again@@YAXH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = invoke i32 @"?number@@YAHH@Z"(i32 %t0)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  call void @_CxxThrowException(ptr null, ptr null) [ "funclet"(token %cp3) ]
  unreachable
L2:
  ret void
}

define dso_local i32 @"?caught_here@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [64 x i8], align 32
  %v38 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp sgt i32 %t0, 1
  br i1 %t1, label %L3, label %L4
L3:
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"??_7Error@@6B@", ptr %m0, align 8
  store ptr @"??_7Bad@@6B@", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUBad@@")
          to label %L7 unwind label %L1
L7:
  unreachable
L4:
  ret i32 1
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"??_R0?AUError@@@8", i32 8, ptr %v40]
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2) [ "funclet"(token %cp5) ]
  store i32 %t6, ptr %m1
  catchret from %cp5 to label %L6
L6:
  %t7 = load i32, ptr %m1
  ret i32 %t7
L2:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?again@@YAXH@Z"(i32 2)
  %t0 = call zeroext i1 @"?anything@@YA_NH@Z"(i32 2)
  %t1 = call i32 @"?typed@@YAHH@Z"(i32 3)
  %t2 = zext i1 %t0 to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = call i32 @"?looped@@YAHH@Z"(i32 3)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?caught_here@@YAHH@Z"(i32 0)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?caught_here@@YAHH@Z"(i32 5)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??1Error@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Error@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Error@@UEAA@XZ" = comdat any

@"??_7Error@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GError@@UEAAPEAXI@Z", ptr @"?code@Error@@UEBAHXZ"], comdat, align 8

$"??_7Error@@6B@" = comdat any

@"??_7Bad@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBad@@UEAAPEAXI@Z", ptr @"?code@Bad@@UEBAHXZ"], comdat, align 8

$"??_7Bad@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GError@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Error@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GError@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBad@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Error@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBad@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?code@Error@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?code@Error@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?code@Bad@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?code@Bad@@UEBAHXZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"no\00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

define linkonce_odr dso_local ptr @"??0Bad@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Error@@6B@", ptr %this, align 8
  store ptr @"??_7Bad@@6B@", ptr %this, align 8
  store ptr @"??_7Bad@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Bad@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Bad@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Bad@@6B@", ptr %this, align 8
  call void @"??1Error@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Bad@@UEAA@XZ" = comdat any

$"??_R0?AUBad@@@8" = comdat any

@"??_R0?AUBad@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AUBad@@\00" }, comdat

$"_CT??_R0?AUBad@@@8??0Bad@@QEAA@AEBU0@@Z8" = comdat any

@"_CT??_R0?AUBad@@@8??0Bad@@QEAA@AEBU0@@Z8" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBad@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Bad@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0Error@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Error@@6B@", ptr %this, align 8
  store ptr @"??_7Error@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Error@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUError@@@8" = comdat any

@"??_R0?AUError@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUError@@\00" }, comdat

$"_CT??_R0?AUError@@@8??0Error@@QEAA@AEBU0@@Z8" = comdat any

@"_CT??_R0?AUError@@@8??0Error@@QEAA@AEBU0@@Z8" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUError@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Error@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA2?AUBad@@" = comdat any

@"_CTA2?AUBad@@" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUBad@@@8??0Bad@@QEAA@AEBU0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUError@@@8??0Error@@QEAA@AEBU0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2?AUBad@@" = comdat any

@"_TI2?AUBad@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1Bad@@UEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2?AUBad@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEAD@8" = comdat any

@"??_R0PEAD@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAD\00" }, comdat

$"_CT??_R0PEAD@88" = comdat any

@"_CT??_R0PEAD@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAD@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2PEAD" = comdat any

@"_CTA2PEAD" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAD@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TIC2PEAD" = comdat any

@"_TIC2PEAD" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2PEAD" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

