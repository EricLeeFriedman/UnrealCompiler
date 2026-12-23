target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?caught@@YAH_NH@Z"(i1 zeroext true, i32 0)
  %t1 = call i32 @"?caught@@YAH_NH@Z"(i1 zeroext true, i32 30)
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?caught@@YAH_NH@Z"(i1 zeroext false, i32 0)
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?caught@@YAH_NH@Z"(i1 zeroext false, i32 15)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?caught@@YAH_NH@Z"(i1 zeroext false, i32 30)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal i32 @"?caught@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v15 = alloca i8, align 1
  %v16 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v15, align 1
  store i32 %a1, ptr %v16, align 4
  %t1 = load i8, ptr %v15, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v16, align 4
  %t4 = invoke i32 @"?checked@@YAH_NH@Z"(i1 zeroext %t2, i32 %t3)
          to label %L5 unwind label %L1
L5:
  ret i32 %t4
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v18]
  %t5 = load i32, ptr %v18, align 4
  %t6 = mul nsw i32 %t5, 1000
  store i32 %t6, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t7 = load i32, ptr %m0
  ret i32 %t7
L2:
  unreachable
}

define internal i32 @"?checked@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v11 = alloca i8, align 1
  %v12 = alloca i32, align 4
  %v14 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v11, align 1
  store i32 %a1, ptr %v12, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = icmp slt i32 %t1, 10
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i8, ptr %v11, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L3, label %L4
L3:
  br label %L5
L4:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L6:
  br label %L5
L5:
  %t5 = phi i1 [ true, %L3 ], [ poison, %L6 ]
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L5 ]
  br i1 %t6, label %L7, label %L8
L7:
  %t7 = load i32, ptr %v12, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v12, align 4
  br label %L8
L8:
  %t9 = load i32, ptr %v12, align 4
  %t10 = icmp sgt i32 %t9, 20
  br i1 %t10, label %L10, label %L9
L9:
  %t11 = load i8, ptr %v11, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L11, label %L12
L11:
  br label %L13
L12:
  store i32 2, ptr %m1, align 4
  call void @_CxxThrowException(ptr %m1, ptr @"_TI1H")
  unreachable
L14:
  br label %L13
L13:
  %t13 = phi i1 [ true, %L11 ], [ poison, %L14 ]
  br label %L10
L10:
  %t14 = phi i1 [ true, %L8 ], [ %t13, %L13 ]
  br i1 %t14, label %L15, label %L16
L15:
  %t15 = load i32, ptr %v12, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v12, align 4
  br label %L16
L16:
  %t17 = load i8, ptr %v11, align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L17, label %L18
L17:
  %t19 = load i32, ptr %v12, align 4
  %t20 = icmp sgt i32 %t19, 0
  br label %L19
L18:
  store i32 3, ptr %m2, align 4
  call void @_CxxThrowException(ptr %m2, ptr @"_TI1H")
  unreachable
L20:
  br label %L19
L19:
  %t21 = phi i1 [ %t20, %L17 ], [ poison, %L20 ]
  %t22 = zext i1 %t21 to i8
  store i8 %t22, ptr %v14, align 1
  %t23 = load i32, ptr %v12, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load i8, ptr %v14, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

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

