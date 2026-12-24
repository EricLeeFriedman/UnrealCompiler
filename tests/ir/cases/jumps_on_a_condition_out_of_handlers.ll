target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?may@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v11, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v13 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca double, align 8
  store i32 %a0, ptr %v13, align 4
  store i32 0, ptr %v15, align 4
  br label %L1
L1:
  br label %L2
L2:
  %t0 = load i32, ptr %v13, align 4
  store i32 %t0, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L14 unwind label %L5
L14:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v16]
  store double 0x4000000000000000, ptr %m1, align 8
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI1N") [ "funclet"(token %cp7) ]
          to label %L15 unwind label %L8
L15:
  unreachable
L8:
  %cs8 = catchswitch within %cp7 [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0N@8", i32 0, ptr null]
  %t1 = load i32, ptr %v16, align 4
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr %v15, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = sub nsw i32 %t4, 3
  %t6 = icmp eq i32 %t1, %t5
  br i1 %t6, label %L11, label %L12
L11:
  catchret from %cp10 to label %L13
L13:
  catchret from %cp7 to label %L4
L12:
  %t7 = load i32, ptr %v15, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v15, align 4
  catchret from %cp10 to label %L9
L9:
  catchret from %cp7 to label %L6
L6:
  br label %L3
L3:
  br label %L1
L4:
  %t9 = load i32, ptr %v15, align 4
  ret i32 %t9
}

define dso_local i32 @"?switches@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v18 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp slt i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v21, align 4
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t2, %t3
  invoke void @"?may@@YAXH@Z"(i32 %t4)
          to label %L27 unwind label %L5
L27:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v22]
  %t5 = load i32, ptr %v22, align 4
  switch i32 %t5, label %L15 [
    i32 1, label %L9
    i32 2, label %L10
    i32 3, label %L11
    i32 4, label %L12
    i32 5, label %L13
    i32 6, label %L14
  ]
L9:
  catchret from %cp7 to label %L3
L10:
  catchret from %cp7 to label %L16
L11:
  br label %L12
L12:
  %t6 = load i32, ptr %v20, align 4
  store i32 %t6, ptr %m0
  catchret from %cp7 to label %L24
L24:
  %t18 = load i32, ptr %m0
  ret i32 %t18
L13:
  %t7 = load i32, ptr %v20, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v20, align 4
  br label %L8
L14:
  catchret from %cp7 to label %L16
L15:
  %t9 = load i32, ptr %v20, align 4
  %t10 = add nsw i32 %t9, 2
  store i32 %t10, ptr %v20, align 4
  br label %L8
L8:
  %t11 = load i32, ptr %v22, align 4
  invoke void @"?may@@YAXH@Z"(i32 %t11) [ "funclet"(token %cp7) ]
          to label %L28 unwind label %L17
L28:
  br label %L18
L17:
  %cs17 = catchswitch within %cp7 [label %L19] unwind to caller
L19:
  %cp19 = catchpad within %cs17 [ptr null, i32 64, ptr null]
  %t12 = load i32, ptr %v22, align 4
  %t13 = icmp eq i32 %t12, 7
  br i1 %t13, label %L20, label %L21
L20:
  catchret from %cp19 to label %L25
L25:
  catchret from %cp7 to label %L16
L21:
  %t14 = load i32, ptr %v22, align 4
  %t15 = icmp eq i32 %t14, 8
  br i1 %t15, label %L22, label %L23
L22:
  catchret from %cp19 to label %L26
L26:
  catchret from %cp7 to label %L3
L23:
  %t16 = load i32, ptr %v20, align 4
  %t17 = add nsw i32 %t16, 4
  store i32 %t17, ptr %v20, align 4
  catchret from %cp19 to label %L18
L18:
  catchret from %cp7 to label %L6
L6:
  %t19 = load i32, ptr %v20, align 4
  %t20 = add nsw i32 %t19, 8
  store i32 %t20, ptr %v20, align 4
  br label %L3
L3:
  %t21 = load i32, ptr %v21, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v21, align 4
  br label %L1
L4:
  br label %L16
