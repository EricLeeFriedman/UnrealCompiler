target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3HA" = dso_local global i32 1, align 4

@"?live@@3HA" = dso_local global i32 0, align 4

@"?tries@@3HA" = dso_local global i32 0, align 4

@"?throw_at@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?object@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [64 x i8], align 32
  %v54 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  %t0 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.56.0.guard")
  %t4 = load atomic i32, ptr @"static.56.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v56 = getelementptr inbounds i8, ptr @"static.56.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 24, i1 false)
  store i32 1, ptr %v56, align 4
  %t6 = getelementptr inbounds i8, ptr %v56, i64 8
  store i64 0, ptr %m0, align 8
  %t7 = load i32, ptr %v54, align 4
  %t8 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr @"static.56.0.rt1", i32 %t7)
          to label %L10 unwind label %L7
L10:
  store i64 1, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr @"static.56.0.rt1", i64 4
  %t10 = load i32, ptr %v54, align 4
  %t11 = add nsw i32 %t10, 1
  %t12 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t9, i32 %t11)
          to label %L11 unwind label %L7
L11:
  store i64 2, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr @"static.56.0.rt1", i64 8
  %t14 = load i32, ptr %v54, align 4
  %t15 = add nsw i32 %t14, 2
  %t16 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t13, i32 %t15)
          to label %L12 unwind label %L7
L12:
  store i64 3, ptr %m0, align 8
  %t17 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"static.56.0.rt1", ptr %t6, align 8
  %t18 = getelementptr inbounds i8, ptr %t6, i64 8
  store i64 3, ptr %t18, align 8
  call void @_Init_thread_footer(ptr @"static.56.0.guard")
  br label %L5
L5:
  %t19 = getelementptr inbounds i8, ptr @"static.56.0", i64 8
  %t20 = invoke ptr @"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ"(ptr %t19)
          to label %L13 unwind label %L1
L13:
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  ret i32 %t24
L1:
  %cs1 = catchswitch within none [label %L8] unwind to caller
L8:
  %cp8 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v57]
  %t25 = load i32, ptr %v57, align 4
  %t26 = add nsw i32 50, %t25
  store i32 %t26, ptr %m1
  catchret from %cp8 to label %L9
L9:
  %t27 = load i32, ptr %m1
  ret i32 %t27
L2:
  unreachable
L6:
  %cl6 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.56.0.guard") [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L1
L7:
  %cl7 = cleanuppad within none []
  br label %L14
L14:
  %t28 = load i64, ptr %m0, align 8
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = sub i64 %t28, 1
  store i64 %t30, ptr %m0, align 8
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"static.56.0.rt1", i64 %t31
  call void @"??1Th@@QEAA@XZ"(ptr %t32) [ "funclet"(token %cl7) ]
  br label %L14
L16:
  cleanupret from %cl7 unwind label %L6
}

define dso_local i32 @"?list@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [64 x i8], align 32
  %v58 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  %t0 = load atomic i32, ptr @"static.60.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.60.1.guard")
  %t4 = load atomic i32, ptr @"static.60.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v60 = getelementptr inbounds i8, ptr @"static.60.1", i64 0
  store i64 0, ptr %m0, align 8
  %t6 = load i32, ptr %v58, align 4
  %t7 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr @"static.60.1.list", i32 %t6)
          to label %L10 unwind label %L7
L10:
  store i64 1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr @"static.60.1.list", i64 4
  %t9 = load i32, ptr %v58, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t8, i32 %t10)
          to label %L11 unwind label %L7
L11:
  store i64 2, ptr %m0, align 8
  %t12 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"static.60.1.list", ptr %v60, align 8
  %t13 = getelementptr inbounds i8, ptr %v60, i64 8
  store i64 2, ptr %t13, align 8
  call void @_Init_thread_footer(ptr @"static.60.1.guard")
  br label %L5
L5:
  %t14 = invoke ptr @"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ"(ptr @"static.60.1")
          to label %L12 unwind label %L1
L12:
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  ret i32 %t18
L1:
  %cs1 = catchswitch within none [label %L8] unwind to caller
L8:
  %cp8 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v61]
  %t19 = load i32, ptr %v61, align 4
  %t20 = add nsw i32 50, %t19
  store i32 %t20, ptr %m1
  catchret from %cp8 to label %L9
L9:
  %t21 = load i32, ptr %m1
  ret i32 %t21
