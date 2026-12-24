target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?thr@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  store i32 3, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AW4En@@")
  unreachable
L2:
  store i32 4, ptr %m1, align 4
  call void @_CxxThrowException(ptr %m1, ptr @"_TI1?AW4U@@")
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 0, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v19, align 4
  invoke void @"?thr@@YAXH@Z"(i32 %t2)
          to label %L9 unwind label %L5
L9:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7, label %L8] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0?AW4En@@@8", i32 0, ptr %v20]
  %t3 = load i32, ptr %v20, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v18, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v18, align 4
  catchret from %cp7 to label %L6
L8:
  %cp8 = catchpad within %cs5 [ptr @"??_R0?AW4U@@@8", i32 0, ptr %v21]
  %t7 = load i32, ptr %v21, align 4
  %t8 = load i32, ptr %v18, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v18, align 4
  catchret from %cp8 to label %L6
L6:
  br label %L3
L3:
  %t10 = load i32, ptr %v19, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v19, align 4
  br label %L1
L4:
  %t12 = load i32, ptr %v18, align 4
  ret i32 %t12
}

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AW4En@@@8" = comdat any

@"??_R0?AW4En@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AW4En@@\00" }, comdat

$"_CT??_R0?AW4En@@@84" = comdat any

@"_CT??_R0?AW4En@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AW4En@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AW4En@@" = comdat any

@"_CTA1?AW4En@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AW4En@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AW4En@@" = comdat any

@"_TI1?AW4En@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AW4En@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AW4U@@@8" = comdat any

@"??_R0?AW4U@@@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".?AW4U@@\00" }, comdat

$"_CT??_R0?AW4U@@@84" = comdat any

@"_CT??_R0?AW4U@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AW4U@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AW4U@@" = comdat any

@"_CTA1?AW4U@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AW4U@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AW4U@@" = comdat any

@"_TI1?AW4U@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AW4U@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

