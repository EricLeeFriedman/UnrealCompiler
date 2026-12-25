target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@throwing_destructor_outside@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [64 x i8], align 32
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  %t0 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v32, i32 5)
          to label %L9 unwind label %L1
L9:
  %t1 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 2)
          to label %L10 unwind label %L3
L10:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUL@@")
          to label %L11 unwind label %L3
L11:
  unreachable
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0?AUL@@@8", i32 8, ptr %v33]
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v34, i32 3) [ "funclet"(token %cp5) ]
          to label %L12 unwind label %L1
L12:
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??1L@@QEAA@XZ"(ptr %v34) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L6
L6:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v32)
          to label %L13 unwind label %L1
L13:
  ret i32 %t4
L4:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v32)
          to label %L14 unwind label %L1
L14:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v35]
  %t5 = load i32, ptr %v35, align 4
  call void @"?log@@YAXHH@Z"(i32 9, i32 %t5) [ "funclet"(token %cp7) ]
  store i32 1, ptr %m1
  catchret from %cp7 to label %L8
L8:
  %t6 = load i32, ptr %m1
  ret i32 %t6
L2:
  ret i32 2
}

define dso_local i32 @"?run@throwing_destructor_outside@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@throwing_destructor_outside@@YAHXZ"()
  ret i32 %t0
}

define dso_local void @"?t@invoke_in_leave@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  call void @"?log@@YAXHH@Z"(i32 6, i32 %t0)
  %t1 = load i32, ptr %v38, align 4
  %t2 = icmp eq i32 %t1, 9
  br i1 %t2, label %L1, label %L2
L1:
  store i32 3, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define dso_local i32 @"?f@invoke_in_leave@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %v45, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 9, ptr %v46, align 4
  %t1 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v47, i32 2)
          to label %L8 unwind label %L1
L8:
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 5)
          to label %L9 unwind label %L3
L9:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUL@@")
          to label %L10 unwind label %L3
L10:
  unreachable
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0?AUL@@@8", i32 8, ptr null]
  %t3 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v49, i32 3) [ "funclet"(token %cp5) ]
          to label %L11 unwind label %L1
L11:
  call void @"??1L@@QEAA@XZ"(ptr %v49) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L6
L6:
  call void @"??1L@@QEAA@XZ"(ptr %v47)
  invoke void @"??1Q@invoke_in_leave@@QEAA@XZ"(ptr %v46)
          to label %L12 unwind label %L1
L12:
  call void @"??1L@@QEAA@XZ"(ptr %v45)
  ret i32 5
L4:
  call void @"??1L@@QEAA@XZ"(ptr %v47)
  invoke void @"??1Q@invoke_in_leave@@QEAA@XZ"(ptr %v46)
          to label %L13 unwind label %L1
L13:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?log@@YAXHH@Z"(i32 7, i32 7) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %v45)
  ret i32 6
}

define dso_local i32 @"?run@invoke_in_leave@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@invoke_in_leave@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?f@inner_try_left@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %t0 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v54, i32 5)
          to label %L8 unwind label %L1
L8:
  %t1 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v55, i32 1)
          to label %L9 unwind label %L3
L9:
  call void @"??1L@@QEAA@XZ"(ptr %v55)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v54)
          to label %L10 unwind label %L3
L10:
  ret i32 2
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr %v56]
  %t2 = load i32, ptr %v56, align 4
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 %t2) [ "funclet"(token %cp5) ]
          to label %L11 unwind label %L1
L11:
  catchret from %cp5 to label %L4
L4:
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 1)
          to label %L12 unwind label %L1
L12:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v54)
          to label %L13 unwind label %L1
L13:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L6] unwind to caller
L6:
  %cp6 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v57]
  %t3 = load i32, ptr %v57, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t3) [ "funclet"(token %cp6) ]
  store i32 3, ptr %m0
  catchret from %cp6 to label %L7
L7:
  %t4 = load i32, ptr %m0
  ret i32 %t4
L2:
  ret i32 4
}

define dso_local i32 @"?run@inner_try_left@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@inner_try_left@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@inner_try_left_by_continue@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  store i32 0, ptr %v61, align 4
  store i32 0, ptr %v62, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v62, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v63, i32 8)
          to label %L16 unwind label %L5
L16:
  %t3 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v64, i32 5)
          to label %L17 unwind label %L5
L17:
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v65, i32 9)
          to label %L18 unwind label %L5
L18:
  %t5 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v66, i32 1)
          to label %L19 unwind label %L7