L2:
  unreachable
L6:
  %cl6 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.60.1.guard") [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L1
L7:
  %cl7 = cleanuppad within none []
  br label %L13
L13:
  %t22 = load i64, ptr %m0, align 8
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %L14, label %L15
L14:
  %t24 = sub i64 %t22, 1
  store i64 %t24, ptr %m0, align 8
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr @"static.60.1.list", i64 %t25
  call void @"??1Th@@QEAA@XZ"(ptr %t26) [ "funclet"(token %cl7) ]
  br label %L13
L15:
  cleanupret from %cl7 unwind label %L6
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [64 x i8], align 32
  %v62 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load atomic i32, ptr @"static.64.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.64.2.guard")
  %t4 = load atomic i32, ptr @"static.64.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v64 = getelementptr inbounds i8, ptr @"static.64.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.64.2.list", i8 0, i64 24, i1 false)
  store i32 1, ptr @"static.64.2.list", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.64.2.list", i64 8
  store i64 0, ptr %m0, align 8
  %t7 = load i32, ptr %v62, align 4
  %t8 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr @"static.64.2.rt2", i32 %t7)
          to label %L11 unwind label %L7
L11:
  store i64 1, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr @"static.64.2.rt2", i64 4
  %t10 = load i32, ptr %v62, align 4
  %t11 = add nsw i32 %t10, 1
  %t12 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t9, i32 %t11)
          to label %L12 unwind label %L7
L12:
  store i64 2, ptr %m0, align 8
  %t13 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"static.64.2.rt2", ptr %t6, align 8
  %t14 = getelementptr inbounds i8, ptr %t6, i64 8
  store i64 2, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr @"static.64.2.list", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t15, i8 0, i64 24, i1 false)
  store i32 2, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 0, ptr %m1, align 8
  %t17 = load i32, ptr %v62, align 4
  %t18 = add nsw i32 %t17, 2
  %t19 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr @"static.64.2.rt3", i32 %t18)
          to label %L13 unwind label %L8
L13:
  store i64 1, ptr %m1, align 8
  %t20 = call i32 @atexit(ptr @"static.end.3")
  store ptr @"static.64.2.rt3", ptr %t16, align 8
  %t21 = getelementptr inbounds i8, ptr %t16, i64 8
  store i64 1, ptr %t21, align 8
  store ptr @"static.64.2.list", ptr %v64, align 8
  %t22 = getelementptr inbounds i8, ptr %v64, i64 8
  store i64 2, ptr %t22, align 8
  call void @_Init_thread_footer(ptr @"static.64.2.guard")
  br label %L5
L5:
  %t23 = invoke ptr @"?begin@?$initializer_list@USh@@@std@@QEBAPEBUSh@@XZ"(ptr @"static.64.2")
          to label %L14 unwind label %L1
L14:
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 24
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  %t28 = invoke ptr @"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ"(ptr %t27)
          to label %L15 unwind label %L1
L15:
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  ret i32 %t32
L1:
  %cs1 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v65]
  %t33 = load i32, ptr %v65, align 4
  %t34 = add nsw i32 50, %t33
  store i32 %t34, ptr %m2
  catchret from %cp9 to label %L10
L10:
  %t35 = load i32, ptr %m2
  ret i32 %t35
L2:
  unreachable
L6:
  %cl6 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.64.2.guard") [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L1
L7:
  %cl7 = cleanuppad within none []
  br label %L16
L16:
  %t36 = load i64, ptr %m0, align 8
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %L17, label %L18
L17:
  %t38 = sub i64 %t36, 1
  store i64 %t38, ptr %m0, align 8
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr @"static.64.2.rt2", i64 %t39
  call void @"??1Th@@QEAA@XZ"(ptr %t40) [ "funclet"(token %cl7) ]
  br label %L16
L18:
  cleanupret from %cl7 unwind label %L6
L8:
  %cl8 = cleanuppad within none []
  br label %L19
L19:
  %t41 = load i64, ptr %m1, align 8
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %L20, label %L21
L20:
  %t43 = sub i64 %t41, 1
  store i64 %t43, ptr %m1, align 8
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr @"static.64.2.rt3", i64 %t44
  call void @"??1Th@@QEAA@XZ"(ptr %t45) [ "funclet"(token %cl8) ]
  br label %L19
