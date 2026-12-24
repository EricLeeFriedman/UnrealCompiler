target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v23 = alloca [2 x [4 x i8]], align 4
  %v24 = alloca [2 x [4 x i8]], align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca [2 x [2 x [4 x i8]]], align 4
  %v29 = alloca [2 x [2 x [4 x i8]]], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store i32 0, ptr @"?fail@D@@2HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr @"?fail@D@@2HA", align 4
  %t1 = icmp sle i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?copies@D@@2HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  %t2 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v23, i32 1)
          to label %L8 unwind label %L5
L8:
  %t3 = getelementptr inbounds i8, ptr %v23, i64 4
  %t4 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 2)
          to label %L9 unwind label %L5
L9:
  %t5 = invoke ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v24, ptr %v23)
          to label %L10 unwind label %L5
L10:
  %t6 = getelementptr inbounds i8, ptr %v24, i64 4
  %t7 = getelementptr inbounds i8, ptr %v23, i64 4
  %t8 = invoke ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
          to label %L11 unwind label %L5
L11:
  store ptr %v24, ptr %v25, align 8
  %t9 = getelementptr inbounds i8, ptr %v24, i64 4
  store ptr %t9, ptr %v26, align 8
  %t10 = load ptr, ptr %v25, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %v26, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr @"?seen@D@@2HA", align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr @"?seen@D@@2HA", align 4
  %t17 = getelementptr inbounds i8, ptr %v24, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t17)
  call void @"??1D@@QEAA@XZ"(ptr %v24)
  %t18 = getelementptr inbounds i8, ptr %v23, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t18)
  call void @"??1D@@QEAA@XZ"(ptr %v23)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v27]
  %t19 = load i32, ptr %v27, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = load i32, ptr @"?seen@D@@2HA", align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr @"?seen@D@@2HA", align 4
  catchret from %cp7 to label %L6
L6:
  br label %L3
L3:
  %t23 = load i32, ptr @"?fail@D@@2HA", align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr @"?fail@D@@2HA", align 4
  br label %L1
L4:
  store i32 0, ptr @"?fail@D@@2HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t25 = call ptr @"??0D@@QEAA@H@Z"(ptr %v28, i32 3)
  %t26 = getelementptr inbounds i8, ptr %v28, i64 4
  %t27 = call ptr @"??0D@@QEAA@H@Z"(ptr %t26, i32 4)
  %t28 = getelementptr inbounds i8, ptr %v28, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t28, i8 0, i64 8, i1 false)
  %t29 = call ptr @"??0D@@QEAA@H@Z"(ptr %t28, i32 5)
  %t30 = getelementptr inbounds i8, ptr %t28, i64 4
  %t31 = call ptr @"??0D@@QEAA@H@Z"(ptr %t30, i32 6)
  %t32 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v29, ptr %v28)
  %t33 = getelementptr inbounds i8, ptr %v29, i64 4
  %t34 = getelementptr inbounds i8, ptr %v28, i64 4
  %t35 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %t33, ptr %t34)
  %t36 = getelementptr inbounds i8, ptr %v29, i64 8
  %t37 = getelementptr inbounds i8, ptr %v28, i64 8
  %t38 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %t36, ptr %t37)
  %t39 = getelementptr inbounds i8, ptr %v29, i64 12
  %t40 = getelementptr inbounds i8, ptr %v28, i64 12
  %t41 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %t39, ptr %t40)
  store ptr %v29, ptr %v30, align 8
  %t42 = getelementptr inbounds i8, ptr %v29, i64 8
  store ptr %t42, ptr %v31, align 8
  %t43 = load ptr, ptr %v30, align 8
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = mul nsw i32 %t47, 1000
  %t49 = load ptr, ptr %v31, align 8
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 10000
  %t55 = add nsw i32 %t48, %t54
  %t56 = load i32, ptr @"?seen@D@@2HA", align 4
  %t57 = add nsw i32 %t56, %t55
  store i32 %t57, ptr @"?seen@D@@2HA", align 4
  %t58 = getelementptr inbounds i8, ptr %v29, i64 8
  %t59 = getelementptr inbounds i8, ptr %t58, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t59)
  call void @"??1D@@QEAA@XZ"(ptr %t58)
  %t60 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t60)
  call void @"??1D@@QEAA@XZ"(ptr %v29)
  %t61 = getelementptr inbounds i8, ptr %v28, i64 8
  %t62 = getelementptr inbounds i8, ptr %t61, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t62)
  call void @"??1D@@QEAA@XZ"(ptr %t61)
  %t63 = getelementptr inbounds i8, ptr %v28, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t63)
  call void @"??1D@@QEAA@XZ"(ptr %v28)
  %t64 = load i32, ptr @"?seen@D@@2HA", align 4
  ret i32 %t64
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@D@@2HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@D@@2HA", align 4
  %t6 = load i32, ptr @"?copies@D@@2HA", align 4
  %t7 = load i32, ptr @"?fail@D@@2HA", align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i32, ptr @"?copies@D@@2HA", align 4
  store i32 %t9, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@D@@2HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@D@@2HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

$"?fail@D@@2HA" = comdat any

@"?fail@D@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?copies@D@@2HA" = comdat any

@"?copies@D@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?seen@D@@2HA" = comdat any

@"?seen@D@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