L19:
  %t6 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v67, i32 2)
          to label %L20 unwind label %L9
L20:
  %t7 = load i32, ptr %v62, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L11, label %L12
L11:
  call void @"??1L@@QEAA@XZ"(ptr %v67)
  call void @"??1L@@QEAA@XZ"(ptr %v66)
  call void @"??1L@@QEAA@XZ"(ptr %v65)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v64)
          to label %L21 unwind label %L9
L21:
  call void @"??1L@@QEAA@XZ"(ptr %v63)
  br label %L4
L12:
  call void @"??1L@@QEAA@XZ"(ptr %v67)
  call void @"??1L@@QEAA@XZ"(ptr %v66)
  call void @"??1L@@QEAA@XZ"(ptr %v65)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v64)
          to label %L22 unwind label %L9
L22:
  call void @"??1L@@QEAA@XZ"(ptr %v63)
  br label %L3
L9:
  %cs9 = catchswitch within none [label %L13] unwind label %L7
L13:
  %cp13 = catchpad within %cs9 [ptr @"??_R0J@8", i32 0, ptr null]
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 3) [ "funclet"(token %cp13) ]
          to label %L23 unwind label %L7
L23:
  catchret from %cp13 to label %L10
L10:
  call void @"??1L@@QEAA@XZ"(ptr %v66)
  br label %L8
L7:
  %cs7 = catchswitch within none [label %L14] unwind label %L5
L14:
  %cp14 = catchpad within %cs7 [ptr @"??_R0H@8", i32 0, ptr %v69]
  %t9 = load i32, ptr %v69, align 4
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 %t9) [ "funclet"(token %cp14) ]
          to label %L24 unwind label %L5
L24:
  catchret from %cp14 to label %L8
L8:
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 1)
          to label %L25 unwind label %L5
L25:
  call void @"??1L@@QEAA@XZ"(ptr %v65)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v64)
          to label %L26 unwind label %L5
L26:
  call void @"??1L@@QEAA@XZ"(ptr %v63)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v70]
  %t10 = load i32, ptr %v70, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t10) [ "funclet"(token %cp15) ]
  %t11 = load i32, ptr %v70, align 4
  %t12 = load i32, ptr %v61, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v61, align 4
  catchret from %cp15 to label %L6
L6:
  br label %L3
L3:
  %t14 = load i32, ptr %v62, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v62, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v61, align 4
  ret i32 %t16
}

define dso_local i32 @"?f@handler_in_try_in_handler@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [64 x i8], align 32
  %v72 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca ptr, align 8
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca i32, align 4
  %v81 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v72, align 4
  store i32 1, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L16 unwind label %L1
L16:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %v75, i32 8) [ "funclet"(token %cp3) ]
  %t1 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v76, i32 5) [ "funclet"(token %cp3) ]
          to label %L17 unwind label %L4
L17:
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v77, i32 9) [ "funclet"(token %cp3) ]
          to label %L18 unwind label %L4
L18:
  %t3 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 6) [ "funclet"(token %cp3) ]
          to label %L19 unwind label %L6
L19:
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI1?AUL@@") [ "funclet"(token %cp3) ]
          to label %L20 unwind label %L6
L20:
  unreachable
L6:
  %cs6 = catchswitch within %cp3 [label %L8] unwind label %L4
L8:
  %cp8 = catchpad within %cs6 [ptr @"??_R0?AUL@@@8", i32 8, ptr %v78]
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v79, i32 1) [ "funclet"(token %cp8) ]
          to label %L21 unwind label %L4
L21:
  %t5 = load i32, ptr %v72, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L9, label %L10
L9:
  call void @"??1L@@QEAA@XZ"(ptr %v79) [ "funclet"(token %cp8) ]
  catchret from %cp8 to label %L11
L11:
  call void @"??1L@@QEAA@XZ"(ptr %v77) [ "funclet"(token %cp3) ]
  invoke void @"??1Th@@QEAA@XZ"(ptr %v76) [ "funclet"(token %cp3) ]
          to label %L22 unwind label %L4
L22:
  call void @"??1L@@QEAA@XZ"(ptr %v75) [ "funclet"(token %cp3) ]
  store i32 2, ptr %m2
  catchret from %cp3 to label %L14
L14:
  %t9 = load i32, ptr %m2
  ret i32 %t9
L10:
  call void @"??1L@@QEAA@XZ"(ptr %v79) [ "funclet"(token %cp8) ]
  catchret from %cp8 to label %L7
