target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?failed@@3HA" = dso_local global i32 0, align 4

@"?at@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?is@@YAXHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr @"?at@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?at@@3HA", align 4
  %t2 = load i32, ptr %v38, align 4
  %t3 = load i32, ptr %v39, align 4
  %t4 = icmp ne i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr @"?failed@@3HA", align 4
  %t6 = icmp eq i32 %t5, 0
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load i32, ptr @"?at@@3HA", align 4
  store i32 %t8, ptr @"?failed@@3HA", align 4
  br label %L4
L4:
  ret void
}

define dso_local void @"?parameter@@YAXUText@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t0)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
  unreachable
}

define dso_local void @"?around@@YAXUText@@@Z"(ptr %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %v43 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = invoke ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
          to label %L4 unwind label %L1
L4:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
          to label %L5 unwind label %L1
L5:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v45]
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?is@@YAXHH@Z"(i32 %t3, i32 2) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  ret void
}

define dso_local void @"?made@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Text@@QEAA@H@Z"(ptr %v47, i32 1)
  %t1 = call ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v47)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
  unreachable
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v66 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
  unreachable
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Text@@QEAA@H@Z"(ptr %v68, i32 1)
  %t1 = call ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v68)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca ptr, align 8
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca ptr, align 8
  %t0 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v49, i32 1)
          to label %L48 unwind label %L1
L48:
  %t1 = invoke ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v49)
          to label %L49 unwind label %L1
L49:
  invoke void @_CxxThrowException(ptr %m0, ptr @"_TI1?AUText@@")
          to label %L50 unwind label %L1
L50:
  unreachable
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v50]
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?is@@YAXHH@Z"(i32 %t3, i32 101) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t4 = invoke ptr @"??0Moved@@QEAA@H@Z"(ptr %v51, i32 1)
          to label %L51 unwind label %L4
L51:
  %t5 = load i32, ptr %v51, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L6, label %L7
L6:
  %t7 = invoke ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %v51)
          to label %L52 unwind label %L4
L52:
  invoke void @_CxxThrowException(ptr %m1, ptr @"_TI1?AUMoved@@")
          to label %L53 unwind label %L4
L53:
  unreachable
L7:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L8] unwind to caller
L8:
  %cp8 = catchpad within %cs4 [ptr @"??_R0?AUMoved@@@8", i32 8, ptr %v52]
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load i32, ptr %t8, align 4
  call void @"?is@@YAXHH@Z"(i32 %t9, i32 101) [ "funclet"(token %cp8) ]
  catchret from %cp8 to label %L5
L5:
  %t10 = invoke ptr @"??0Const@@QEAA@H@Z"(ptr %v53, i32 1)
          to label %L54 unwind label %L9
L54:
  %t11 = invoke ptr @"??0Const@@QEAA@$$QEBU0@@Z"(ptr %m2, ptr %v53)
          to label %L55 unwind label %L9
L55:
  invoke void @_CxxThrowException(ptr %m2, ptr @"_TI1?AUConst@@")
          to label %L56 unwind label %L9
L56:
  unreachable
L9:
  %cs9 = catchswitch within none [label %L11] unwind to caller
L11:
  %cp11 = catchpad within %cs9 [ptr @"??_R0?AUConst@@@8", i32 8, ptr %v54]
  %t12 = load ptr, ptr %v54, align 8
  %t13 = load i32, ptr %t12, align 4
  call void @"?is@@YAXHH@Z"(i32 %t13, i32 1001) [ "funclet"(token %cp11) ]
  catchret from %cp11 to label %L10
L10:
  %t14 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %m3, i32 1)
          to label %L57 unwind label %L12
L57:
  invoke void @"?parameter@@YAXUText@@@Z"(ptr %m3)
          to label %L58 unwind label %L12
L58:
  br label %L13
L12:
  %cs12 = catchswitch within none [label %L14] unwind to caller
L14:
  %cp14 = catchpad within %cs12 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v55]
  %t15 = load ptr, ptr %v55, align 8
  %t16 = load i32, ptr %t15, align 4
  call void @"?is@@YAXHH@Z"(i32 %t16, i32 101) [ "funclet"(token %cp14) ]
  catchret from %cp14 to label %L13
L13:
  invoke void @"?made@@YAXXZ"()
          to label %L59 unwind label %L15
L59:
  br label %L16
L15:
  %cs15 = catchswitch within none [label %L17] unwind to caller
