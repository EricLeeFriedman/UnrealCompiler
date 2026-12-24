target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store i32 0, ptr %v14, align 4
  store ptr @"?f1@@YAHH@Z", ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1P6AHH@Z")
          to label %L12 unwind label %L1
L12:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3, label %L4, label %L5, label %L6] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAX@8", i32 0, ptr null]
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v14, align 4
  catchret from %cp3 to label %L2
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0PEAX@8", i32 1, ptr null]
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v14, align 4
  catchret from %cp4 to label %L2
L5:
  %cp5 = catchpad within %cs1 [ptr @"??_R0P6AHH@Z@8", i32 8, ptr null]
  %t4 = load i32, ptr %v14, align 4
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v14, align 4
  catchret from %cp5 to label %L2
L6:
  %cp6 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  %t6 = load i32, ptr %v14, align 4
  %t7 = add nsw i32 %t6, 8
  store i32 %t7, ptr %v14, align 4
  catchret from %cp6 to label %L2
L2:
  store ptr @.str.0, ptr %m1, align 8
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TIC2PEAD")
          to label %L13 unwind label %L7
L13:
  unreachable
L7:
  %cs7 = catchswitch within none [label %L9, label %L10, label %L11] unwind to caller
L9:
  %cp9 = catchpad within %cs7 [ptr @"??_R0PEAD@8", i32 0, ptr null]
  %t8 = load i32, ptr %v14, align 4
  %t9 = add nsw i32 %t8, 16
  store i32 %t9, ptr %v14, align 4
  catchret from %cp9 to label %L8
L10:
  %cp10 = catchpad within %cs7 [ptr @"??_R0PEAD@8", i32 8, ptr null]
  %t10 = load i32, ptr %v14, align 4
  %t11 = add nsw i32 %t10, 32
  store i32 %t11, ptr %v14, align 4
  catchret from %cp10 to label %L8
L11:
  %cp11 = catchpad within %cs7 [ptr @"??_R0PEAD@8", i32 1, ptr %v21]
  %t12 = load ptr, ptr %v21, align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = sext i8 97 to i32
  %t18 = icmp eq i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 64, %t19
  %t21 = load i32, ptr %v14, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v14, align 4
  catchret from %cp11 to label %L8
L8:
  %t23 = load i32, ptr %v14, align 4
  ret i32 %t23
}

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0P6AHH@Z@8" = comdat any

@"??_R0P6AHH@Z@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".P6AHH@Z\00" }, comdat

$"_CT??_R0P6AHH@Z@88" = comdat any

@"_CT??_R0P6AHH@Z@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0P6AHH@Z@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA1P6AHH@Z" = comdat any

@"_CTA1P6AHH@Z" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0P6AHH@Z@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1P6AHH@Z" = comdat any

@"_TI1P6AHH@Z" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1P6AHH@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"??_R0PEAD@8" = comdat any

@"??_R0PEAD@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAD\00" }, comdat

$"_CT??_R0PEAD@88" = comdat any

@"_CT??_R0PEAD@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAD@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2PEAD" = comdat any

@"_CTA2PEAD" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAD@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TIC2PEAD" = comdat any

@"_TIC2PEAD" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2PEAD" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