L7:
  call void @"??1L@@QEAA@XZ"(ptr %v77) [ "funclet"(token %cp3) ]
  invoke void @"??1Th@@QEAA@XZ"(ptr %v76) [ "funclet"(token %cp3) ]
          to label %L23 unwind label %L4
L23:
  br label %L5
L4:
  %cs4 = catchswitch within %cp3 [label %L12] unwind to caller
L12:
  %cp12 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr %v80]
  %t7 = call ptr @"??0L@@QEAA@H@Z"(ptr %v81, i32 7) [ "funclet"(token %cp12) ]
  %t8 = load i32, ptr %v80, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t8) [ "funclet"(token %cp12) ]
  call void @"??1L@@QEAA@XZ"(ptr %v81) [ "funclet"(token %cp12) ]
  catchret from %cp12 to label %L13
L13:
  call void @"??1L@@QEAA@XZ"(ptr %v75) [ "funclet"(token %cp3) ]
  store i32 3, ptr %m2
  catchret from %cp3 to label %L15
L15:
  %t10 = load i32, ptr %m2
  ret i32 %t10
L5:
  call void @"??1L@@QEAA@XZ"(ptr %v75) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  ret i32 4
}

define dso_local i32 @"?run@handler_in_try_in_handler@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@handler_in_try_in_handler@@YAHH@Z"(i32 0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?f@handler_in_try_in_handler@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@two_throwing@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [64 x i8], align 32
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca i32, align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca i32, align 4
  %v91 = alloca i32, align 4
  %t0 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v85, i32 5)
          to label %L12 unwind label %L1
L12:
  %t1 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v86, i32 4)
          to label %L13 unwind label %L3
L13:
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v87, i32 1)
          to label %L14 unwind label %L3
L14:
  store i32 1, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L15 unwind label %L5
L15:
  unreachable
L5:
  %cs5 = catchswitch within none [label %L7] unwind label %L3
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr null]
  %t3 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v89, i32 3) [ "funclet"(token %cp7) ]
          to label %L16 unwind label %L3
L16:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v89) [ "funclet"(token %cp7) ]
          to label %L17 unwind label %L3
L17:
  catchret from %cp7 to label %L8
L8:
  call void @"??1L@@QEAA@XZ"(ptr %v87)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v86)
          to label %L18 unwind label %L3
L18:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v85)
          to label %L19 unwind label %L3
L19:
  ret i32 1
L6:
  call void @"??1L@@QEAA@XZ"(ptr %v87)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v86)
          to label %L20 unwind label %L3
L20:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L9] unwind label %L1
L9:
  %cp9 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr %v90]
  %t4 = load i32, ptr %v90, align 4
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 %t4) [ "funclet"(token %cp9) ]
          to label %L21 unwind label %L1
L21:
  catchret from %cp9 to label %L4
L4:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v85)
          to label %L22 unwind label %L1
L22:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v91]
  %t5 = load i32, ptr %v91, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t5) [ "funclet"(token %cp10) ]
  store i32 2, ptr %m1
  catchret from %cp10 to label %L11
L11:
  %t6 = load i32, ptr %m1
  ret i32 %t6
L2:
  ret i32 3
}

define dso_local i32 @"?run@two_throwing@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@two_throwing@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?f@inner_own_throws@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  %v100 = alloca i32, align 4
  %v101 = alloca [4 x i8], align 4
  %v102 = alloca i32, align 4
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %v95, i32 0)
  %t1 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v96, i32 4)
          to label %L9 unwind label %L1
L9:
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v97, i32 1)
          to label %L10 unwind label %L3
L10:
  %t3 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v98, i32 5)
          to label %L11 unwind label %L3
L11:
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v99, i32 2)
          to label %L12 unwind label %L3
L12:
  call void @"??1L@@QEAA@XZ"(ptr %v99)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v98)
          to label %L13 unwind label %L3
L13:
  call void @"??1L@@QEAA@XZ"(ptr %v97)
  invoke void @"??1Th@@QEAA@XZ"(ptr %v96)
          to label %L14 unwind label %L3
L14:
  call void @"??1L@@QEAA@XZ"(ptr %v95)
  ret i32 1
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr %v100]
  %t5 = load i32, ptr %v100, align 4
  invoke void @"?log@@YAXHH@Z"(i32 9, i32 %t5) [ "funclet"(token %cp5) ]
          to label %L15 unwind label %L1
L15:
  %t6 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v101, i32 6) [ "funclet"(token %cp5) ]
          to label %L16 unwind label %L1