L17:
  %cp17 = catchpad within %cs15 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v56]
  %t17 = load ptr, ptr %v56, align 8
  %t18 = load i32, ptr %t17, align 4
  call void @"?is@@YAXHH@Z"(i32 %t18, i32 101) [ "funclet"(token %cp17) ]
  catchret from %cp17 to label %L16
L16:
  %t19 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m4, i32 1)
  call void @"?around@@YAXUText@@@Z"(ptr %m4)
  %t20 = call ptr @"??0Text@@QEAA@H@Z"(ptr %v57, i32 1)
  %t21 = invoke ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m5, ptr %v57)
          to label %L60 unwind label %L18
L60:
  invoke void @_CxxThrowException(ptr %m5, ptr @"_TI1?AUText@@")
          to label %L61 unwind label %L18
L61:
  unreachable
L18:
  %cs18 = catchswitch within none [label %L20] unwind to caller
L20:
  %cp20 = catchpad within %cs18 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v58]
  %t22 = load ptr, ptr %v58, align 8
  %t23 = load i32, ptr %t22, align 4
  call void @"?is@@YAXHH@Z"(i32 %t23, i32 2) [ "funclet"(token %cp20) ]
  catchret from %cp20 to label %L19
L19:
  %t24 = load atomic i32, ptr @"static.59.0.guard" unordered, align 4
  %t25 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp sgt i32 %t24, %t26
  br i1 %t27, label %L23, label %L25, !prof !{!"branch_weights", i32 1, i32 2000}
L23:
  invoke void @_Init_thread_header(ptr @"static.59.0.guard")
          to label %L62 unwind label %L21
L62:
  %t28 = load atomic i32, ptr @"static.59.0.guard" unordered, align 4
  %t29 = icmp eq i32 %t28, -1
  br i1 %t29, label %L24, label %L25
L24:
  %v59 = getelementptr inbounds i8, ptr @"static.59.0", i64 0
  %t30 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v59, i32 1)
          to label %L63 unwind label %L21
L63:
  invoke void @_Init_thread_footer(ptr @"static.59.0.guard")
          to label %L64 unwind label %L21
L64:
  br label %L25
L25:
  %t31 = invoke ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m6, ptr @"static.59.0")
          to label %L65 unwind label %L21
L65:
  invoke void @_CxxThrowException(ptr %m6, ptr @"_TI1?AUText@@")
          to label %L66 unwind label %L21
L66:
  unreachable
L21:
  %cs21 = catchswitch within none [label %L26] unwind to caller
L26:
  %cp26 = catchpad within %cs21 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v60]
  %t32 = load ptr, ptr %v60, align 8
  %t33 = load i32, ptr %t32, align 4
  call void @"?is@@YAXHH@Z"(i32 %t33, i32 2) [ "funclet"(token %cp26) ]
  catchret from %cp26 to label %L22
L22:
  %t34 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v61, i32 1)
          to label %L67 unwind label %L27
L67:
  store ptr %v61, ptr %v62, align 8
  %t35 = load ptr, ptr %v62, align 8
  %t36 = invoke ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m7, ptr %t35)
          to label %L68 unwind label %L27
L68:
  invoke void @_CxxThrowException(ptr %m7, ptr @"_TI1?AUText@@")
          to label %L69 unwind label %L27
L69:
  unreachable
L27:
  %cs27 = catchswitch within none [label %L29] unwind to caller
L29:
  %cp29 = catchpad within %cs27 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v63]
  %t37 = load ptr, ptr %v63, align 8
  %t38 = load i32, ptr %t37, align 4
  call void @"?is@@YAXHH@Z"(i32 %t38, i32 2) [ "funclet"(token %cp29) ]
  catchret from %cp29 to label %L28
L28:
  %t39 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v64, i32 1)
          to label %L70 unwind label %L30
L70:
  %t40 = load i32, ptr %v64, align 4
  %t41 = icmp ne i32 %t40, 0
  br i1 %t41, label %L32, label %L33
L32:
  br label %L34
L33:
  br label %L34
L34:
  %t42 = phi ptr [ %v64, %L32 ], [ %v64, %L33 ]
  %t43 = invoke ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m8, ptr %t42)
          to label %L71 unwind label %L30
L71:
  invoke void @_CxxThrowException(ptr %m8, ptr @"_TI1?AUText@@")
          to label %L72 unwind label %L30
L72:
  unreachable
L30:
  %cs30 = catchswitch within none [label %L35] unwind to caller
L35:
  %cp35 = catchpad within %cs30 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v65]
  %t44 = load ptr, ptr %v65, align 8
  %t45 = load i32, ptr %t44, align 4
  call void @"?is@@YAXHH@Z"(i32 %t45, i32 2) [ "funclet"(token %cp35) ]
  catchret from %cp35 to label %L31
