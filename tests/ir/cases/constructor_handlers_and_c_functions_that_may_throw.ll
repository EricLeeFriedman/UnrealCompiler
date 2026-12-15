target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3PAHA" = internal global [16 x i32] zeroinitializer, align 4

@"?count@@3HA" = internal global i32 0, align 4

@"?jump@@3PAUJumpSlot@@A" = internal global [256 x i8] zeroinitializer, align 16

define dso_local i32 @"?thrower@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret i32 0
}

define dso_local i32 @"?constructor_handler@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v29 = alloca [12 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke ptr @"??0M@@QEAA@XZ"(ptr %v29)
          to label %L11 unwind label %L1
L11:
  %t1 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t1)
  call void @"??1D@@QEAA@XZ"(ptr %v29)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L4] unwind to caller
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp4 to label %L2
L2:
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = icmp eq i32 %t2, 3
  br i1 %t3, label %L5, label %L6
L5:
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 2
  br label %L6
L6:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L5 ]
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp eq i32 %t13, 1
  br label %L8
L8:
  %t15 = phi i1 [ false, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L9, label %L10
L9:
  %t16 = sext i32 2 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, 9
  br label %L10
L10:
  %t21 = phi i1 [ false, %L8 ], [ %t20, %L9 ]
  %t22 = zext i1 %t21 to i32
  ret i32 %t22
L3:
  %cl3 = cleanuppad within none []
  %t23 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1D@@QEAA@XZ"(ptr %t23) [ "funclet"(token %cl3) ]
  call void @"??1D@@QEAA@XZ"(ptr %v29) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
}

define dso_local void @"c_thrower"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define dso_local i32 @"?c_function_that_may_throw@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  store i32 0, ptr @"?count@@3HA", align 4
  %t0 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v34, i32 4)
          to label %L7 unwind label %L1
L7:
  invoke void @"c_thrower"(i32 1)
          to label %L8 unwind label %L3
L8:
  call void @"??1D@@QEAA@XZ"(ptr %v34)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L4] unwind to caller
L4:
  %cp4 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  catchret from %cp4 to label %L2
L2:
  %t1 = load i32, ptr @"?count@@3HA", align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L5, label %L6
L5:
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 4
  br label %L6
L6:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L5 ]
  %t9 = zext i1 %t8 to i32
  ret i32 %t9
L3:
  %cl3 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v34) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
}

define dso_local void @"?jumps_back@@YAXXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v47, i32 5)
  invoke void @"longjmp"(ptr @"?jump@@3PAUJumpSlot@@A", i32 1)
          to label %L2 unwind label %L1
L2:
  call void @"??1D@@QEAA@XZ"(ptr %v47)
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v47) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

define dso_local i32 @"?longjmp_through_objects@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca [4 x i8], align 4
  store i32 0, ptr @"?count@@3HA", align 4
  store i32 0, ptr %v49, align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v50, i32 6)
  %t1 = call ptr @llvm.frameaddress.p0(i32 0)
  %t2 = invoke i32 (ptr, ptr, ...) @"_setjmp"(ptr @"?jump@@3PAUJumpSlot@@A", ptr %t1) returns_twice
          to label %L10 unwind label %L1
L10:
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  invoke void @"?jumps_back@@YAXXZ"()
          to label %L11 unwind label %L1
L11:
  br label %L3
L3:
  %t4 = load i32, ptr @"?count@@3HA", align 4
  store i32 %t4, ptr %v49, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v50)
  %t5 = load i32, ptr %v49, align 4
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 5
  br label %L5
L5:
  %t12 = phi i1 [ false, %L3 ], [ %t11, %L4 ]
  br i1 %t12, label %L6, label %L7
L6:
  %t13 = load i32, ptr @"?count@@3HA", align 4
  %t14 = icmp eq i32 %t13, 2
  br label %L7
L7:
  %t15 = phi i1 [ false, %L5 ], [ %t14, %L6 ]
  br i1 %t15, label %L8, label %L9
L8:
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, 6
  br label %L9
L9:
  %t21 = phi i1 [ false, %L7 ], [ %t20, %L8 ]
  %t22 = zext i1 %t21 to i32
  ret i32 %t22
L1:
  %cl1 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v50) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?constructor_handler@@YAHXZ"()
  %t1 = call i32 @"?c_function_that_may_throw@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?longjmp_through_objects@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t1, i32 1)
          to label %L6 unwind label %L1
L6:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %t3, i32 2)
          to label %L7 unwind label %L3
L7:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = invoke i32 @"?thrower@@YAHH@Z"(i32 1)
          to label %L8 unwind label %L4
L8:
  store i32 %t6, ptr %t5, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t7 = load i32, ptr @"?count@@3HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?count@@3HA", align 4
  %t9 = sext i32 %t7 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t10
  store i32 9, ptr %t11, align 4
  call void @_CxxThrowException(ptr null, ptr null) [ "funclet"(token %cp5) ]
  unreachable
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
L3:
  %cl3 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %t1) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %t3) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?count@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?count@@3HA", align 4
  %t4 = sext i32 %t2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?ended@@3PAHA", i64 %t5
  store i32 %t1, ptr %t6, align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare ptr @llvm.frameaddress.p0(i32)

declare i32 @"_setjmp"(ptr, ptr, ...) returns_twice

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

declare dso_local void @"longjmp"(ptr, i32)