L16:
  call void @"??1L@@QEAA@XZ"(ptr %v101) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L6
L6:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v96)
          to label %L17 unwind label %L1
L17:
  call void @"??1L@@QEAA@XZ"(ptr %v95)
  ret i32 5
L4:
  invoke void @"??1Th@@QEAA@XZ"(ptr %v96)
          to label %L18 unwind label %L1
L18:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v102]
  %t7 = load i32, ptr %v102, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t7) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L8
L8:
  call void @"??1L@@QEAA@XZ"(ptr %v95)
  ret i32 2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %v95)
  ret i32 3
}

define dso_local i32 @"?run@inner_own_throws@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@inner_own_throws@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?f@handler_own_throws@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v106 = alloca [4 x i8], align 4
  %v107 = alloca [4 x i8], align 4
  %v108 = alloca i32, align 4
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca i32, align 4
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %v106, i32 0)
  %t1 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v107, i32 3)
          to label %L9 unwind label %L1
L9:
  store i32 1, ptr %m0, align 4
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
          to label %L10 unwind label %L3
L10:
  unreachable
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L1
L5:
  %cp5 = catchpad within %cs3 [ptr @"??_R0H@8", i32 0, ptr %v108]
  %t2 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v109, i32 1) [ "funclet"(token %cp5) ]
          to label %L11 unwind label %L1
L11:
  %t3 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v110, i32 5) [ "funclet"(token %cp5) ]
          to label %L12 unwind label %L1
L12:
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v111, i32 2) [ "funclet"(token %cp5) ]
          to label %L13 unwind label %L1
L13:
  call void @"??1L@@QEAA@XZ"(ptr %v111) [ "funclet"(token %cp5) ]
  invoke void @"??1Th@@QEAA@XZ"(ptr %v110) [ "funclet"(token %cp5) ]
          to label %L14 unwind label %L1
L14:
  call void @"??1L@@QEAA@XZ"(ptr %v109) [ "funclet"(token %cp5) ]
  catchret from %cp5 to label %L6
L6:
  call void @"??1L@@QEAA@XZ"(ptr %v107)
  call void @"??1L@@QEAA@XZ"(ptr %v106)
  ret i32 1
L4:
  call void @"??1L@@QEAA@XZ"(ptr %v107)
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v112]
  %t5 = load i32, ptr %v112, align 4
  call void @"?log@@YAXHH@Z"(i32 7, i32 %t5) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L8
L8:
  call void @"??1L@@QEAA@XZ"(ptr %v106)
  ret i32 2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %v106)
  ret i32 3
}

define dso_local i32 @"?run@handler_own_throws@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@handler_own_throws@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 0, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?run@throwing_destructor_outside@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v115, align 4
  %t4 = load i32, ptr %v115, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"?run@invoke_in_leave@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v115, align 4
  %t8 = load i32, ptr %v115, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"?run@inner_try_left@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v115, align 4
  %t12 = load i32, ptr %v115, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"?run@inner_try_left_by_continue@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v115, align 4
  %t16 = load i32, ptr %v115, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"?run@handler_in_try_in_handler@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v115, align 4
  %t20 = load i32, ptr %v115, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"?run@two_throwing@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v115, align 4
  %t24 = load i32, ptr %v115, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = call i32 @"?run@inner_own_throws@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v115, align 4
  %t28 = load i32, ptr %v115, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = call i32 @"?run@handler_own_throws@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v115, align 4
  %t32 = load i32, ptr %v115, align 4
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Th@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Th@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?log@@YAXHH@Z"(i32 2, i32 %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0L@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?log@@YAXHH@Z"(i32 3, i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?log@@YAXHH@Z"(i32 1, i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Th@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?log@@YAXHH@Z"(i32 4, i32 %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 5
  br i1 %t4, label %L2, label %L3
L2:
  store i32 7, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Th@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?log@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t1, i32 %t0)
  ret void
}

$"?log@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??1Q@invoke_in_leave@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?t@invoke_in_leave@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@invoke_in_leave@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@.str.0 = private unnamed_addr constant [7 x i8] c"%d:%d \00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUL@@@8" = comdat any

@"??_R0?AUL@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUL@@\00" }, comdat

$"_CT??_R0?AUL@@@8??0L@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUL@@@8??0L@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUL@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0L@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUL@@" = comdat any

@"_CTA1?AUL@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUL@@@8??0L@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUL@@" = comdat any

@"_TI1?AUL@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1L@@QEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUL@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0J@8" = comdat any

@"??_R0J@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".J\00" }, comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