L16:
  %t23 = load i32, ptr %v20, align 4
  ret i32 %t23
}

define dso_local i32 @"?three@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %m1 = alloca [64 x i8], align 32
  %m2 = alloca [64 x i8], align 32
  %v23 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  br label %L2
L2:
  invoke void @"?may@@YAXH@Z"(i32 1)
          to label %L29 unwind label %L5
L29:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr null, i32 64, ptr null]
  invoke void @"?may@@YAXH@Z"(i32 2) [ "funclet"(token %cp7) ]
          to label %L30 unwind label %L8
L30:
  br label %L9
L8:
  %cs8 = catchswitch within %cp7 [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr null, i32 64, ptr null]
  invoke void @"?may@@YAXH@Z"(i32 3) [ "funclet"(token %cp10) ]
          to label %L31 unwind label %L11
L31:
  br label %L12
L11:
  %cs11 = catchswitch within %cp10 [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs11 [ptr null, i32 64, ptr null]
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L14, label %L15
L14:
  catchret from %cp13 to label %L23
L23:
  catchret from %cp10 to label %L26
L26:
  catchret from %cp7 to label %L4
L15:
  %t4 = load i32, ptr %v25, align 4
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L17, label %L16
L16:
  %t6 = load i32, ptr %v23, align 4
  %t7 = icmp eq i32 %t6, 9
  br label %L17
L17:
  %t8 = phi i1 [ true, %L15 ], [ %t7, %L16 ]
  br i1 %t8, label %L18, label %L19
L18:
  catchret from %cp13 to label %L24
L24:
  catchret from %cp10 to label %L27
L27:
  catchret from %cp7 to label %L3
L19:
  %t9 = load i32, ptr %v23, align 4
  %t10 = icmp eq i32 %t9, 8
  br i1 %t10, label %L20, label %L21
L20:
  store i32 3, ptr %m0
  catchret from %cp13 to label %L22
L22:
  %t13 = load i32, ptr %m0
  store i32 %t13, ptr %m1
  catchret from %cp10 to label %L25
L25:
  %t16 = load i32, ptr %m1
  store i32 %t16, ptr %m2
  catchret from %cp7 to label %L28
L28:
  %t17 = load i32, ptr %m2
  ret i32 %t17
L21:
  %t11 = load i32, ptr %v25, align 4
  %t12 = add nsw i32 %t11, 3
  store i32 %t12, ptr %v25, align 4
  catchret from %cp13 to label %L12
L12:
  %t14 = load i32, ptr %v25, align 4
  %t15 = add nsw i32 %t14, 5
  store i32 %t15, ptr %v25, align 4
  catchret from %cp10 to label %L9
L9:
  catchret from %cp7 to label %L6
L6:
  %t18 = load i32, ptr %v25, align 4
  %t19 = add nsw i32 %t18, 7
  store i32 %t19, ptr %v25, align 4
  br label %L3
L3:
  br label %L1
L4:
  %t20 = load i32, ptr %v25, align 4
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %t0 = call i32 @"?nested@@YAHH@Z"(i32 5)
  store i32 %t0, ptr %v27, align 4
  %t1 = sub nsw i32 0, 8
  store i32 %t1, ptr %v28, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v28, align 4
  %t3 = icmp slt i32 %t2, 9
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v27, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = load i32, ptr %v28, align 4
  %t7 = call i32 @"?switches@@YAHH@Z"(i32 %t6)
  %t8 = add nsw i32 %t5, %t7
  %t9 = srem i32 %t8, 100003
  store i32 %t9, ptr %v27, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v28, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v28, align 4
  br label %L1
L4:
  %t12 = load i32, ptr %v27, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = call i32 @"?three@@YAHH@Z"(i32 4)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?three@@YAHH@Z"(i32 8)
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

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

$"??_R0N@8" = comdat any

@"??_R0N@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".N\00" }, comdat

$"_CT??_R0N@88" = comdat any

@"_CT??_R0N@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0N@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA1N" = comdat any

@"_CTA1N" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0N@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1N" = comdat any

@"_TI1N" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1N" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

