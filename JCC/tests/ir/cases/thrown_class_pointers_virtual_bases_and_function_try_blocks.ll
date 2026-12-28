target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = internal global i32 0, align 4

define dso_local void @"?throw_pointer@@YAXPEAUDerived@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  store ptr %t0, ptr %m0, align 8
  call void @_CxxThrowException(ptr %m0, ptr @"_TI3PEAUDerived@@")
  unreachable
}

define dso_local void @"?throw_const_pointer@@YAXPEBUDerived@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %m0, align 8
  call void @_CxxThrowException(ptr %m0, ptr @"_TIC3PEAUDerived@@")
  unreachable
}

define dso_local void @"?throw_diamond@@YAXXZ"() {
L0:
  %m0 = alloca [48 x i8], align 8
  %v41 = alloca [48 x i8], align 8
  %t0 = call ptr @"??0Diamond@@QEAA@XZ"(ptr %v41, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v41, i64 24
  store i32 4, ptr %t1, align 4
  %t2 = call ptr @"??0Diamond@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v41, i32 1)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI4?AUDiamond@@")
  unreachable
}

define dso_local void @"?throw_counted@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUCounted@@")
  unreachable
}

define dso_local i32 @"?caught_by_value@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v44 = alloca [4 x i8], align 4
  invoke void @"?throw_counted@@YAXXZ"()
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUCounted@@@8", i32 0, ptr %v44]
  %t0 = load i32, ptr %v44, align 4
  %t1 = load i32, ptr @"?live@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @"??1Counted@@QEAA@XZ"(ptr %v44) [ "funclet"(token %cp3) ]
  store i32 %t3, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t4 = load i32, ptr %m0
  ret i32 %t4
L2:
  ret i32 0
}

define dso_local i32 @"?may_throw@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v45, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t3 = load i32, ptr %v45, align 4
  ret i32 %t3
}

define dso_local i32 @"?function_try@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v47 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = invoke i32 @"?may_throw@@YAHH@Z"(i32 %t0)
          to label %L5 unwind label %L1
L5:
  ret i32 %t1
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v49]
  %t2 = load i32, ptr %v49, align 4
  %t3 = sub nsw i32 0, %t2
  store i32 %t3, ptr %m0
  catchret from %cp3 to label %L4
L4:
  %t4 = load i32, ptr %m0
  ret i32 %t4
L2:
  unreachable
}

define dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  %t3 = invoke i32 @"?may_throw@@YAHH@Z"(i32 %t2)
          to label %L4 unwind label %L1
L4:
  store i32 %t3, ptr %t1, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  call void @_CxxThrowException(ptr null, ptr null) [ "funclet"(token %cp3) ]
  unreachable
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  store ptr @"??_7Base@@6B@", ptr %v59, align 8
  store ptr @"??_7Derived@@6B@", ptr %v59, align 8
  %t0 = getelementptr inbounds i8, ptr %v59, i64 16
  store i32 3, ptr %t0, align 4
  store i32 0, ptr %v60, align 4
  invoke void @"?throw_pointer@@YAXPEAUDerived@@@Z"(ptr %v59)
          to label %L19 unwind label %L1
L19:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0PEAUBase@@@8", i32 0, ptr %v61]
  %t1 = load ptr, ptr %v61, align 8
  %t2 = icmp eq ptr %t1, %v59
  %t3 = load i32, ptr %v60, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v60, align 4
  catchret from %cp3 to label %L2
L2:
  invoke void @"?throw_const_pointer@@YAXPEBUDerived@@@Z"(ptr %v59)
          to label %L20 unwind label %L4
L20:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L6] unwind to caller
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0PEAUBase@@@8", i32 1, ptr %v62]
  %t6 = load ptr, ptr %v62, align 8
  %t7 = icmp eq ptr %t6, %v59
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i32, ptr %v60, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v60, align 4
  catchret from %cp6 to label %L5
L5:
  invoke void @"?throw_diamond@@YAXXZ"()
          to label %L21 unwind label %L7
L21:
  br label %L8
L7:
  %cs7 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs7 [ptr @"??_R0?AUOther@@@8", i32 8, ptr null]
  %t12 = load i32, ptr %v60, align 4
  %t13 = add nsw i32 %t12, 4
  store i32 %t13, ptr %v60, align 4
  catchret from %cp9 to label %L8
L8:
  %t14 = call i32 @"?caught_by_value@@YAHXZ"()
  %t15 = icmp eq i32 %t14, 15
  br i1 %t15, label %L10, label %L11
L10:
  %t16 = load i32, ptr @"?live@@3HA", align 4
  %t17 = icmp eq i32 %t16, 0
  br label %L11
L11:
  %t18 = phi i1 [ false, %L8 ], [ %t17, %L10 ]
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 8
  %t21 = load i32, ptr %v60, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v60, align 4
  %t23 = call i32 @"?function_try@@YAHH@Z"(i32 1)
  %t24 = icmp eq i32 %t23, 1
  br i1 %t24, label %L12, label %L13
L12:
  %t25 = call i32 @"?function_try@@YAHH@Z"(i32 5)
  %t26 = sub nsw i32 0, 5
  %t27 = icmp eq i32 %t25, %t26
  br label %L13
L13:
  %t28 = phi i1 [ false, %L11 ], [ %t27, %L12 ]
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 16
  %t31 = load i32, ptr %v60, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v60, align 4
  %t33 = invoke ptr @"??0Made@@QEAA@H@Z"(ptr %v64, i32 7)
          to label %L22 unwind label %L14
L22:
  br label %L15
L14:
  %cs14 = catchswitch within none [label %L16] unwind to caller
