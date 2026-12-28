target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?g@@YAXH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 12, i1 false)
  store i32 4, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 6, ptr %t1, align 4
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v21, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v21, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L7, label %L8
L7:
  store ptr %v19, ptr %m0, align 8
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI2PEAH")
          to label %L17 unwind label %L5
L17:
  unreachable
L8:
  %t6 = load i32, ptr %v21, align 4
  %t7 = icmp eq i32 %t6, 1
  br i1 %t7, label %L9, label %L10
L9:
  store ptr @"?g@@YAXH@Z", ptr %m1, align 8
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI1P6AXH@Z")
          to label %L18 unwind label %L5
L18:
  unreachable
L10:
  %t8 = load i32, ptr %v21, align 4
  %t9 = icmp eq i32 %t8, 2
  br i1 %t9, label %L11, label %L12
L11:
  store ptr @"?f@S@@QEAAHD@Z", ptr %m2, align 8
  invoke void @_CxxThrowException(ptr %m2, ptr @"_TI1P8S@@EAAHD@Z")
          to label %L19 unwind label %L5
L19:
  unreachable
L12:
  store i32 0, ptr %m3, align 4
  invoke void @_CxxThrowException(ptr %m3, ptr @"_TI1PEQS@@H")
          to label %L20 unwind label %L5
L20:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L13, label %L14, label %L15, label %L16] unwind to caller
L13:
  %cp13 = catchpad within %cs5 [ptr @"??_R0PEAH@8", i32 0, ptr %v22]
  %t10 = load ptr, ptr %v22, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v20, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v20, align 4
  catchret from %cp13 to label %L6
L14:
  %cp14 = catchpad within %cs5 [ptr @"??_R0P6AXH@Z@8", i32 0, ptr null]
  %t17 = load i32, ptr %v20, align 4
  %t18 = add nsw i32 %t17, 10
  store i32 %t18, ptr %v20, align 4
  catchret from %cp14 to label %L6
L15:
  %cp15 = catchpad within %cs5 [ptr @"??_R0P8S@@EAAHD@Z@8", i32 0, ptr %v26]
  %t19 = load ptr, ptr %v26, align 8
  %t20 = call i32 %t19(ptr %v27, i8 97) [ "funclet"(token %cp15) ]
  %t21 = mul nsw i32 %t20, 100
  %t22 = load i32, ptr %v20, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v20, align 4
  catchret from %cp15 to label %L6
L16:
  %cp16 = catchpad within %cs5 [ptr @"??_R0PEQS@@H@8", i32 0, ptr null]
  %t24 = load i32, ptr %v20, align 4
  %t25 = add nsw i32 %t24, 1000
  store i32 %t25, ptr %v20, align 4
  catchret from %cp16 to label %L6
L6:
  br label %L3
L3:
  %t26 = load i32, ptr %v21, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v21, align 4
  br label %L1
L4:
  %t28 = load i32, ptr %v20, align 4
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"?f@S@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v14, align 1
  ret i32 3
}

$"?f@S@@QEAAHD@Z" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0PEAH@8" = comdat any

@"??_R0PEAH@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAH\00" }, comdat

$"_CT??_R0PEAH@88" = comdat any

@"_CT??_R0PEAH@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAH@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2PEAH" = comdat any

@"_CTA2PEAH" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAH@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2PEAH" = comdat any

@"_TI2PEAH" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2PEAH" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0P6AXH@Z@8" = comdat any

@"??_R0P6AXH@Z@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".P6AXH@Z\00" }, comdat

$"_CT??_R0P6AXH@Z@88" = comdat any

@"_CT??_R0P6AXH@Z@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0P6AXH@Z@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA1P6AXH@Z" = comdat any

@"_CTA1P6AXH@Z" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0P6AXH@Z@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1P6AXH@Z" = comdat any

@"_TI1P6AXH@Z" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1P6AXH@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0P8S@@EAAHD@Z@8" = comdat any

@"??_R0P8S@@EAAHD@Z@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".P8S@@EAAHD@Z\00" }, comdat

$"_CT??_R0P8S@@EAAHD@Z@88" = comdat any

@"_CT??_R0P8S@@EAAHD@Z@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0P8S@@EAAHD@Z@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA1P8S@@EAAHD@Z" = comdat any

@"_CTA1P8S@@EAAHD@Z" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0P8S@@EAAHD@Z@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1P8S@@EAAHD@Z" = comdat any

@"_TI1P8S@@EAAHD@Z" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1P8S@@EAAHD@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEQS@@H@8" = comdat any

@"??_R0PEQS@@H@8" = linkonce_odr global { ptr, ptr, [9 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [9 x i8] c".PEQS@@H\00" }, comdat

$"_CT??_R0PEQS@@H@84" = comdat any

@"_CT??_R0PEQS@@H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEQS@@H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1PEQS@@H" = comdat any

@"_CTA1PEQS@@H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEQS@@H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1PEQS@@H" = comdat any

@"_TI1PEQS@@H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1PEQS@@H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

