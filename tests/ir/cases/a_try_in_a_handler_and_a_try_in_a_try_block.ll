target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?maybe@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUBad@@")
  unreachable
L2:
  %t3 = load i32, ptr %v14, align 4
  ret i32 %t3
}

define dso_local i32 @"?in_handler@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %m1 = alloca [64 x i8], align 32
  %v16 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store i32 %a0, ptr %v16, align 4
  store i32 0, ptr %v18, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t0)
          to label %L3 unwind label %L1
L3:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L4] unwind to caller
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0?AUBad@@@8", i32 8, ptr null]
  %t2 = load i32, ptr %v16, align 4
  %t3 = icmp slt i32 %t2, 0
  br i1 %t3, label %L5, label %L6
L5:
  %t4 = sub nsw i32 0, 1
  store i32 %t4, ptr %m1
  catchret from %cp4 to label %L14
L14:
  %t18 = load i32, ptr %m1
  ret i32 %t18
L6:
  %t5 = load i32, ptr %v16, align 4
  %t6 = sub nsw i32 %t5, 1
  %t7 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t6) [ "funclet"(token %cp4) ]
          to label %L9 unwind label %L7
L9:
  br label %L8
L7:
  %cs7 = catchswitch within %cp4 [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs7 [ptr @"??_R0?AUBad@@@8", i32 8, ptr %v20]
  %t8 = load ptr, ptr %v20, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v18, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v18, align 4
  %t12 = load i32, ptr %v18, align 4
  %t13 = icmp sgt i32 %t12, 1000
  br i1 %t13, label %L11, label %L12
L11:
  %t14 = load i32, ptr %v18, align 4
  store i32 %t14, ptr %m0
  catchret from %cp10 to label %L13
L13:
  %t15 = load i32, ptr %m0
  store i32 %t15, ptr %m1
  catchret from %cp4 to label %L15
L15:
  %t19 = load i32, ptr %m1
  ret i32 %t19
L12:
  catchret from %cp10 to label %L8
L8:
  %t16 = load i32, ptr %v18, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v18, align 4
  catchret from %cp4 to label %L2
L2:
  %t20 = load i32, ptr %v18, align 4
  ret i32 %t20
}

define dso_local i32 @"?in_body@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %m1 = alloca [64 x i8], align 32
  %v21 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t0)
          to label %L5 unwind label %L3
L5:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L6] unwind label %L1
L6:
  %cp6 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr null]
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t3) [ "funclet"(token %cp6) ]
          to label %L8 unwind label %L1
L8:
  store i32 2, ptr %m0
  catchret from %cp6 to label %L7
L7:
  %t5 = load i32, ptr %m0
  ret i32 %t5
L4:
  %t6 = load i32, ptr %v21, align 4
  %t7 = add nsw i32 %t6, 2
  %t8 = invoke i32 @"?maybe@@YAHH@Z"(i32 %t7)
          to label %L9 unwind label %L1
L9:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs1 [ptr null, i32 64, ptr null]
  store i32 1, ptr %m1
  catchret from %cp10 to label %L11
L11:
  %t9 = load i32, ptr %m1
  ret i32 %t9
L2:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?in_handler@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?in_handler@@YAHH@Z"(i32 200)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?in_body@@YAHH@Z"(i32 3)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?in_body@@YAHH@Z"(i32 500)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUBad@@@8" = comdat any

@"??_R0?AUBad@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AUBad@@\00" }, comdat

$"_CT??_R0?AUBad@@@84" = comdat any

@"_CT??_R0?AUBad@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBad@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AUBad@@" = comdat any

@"_CTA1?AUBad@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUBad@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUBad@@" = comdat any

@"_TI1?AUBad@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUBad@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