L16:
  %cp16 = catchpad within %cs14 [ptr @"??_R0H@8", i32 0, ptr %v65]
  %t34 = load i32, ptr %v65, align 4
  %t35 = icmp eq i32 %t34, 7
  br i1 %t35, label %L17, label %L18
L17:
  %t36 = load i32, ptr @"?live@@3HA", align 4
  %t37 = icmp eq i32 %t36, 1
  br label %L18
L18:
  %t38 = phi i1 [ false, %L16 ], [ %t37, %L17 ]
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 %t39, 32
  %t41 = load i32, ptr %v60, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v60, align 4
  catchret from %cp16 to label %L15
L15:
  %t43 = load i32, ptr %v60, align 4
  call void @"??1Base@@UEAA@XZ"(ptr %v59)
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Diamond@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %t2 = getelementptr inbounds i8, ptr %this, i64 44
  br label %L2
L2:
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Diamond@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Diamond@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t7, i64 12, i1 false)
  %t8 = getelementptr inbounds i8, ptr %this, i64 44
  %t9 = getelementptr inbounds i8, ptr %other, i64 16
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t8, ptr align 4 %t14, i64 4, i1 false)
  br label %L2
L2:
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t15 = getelementptr inbounds i8, ptr %this, i64 8
  %t16 = getelementptr inbounds i8, ptr %other, i64 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  %t18 = getelementptr inbounds i8, ptr %this, i64 24
  %t19 = getelementptr inbounds i8, ptr %other, i64 24
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t18, align 4
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Diamond@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@H@Z" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Diamond@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDiamond@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Diamond@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDiamond@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 44
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDiamond@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0PEAUDerived@@@8" = comdat any

@"??_R0PEAUDerived@@@8" = linkonce_odr global { ptr, ptr, [15 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [15 x i8] c".PEAUDerived@@\00" }, comdat

$"_CT??_R0PEAUDerived@@@88" = comdat any

@"_CT??_R0PEAUDerived@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUDerived@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAUBase@@@8" = comdat any

@"??_R0PEAUBase@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".PEAUBase@@\00" }, comdat

$"_CT??_R0PEAUBase@@@88" = comdat any

@"_CT??_R0PEAUBase@@@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAUBase@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA3PEAUDerived@@" = comdat any

@"_CTA3PEAUDerived@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUDerived@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAUBase@@@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3PEAUDerived@@" = comdat any

@"_TI3PEAUDerived@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3PEAUDerived@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_TIC3PEAUDerived@@" = comdat any

@"_TIC3PEAUDerived@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3PEAUDerived@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8Diamond@@7B@" = comdat any

@"??_8Diamond@@7B@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 -16, i32 16, i32 28], comdat, align 4

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Diamond@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t7, i64 12, i1 false)
  %t8 = getelementptr inbounds i8, ptr %this, i64 44
  %t9 = getelementptr inbounds i8, ptr %other, i64 16
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t8, ptr align 4 %t14, i64 4, i1 false)
  br label %L2
L2:
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t15 = getelementptr inbounds i8, ptr %this, i64 8
  %t16 = getelementptr inbounds i8, ptr %other, i64 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  %t18 = getelementptr inbounds i8, ptr %this, i64 24
  %t19 = getelementptr inbounds i8, ptr %other, i64 24
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t18, align 4
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Diamond@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Diamond@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Diamond@@6B@", ptr %this, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Diamond@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_DDiamond@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 44
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  ret void
}

$"??_DDiamond@@QEAAXXZ" = comdat any

$"??_R0?AUDiamond@@@8" = comdat any

@"??_R0?AUDiamond@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AUDiamond@@\00" }, comdat

$"_CT??_R0?AUDiamond@@@8??0Diamond@@QEAA@AEBU0@@Z48" = comdat any

@"_CT??_R0?AUDiamond@@@8??0Diamond@@QEAA@AEBU0@@Z48" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUDiamond@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 48, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Diamond@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Base@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUBase@@@8" = comdat any

@"??_R0?AUBase@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUBase@@\00" }, comdat

$"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBase@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Base@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUShared@@@8" = comdat any

@"??_R0?AUShared@@@8" = linkonce_odr global { ptr, ptr, [13 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [13 x i8] c".?AUShared@@\00" }, comdat

$"_CT??_R0?AUShared@@@8120164" = comdat any

@"_CT??_R0?AUShared@@@8120164" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUShared@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 16, i32 4, i32 12, i32 0 }, section ".xdata", comdat

$"??_R0?AUOther@@@8" = comdat any

@"??_R0?AUOther@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUOther@@\00" }, comdat

$"_CT??_R0?AUOther@@@840168" = comdat any

@"_CT??_R0?AUOther@@@840168" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUOther@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 16, i32 8, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA4?AUDiamond@@" = comdat any

@"_CTA4?AUDiamond@@" = linkonce_odr unnamed_addr constant { i32, [4 x i32] } { i32 4, [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUDiamond@@@8??0Diamond@@QEAA@AEBU0@@Z48" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUShared@@@8120164" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUOther@@@840168" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI4?AUDiamond@@" = comdat any

@"_TI4?AUDiamond@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_DDiamond@@QEAAXXZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA4?AUDiamond@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUCounted@@@8" = comdat any

@"??_R0?AUCounted@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AUCounted@@\00" }, comdat

$"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUCounted@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Counted@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUCounted@@" = comdat any

@"_CTA1?AUCounted@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUCounted@@@8??0Counted@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUCounted@@" = comdat any

@"_TI1?AUCounted@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1Counted@@QEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUCounted@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