L21:
  cleanupret from %cl8 unwind label %L6
}

define dso_local i32 @"?mixed@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [64 x i8], align 32
  %v66 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load atomic i32, ptr @"static.68.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.68.3.guard")
  %t4 = load atomic i32, ptr @"static.68.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v68 = getelementptr inbounds i8, ptr @"static.68.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 32, i1 false)
  %t6 = load i32, ptr %v66, align 4
  %t7 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %v68, i32 %t6)
          to label %L16 unwind label %L6
L16:
  %t8 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  %t9 = load i32, ptr %v66, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t8, i32 %t10)
          to label %L17 unwind label %L7
L17:
  %t12 = getelementptr inbounds i8, ptr %t8, i64 4
  %t13 = load i32, ptr %v66, align 4
  %t14 = add nsw i32 %t13, 2
  %t15 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t12, i32 %t14)
          to label %L18 unwind label %L8
L18:
  %t16 = getelementptr inbounds i8, ptr %t8, i64 4
  %t17 = getelementptr inbounds i8, ptr %v68, i64 4
  %t18 = getelementptr inbounds i8, ptr %v68, i64 16
  store i64 0, ptr %m0, align 8
  %t19 = load i32, ptr %v66, align 4
  %t20 = add nsw i32 %t19, 3
  %t21 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr @"static.68.3.rt1", i32 %t20)
          to label %L19 unwind label %L11
L19:
  store i64 1, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr @"static.68.3.rt1", i64 4
  %t23 = load i32, ptr %v66, align 4
  %t24 = add nsw i32 %t23, 4
  %t25 = invoke ptr @"??0Th@@QEAA@H@Z"(ptr %t22, i32 %t24)
          to label %L20 unwind label %L11
L20:
  store i64 2, ptr %m0, align 8
  %t26 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"static.68.3.rt1", ptr %t18, align 8
  %t27 = getelementptr inbounds i8, ptr %t18, i64 8
  store i64 2, ptr %t27, align 8
  %t28 = call i32 @atexit(ptr @"static.end.5")
  call void @_Init_thread_footer(ptr @"static.68.3.guard")
  br label %L5
L5:
  %t29 = getelementptr inbounds i8, ptr @"static.68.3", i64 16
  %t30 = invoke ptr @"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ"(ptr %t29)
          to label %L21 unwind label %L1
L21:
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  ret i32 %t34
L1:
  %cs1 = catchswitch within none [label %L14] unwind to caller
L14:
  %cp14 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr %v69]
  %t35 = load i32, ptr %v69, align 4
  %t36 = add nsw i32 50, %t35
  store i32 %t36, ptr %m1
  catchret from %cp14 to label %L15
L15:
  %t37 = load i32, ptr %m1
  ret i32 %t37
L2:
  unreachable
L6:
  %cl6 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.68.3.guard") [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L1
L7:
  %cl7 = cleanuppad within none []
  call void @"??1Th@@QEAA@XZ"(ptr %v68) [ "funclet"(token %cl7) ]
  cleanupret from %cl7 unwind label %L6
L8:
  %cl8 = cleanuppad within none []
  call void @"??1Th@@QEAA@XZ"(ptr %t8) [ "funclet"(token %cl8) ]
  cleanupret from %cl8 unwind label %L7
L10:
  %cl10 = cleanuppad within none []
  %t38 = getelementptr inbounds i8, ptr %t17, i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t38) [ "funclet"(token %cl10) ]
  call void @"??1Th@@QEAA@XZ"(ptr %t17) [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind label %L7
L11:
  %cl11 = cleanuppad within none []
  br label %L22
L22:
  %t39 = load i64, ptr %m0, align 8
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %L23, label %L24
L23:
  %t41 = sub i64 %t39, 1
  store i64 %t41, ptr %m0, align 8
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr @"static.68.3.rt1", i64 %t42
  call void @"??1Th@@QEAA@XZ"(ptr %t43) [ "funclet"(token %cl11) ]
  br label %L22
L24:
  cleanupret from %cl11 unwind label %L10
}