L31:
  %t46 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v66, i32 1)
          to label %L73 unwind label %L36
L73:
  store ptr %v66, ptr %m9, align 8
  invoke void @"lambda.0"(ptr %m9)
          to label %L74 unwind label %L36
L74:
  br label %L37
L36:
  %cs36 = catchswitch within none [label %L38] unwind to caller
L38:
  %cp38 = catchpad within %cs36 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v67]
  %t47 = load ptr, ptr %v67, align 8
  %t48 = load i32, ptr %t47, align 4
  call void @"?is@@YAXHH@Z"(i32 %t48, i32 2) [ "funclet"(token %cp38) ]
  catchret from %cp38 to label %L37
L37:
  invoke void @"lambda.1"(ptr %m10)
          to label %L75 unwind label %L39
L75:
  br label %L40
L39:
  %cs39 = catchswitch within none [label %L41] unwind to caller
L41:
  %cp41 = catchpad within %cs39 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v69]
  %t49 = load ptr, ptr %v69, align 8
  %t50 = load i32, ptr %t49, align 4
  call void @"?is@@YAXHH@Z"(i32 %t50, i32 101) [ "funclet"(token %cp41) ]
  catchret from %cp41 to label %L40
L40:
  %t51 = invoke ptr @"??0Text@@QEAA@H@Z"(ptr %v70, i32 1)
          to label %L76 unwind label %L42
L76:
  store i32 1, ptr %m11, align 4
  invoke void @_CxxThrowException(ptr %m11, ptr @"_TI1H")
          to label %L77 unwind label %L44
L77:
  unreachable
L44:
  %cs44 = catchswitch within none [label %L46] unwind label %L42
L46:
  %cp46 = catchpad within %cs44 [ptr @"??_R0H@8", i32 0, ptr null]
  %t52 = invoke ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %m12, ptr %v70) [ "funclet"(token %cp46) ]
          to label %L78 unwind label %L42
L78:
  invoke void @_CxxThrowException(ptr %m12, ptr @"_TI1?AUText@@") [ "funclet"(token %cp46) ]
          to label %L79 unwind label %L42
L79:
  unreachable
L45:
  br label %L43
L42:
  %cs42 = catchswitch within none [label %L47] unwind to caller
L47:
  %cp47 = catchpad within %cs42 [ptr @"??_R0?AUText@@@8", i32 8, ptr %v72]
  %t53 = load ptr, ptr %v72, align 8
  %t54 = load i32, ptr %t53, align 4
  call void @"?is@@YAXHH@Z"(i32 %t54, i32 101) [ "funclet"(token %cp47) ]
  catchret from %cp47 to label %L43
L43:
  %t55 = load i32, ptr @"?failed@@3HA", align 4
  ret i32 %t55
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Text@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Text@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Moved@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Moved@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Const@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Const@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Const@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Const@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Const@@QEAA@$$QEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Const@@QEAA@$$QEBU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUText@@@8" = comdat any

@"??_R0?AUText@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUText@@\00" }, comdat

$"_CT??_R0?AUText@@@8??0Text@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUText@@@8??0Text@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUText@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Text@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUText@@" = comdat any

@"_CTA1?AUText@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUText@@@8??0Text@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUText@@" = comdat any

@"_TI1?AUText@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUText@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUMoved@@@8" = comdat any

@"??_R0?AUMoved@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUMoved@@\00" }, comdat

$"_CT??_R0?AUMoved@@@84" = comdat any

@"_CT??_R0?AUMoved@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUMoved@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1?AUMoved@@" = comdat any

@"_CTA1?AUMoved@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUMoved@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUMoved@@" = comdat any

@"_TI1?AUMoved@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUMoved@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0?AUConst@@@8" = comdat any

@"??_R0?AUConst@@@8" = linkonce_odr global { ptr, ptr, [12 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [12 x i8] c".?AUConst@@\00" }, comdat

$"_CT??_R0?AUConst@@@8??0Const@@QEAA@AEBU0@@Z4" = comdat any

@"_CT??_R0?AUConst@@@8??0Const@@QEAA@AEBU0@@Z4" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUConst@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Const@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA1?AUConst@@" = comdat any

@"_CTA1?AUConst@@" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUConst@@@8??0Const@@QEAA@AEBU0@@Z4" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1?AUConst@@" = comdat any

@"_TI1?AUConst@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1?AUConst@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

@"static.59.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.59.0.guard" = internal global i32 0, align 4

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

