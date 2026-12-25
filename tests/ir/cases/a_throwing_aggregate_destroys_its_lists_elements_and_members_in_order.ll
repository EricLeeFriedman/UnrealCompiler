target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?bad@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v53 = alloca [32 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca [40 x i8], align 8
  %v56 = alloca i32, align 4
  %v57 = alloca [48 x i8], align 8
  %v58 = alloca i32, align 4
  store i32 1, ptr @"?bad@@3HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr @"?bad@@3HA", align 4
  %t1 = icmp sle i32 %t0, 5
  br i1 %t1, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 32, i1 false)
  %t2 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %v53, i32 1)
          to label %L14 unwind label %L5
L14:
  %t3 = getelementptr inbounds i8, ptr %v53, i64 8
  %t4 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %m0, i32 2)
          to label %L15 unwind label %L5
L15:
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t5, i32 3)
          to label %L16 unwind label %L5
L16:
  store ptr %m0, ptr %t3, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %v53, i64 24
  %t10 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t9, i32 4)
          to label %L17 unwind label %L5
L17:
  %t11 = invoke i32 (ptr, ...) @"printf"(ptr @.str.0)
          to label %L18 unwind label %L5
L18:
  %t12 = getelementptr inbounds i8, ptr %v53, i64 24
  call void @"??1H@@QEAA@XZ"(ptr %t12)
  call void @"??1H@@QEAA@XZ"(ptr %v53)
  call void @"??1H@@QEAA@XZ"(ptr %t5)
  call void @"??1H@@QEAA@XZ"(ptr %m0)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v54]
  %t13 = load i32, ptr %v54, align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t13) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L6
L6:
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 40, i1 false)
  %t15 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %m1, i32 1)
          to label %L19 unwind label %L8
L19:
  %t16 = getelementptr inbounds i8, ptr %m1, i64 4
  %t17 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t16, i32 2)
          to label %L20 unwind label %L8
L20:
  store ptr %m1, ptr %v55, align 8
  %t18 = getelementptr inbounds i8, ptr %v55, i64 8
  %t19 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %v55, i64 16
  %t21 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %m2, i32 3)
          to label %L21 unwind label %L8
L21:
  store ptr %m2, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t20, i64 8
  %t23 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t23, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %v55, i64 32
  %t25 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t24, i32 4)
          to label %L22 unwind label %L8
L22:
  %t26 = invoke i32 (ptr, ...) @"printf"(ptr @.str.2)
          to label %L23 unwind label %L8
L23:
  %t27 = getelementptr inbounds i8, ptr %v55, i64 32
  call void @"??1H@@QEAA@XZ"(ptr %t27)
  call void @"??1H@@QEAA@XZ"(ptr %m2)
  call void @"??1H@@QEAA@XZ"(ptr %t16)
  call void @"??1H@@QEAA@XZ"(ptr %m1)
  br label %L9
L8:
  %cs8 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs8 [ptr @"??_R0H@8", i32 0, ptr %v56]
  %t28 = load i32, ptr %v56, align 4
  %t29 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t28) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L9
L9:
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  %t30 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %v57, i32 1)
          to label %L24 unwind label %L11
L24:
  %t31 = getelementptr inbounds i8, ptr %v57, i64 4
  %t32 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t31, i32 2)
          to label %L25 unwind label %L11
L25:
  %t33 = getelementptr inbounds i8, ptr %v57, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t33, i8 0, i64 32, i1 false)
  %t34 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %m3, i32 3)
          to label %L26 unwind label %L11
L26:
  store ptr %m3, ptr %t33, align 8
  %t35 = getelementptr inbounds i8, ptr %t33, i64 8
  %t36 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr %t36, ptr %t35, align 8
  %t37 = getelementptr inbounds i8, ptr %t33, i64 16
  %t38 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %m4, i32 4)
          to label %L27 unwind label %L11
L27:
  store ptr %m4, ptr %t37, align 8
  %t39 = getelementptr inbounds i8, ptr %t37, i64 8
  %t40 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t40, ptr %t39, align 8
  %t41 = getelementptr inbounds i8, ptr %v57, i64 40
  %t42 = invoke ptr @"??0H@@QEAA@H@Z"(ptr %t41, i32 5)
          to label %L28 unwind label %L11
L28:
  %t43 = invoke i32 (ptr, ...) @"printf"(ptr @.str.4)
          to label %L29 unwind label %L11
L29:
  %t44 = getelementptr inbounds i8, ptr %v57, i64 40
  call void @"??1H@@QEAA@XZ"(ptr %t44)
  %t45 = getelementptr inbounds i8, ptr %v57, i64 4
  call void @"??1H@@QEAA@XZ"(ptr %t45)
  call void @"??1H@@QEAA@XZ"(ptr %v57)
  call void @"??1H@@QEAA@XZ"(ptr %m4)
  call void @"??1H@@QEAA@XZ"(ptr %m3)
  br label %L12
L11:
  %cs11 = catchswitch within none [label %L13] unwind to caller
L13:
  %cp13 = catchpad within %cs11 [ptr @"??_R0H@8", i32 0, ptr %v58]
  %t46 = load i32, ptr %v58, align 4
  %t47 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t46) [ "funclet"(token %cp13) ]
  catchret from %cp13 to label %L12
L12:
  %t48 = call i32 (ptr, ...) @"printf"(ptr @.str.6)
  br label %L3
L3:
  %t49 = load i32, ptr @"?bad@@3HA", align 4
  %t50 = add nsw i32 %t49, 1
  store i32 %t50, ptr @"?bad@@3HA", align 4
  br label %L1
L4:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = load i32, ptr @"?bad@@3HA", align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr %v34, align 4
  store i32 %t6, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t7 = load i32, ptr %v34, align 4
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1H@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@.str.0 = private unnamed_addr constant [4 x i8] c"ok \00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"ok \00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"ok \00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.7 = private unnamed_addr constant [5 x i8] c"H%d \00", align 1

@.str.8 = private unnamed_addr constant [6 x i8] c"~H%d \00", align 1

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

declare dso_local i32 @"printf"(ptr, ...)