define dso_local i32 @"?twice@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v72, align 4
  store i32 0, ptr @"?live@@3HA", align 4
  store i32 0, ptr @"?tries@@3HA", align 4
  %t0 = load i32, ptr %v72, align 4
  store i32 %t0, ptr @"?throw_at@@3HA", align 4
  store i32 1, ptr @"?order@@3HA", align 4
  %t1 = load ptr, ptr %v71, align 8
  %t2 = call i32 %t1(i32 3)
  store i32 %t2, ptr %v74, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v72, align 4
  %t6 = icmp ne i32 %t5, 9
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load i32, ptr @"?live@@3HA", align 4
  %t9 = sub nsw i32 0, %t8
  ret i32 %t9
L4:
  %t10 = load ptr, ptr %v71, align 8
  %t11 = call i32 %t10(i32 6)
  store i32 %t11, ptr %v75, align 4
  %t12 = load i32, ptr %v74, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = load i32, ptr %v75, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr @"?order@@3HA", align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?twice@@YAHP6AHH@ZH@Z"(ptr @"?object@@YAHH@Z", i32 3)
  %t1 = icmp ne i32 %t0, 805508
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?twice@@YAHP6AHH@ZH@Z"(ptr @"?list@@YAHH@Z", i32 2)
  %t3 = icmp ne i32 %t2, 105407
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?twice@@YAHP6AHH@ZH@Z"(ptr @"?nested@@YAHH@Z", i32 2)
  %t5 = icmp ne i32 %t4, 105408
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?twice@@YAHP6AHH@ZH@Z"(ptr @"?mixed@@YAHH@Z", i32 5)
  %t7 = icmp ne i32 %t6, 47355710
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  ret i32 0
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.56.0.rt1", i64 8
  call void @"??1Th@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr @"static.56.0.rt1", i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t1)
  call void @"??1Th@@QEAA@XZ"(ptr @"static.56.0.rt1")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.60.1.list", i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t0)
  call void @"??1Th@@QEAA@XZ"(ptr @"static.60.1.list")
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.64.2.rt2", i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t0)
  call void @"??1Th@@QEAA@XZ"(ptr @"static.64.2.rt2")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1Th@@QEAA@XZ"(ptr @"static.64.2.rt3")
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.68.3.rt1", i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t0)
  call void @"??1Th@@QEAA@XZ"(ptr @"static.68.3.rt1")
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.68.3", i64 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??1Th@@QEAA@XZ"(ptr %t1)
  call void @"??1Th@@QEAA@XZ"(ptr %t0)
  call void @"??1Th@@QEAA@XZ"(ptr @"static.68.3")
  ret void
}

define linkonce_odr dso_local ptr @"??0Th@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?tries@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?tries@@3HA", align 4
  %t5 = load i32, ptr @"?tries@@3HA", align 4
  %t6 = load i32, ptr @"?throw_at@@3HA", align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v36, align 4
  store i32 %t8, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t9 = load i32, ptr @"?live@@3HA", align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @"?live@@3HA", align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Th@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UTh@@@std@@QEBAPEBUTh@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Th@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  %t2 = load i32, ptr @"?order@@3HA", align 4
  %t3 = mul nsw i32 %t2, 7
  %t4 = srem i32 %t3, 10007
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?order@@3HA", align 4
  br label %L2
L2:
  %t8 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Th@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@USh@@@std@@QEBAPEBUSh@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@USh@@@std@@QEBAPEBUSh@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local void @_Init_thread_abort(ptr)

declare dso_local i32 @atexit(ptr)

declare i32 @__CxxFrameHandler3(...)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare void @_CxxThrowException(ptr, ptr)

@"static.56.0" = internal global [24 x i8] zeroinitializer, align 8

@"static.56.0.guard" = internal global i32 0, align 4

@"static.56.0.rt1" = internal global [12 x i8] zeroinitializer, align 4

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@"static.60.1" = internal global [16 x i8] zeroinitializer, align 8

@"static.60.1.guard" = internal global i32 0, align 4

@"static.60.1.list" = internal global [8 x i8] zeroinitializer, align 4

@"static.64.2" = internal global [16 x i8] zeroinitializer, align 8

@"static.64.2.guard" = internal global i32 0, align 4

@"static.64.2.list" = internal global [48 x i8] zeroinitializer, align 8

@"static.64.2.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.64.2.rt3" = internal global [4 x i8] zeroinitializer, align 4

@"static.68.3" = internal global [32 x i8] zeroinitializer, align 8

@"static.68.3.guard" = internal global i32 0, align 4

@"static.68.3.rt1" = internal global [8 x i8] zeroinitializer, align 4

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

