target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3IA" = internal global i32 0, align 4

@"?made@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

@"?room@@3PADA" = internal global [512 x i8] zeroinitializer, align 16

define dso_local void @"?note@@YAXI@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr @"?log@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v24, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?log@@3IA", align 4
  ret void
}

define dso_local ptr @"??2@YAPEAX_KAEAUArena@@H@Z"(i64 %a0, ptr %a1, i32 %a2) {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store i64 %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  store i32 %a2, ptr %v31, align 4
  %t0 = load i64, ptr %v29, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add i32 100, %t1
  %t3 = load i32, ptr %v31, align 4
  %t4 = add i32 %t2, %t3
  call void @"?note@@YAXI@Z"(i32 %t4)
  ret ptr @"?room@@3PADA"
}

define dso_local void @"??3@YAXPEAXAEAUArena@@H@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  store i32 %a2, ptr %v35, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = icmp eq ptr %t0, @"?room@@3PADA"
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v35, align 4
  %t5 = mul nsw i32 %t3, %t4
  %t6 = add i32 200, %t5
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ %t6, %L1 ], [ 1, %L2 ]
  call void @"?note@@YAXI@Z"(i32 %t7)
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v37 = alloca i64, align 8
  %v38 = alloca ptr, align 8
  store i64 %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  ret ptr @"?room@@3PADA"
}

define dso_local void @"??_V@YAXPEAXAEAUArena@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = icmp eq ptr %t0, @"?room@@3PADA"
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add i32 300, %t3
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 1, %L2 ]
  call void @"?note@@YAXI@Z"(i32 %t5)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KAEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca ptr, align 8
  store i64 %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  ret ptr @"?room@@3PADA"
}

define dso_local i32 @"?kept@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load atomic i32, ptr @"static.91.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.91.0.guard")
  %t4 = load atomic i32, ptr @"static.91.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v91 = getelementptr inbounds i8, ptr @"static.91.0", i64 0
  %t6 = load i32, ptr %v89, align 4
  %t7 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v91, i32 %t6)
          to label %L14 unwind label %L4
L14:
  %t8 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.91.0.guard")
  br label %L3
L3:
  %t9 = load atomic i32, ptr @"static.92.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.92.1.guard")
  %t13 = load atomic i32, ptr @"static.92.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L8, label %L9
L8:
  %v92 = getelementptr inbounds i8, ptr @"static.92.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  store i64 0, ptr %m0, align 8
  %t15 = load i32, ptr %v89, align 4
  %t16 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v92, i32 %t15)
          to label %L15 unwind label %L11
L15:
  store i64 1, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v92, i64 4
  %t18 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t17, i32 3)
          to label %L16 unwind label %L11
L16:
  store i64 2, ptr %m0, align 8
  %t19 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"static.92.1.guard")
  br label %L9
L9:
  %t20 = load i32, ptr @"static.91.0", align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr @"static.92.1", i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
L4:
  %cl4 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.91.0.guard") [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind to caller
L10:
  %cl10 = cleanuppad within none []
  call void @_Init_thread_abort(ptr @"static.92.1.guard") [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind to caller
L11:
  %cl11 = cleanuppad within none []
  br label %L17
L17:
  %t27 = load i64, ptr %m0, align 8
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = sub i64 %t27, 1
  store i64 %t29, ptr %m0, align 8
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v92, i64 %t30
  call void @"??1Part@@QEAA@XZ"(ptr %t31) [ "funclet"(token %cl11) ]
  br label %L17
L19:
  cleanupret from %cl11 unwind label %L10
}

define dso_local i32 @"?per_thread@@YAHH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.95.2")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.95.2.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v95 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = load i32, ptr %v93, align 4
  %t7 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v95, i32 %t6)
          to label %L6 unwind label %L3
L6:
  %t8 = call i32 @__tlregdtor(ptr @"static.end.2")
  br label %L2
L2:
  %t9 = call ptr @llvm.threadlocal.address.p0(ptr @"static.95.2")
  %t10 = load i32, ptr %t9, align 4
  ret i32 %t10
L3:
  %cl3 = cleanuppad within none []
  atomicrmw and ptr %t1, i32 -2 monotonic, align 4
  cleanupret from %cl3 unwind to caller
}

define dso_local void @"?use@@YAXH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  %v98 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 7, ptr %v98, align 4
  %t0 = load i32, ptr %v96, align 4
  switch i32 %t0, label %L1 [
    i32 0, label %L2
    i32 1, label %L3
    i32 2, label %L4
    i32 3, label %L5
    i32 4, label %L6
    i32 5, label %L7
    i32 6, label %L8
    i32 7, label %L9
    i32 8, label %L10
    i32 9, label %L11
    i32 10, label %L12
    i32 11, label %L13
    i32 12, label %L14
  ]
L2:
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t2 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t1, i32 1)
          to label %L64 unwind label %L15
L64:
  %t3 = icmp ne ptr %t1, null
  br i1 %t3, label %L16, label %L17
L16:
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4)
  br label %L17
L17:
  br label %L1
L3:
  %t4 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = add i64 %t6, 8
  %t8 = icmp ugt i64 %t5, 4611686018427387901
  %t9 = select i1 %t8, i64 -1, i64 %t7
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i64 %t5, ptr %t10, align 8
  store i64 0, ptr %m0, align 8
  br label %L20
L20:
  %t12 = load i64, ptr %m0, align 8
  %t13 = icmp ult i64 %t12, %t5
  br i1 %t13, label %L21, label %L22
L21:
  %t14 = getelementptr inbounds [4 x i8], ptr %t11, i64 %t12
  %t15 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t14)
          to label %L65 unwind label %L19
L65:
  %t16 = add i64 %t12, 1
  store i64 %t16, ptr %m0, align 8
  br label %L20
L22:
  %t17 = icmp ne ptr %t11, null
  br i1 %t17, label %L23, label %L24
L23:
  %t18 = getelementptr inbounds i8, ptr %t11, i64 -8
  %t19 = load i64, ptr %t18, align 8
  store i64 %t19, ptr %m1, align 8
  br label %L25
L25:
  %t20 = load i64, ptr %m1, align 8
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %L26, label %L27
L26:
  %t22 = sub i64 %t20, 1
  store i64 %t22, ptr %m1, align 8
  %t23 = getelementptr inbounds [4 x i8], ptr %t11, i64 %t22
  call void @"??1Part@@QEAA@XZ"(ptr %t23)
  br label %L25
L27:
  %t24 = mul i64 %t19, 4
  %t25 = add i64 %t24, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t18, i64 %t25)
  br label %L24
L24:
  br label %L1
L4:
  %t26 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t26, i8 0, i64 8, i1 false)
  %t27 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t26, i32 1)
          to label %L66 unwind label %L28
L66:
  %t28 = getelementptr inbounds i8, ptr %t26, i64 4
  %t29 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t28, i32 2)
          to label %L67 unwind label %L29
L67:
  %t30 = getelementptr inbounds i8, ptr %t26, i64 4
  %t31 = icmp ne ptr %t26, null
  br i1 %t31, label %L31, label %L32
L31:
  %t32 = getelementptr inbounds i8, ptr %t26, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t32)
  call void @"??1Part@@QEAA@XZ"(ptr %t26)
  call void @"??3@YAXPEAX_K@Z"(ptr %t26, i64 8)
  br label %L32
L32:
  br label %L1
L5:
  %t33 = call i32 @"?count@@YAHH@Z"(i32 5)
  %t34 = call ptr @"??2@YAPEAX_KAEAUArena@@H@Z"(i64 4, ptr %v98, i32 %t33)
  %t35 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t34, i32 1)
          to label %L68 unwind label %L33
L68:
  br label %L1
L6:
  %t36 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 4
  %t39 = icmp ugt i64 %t37, 4611686018427387903
  %t40 = select i1 %t39, i64 -1, i64 %t38
  %t41 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %t40, ptr %v98)
  store i64 0, ptr %m2, align 8
  br label %L35
L35:
  %t42 = load i64, ptr %m2, align 8
  %t43 = icmp ult i64 %t42, %t37
  br i1 %t43, label %L36, label %L37
L36:
  %t44 = getelementptr inbounds [4 x i8], ptr %t41, i64 %t42
  %t45 = invoke ptr @"??0Plain@@QEAA@XZ"(ptr %t44)
          to label %L69 unwind label %L34
L69:
  %t46 = add i64 %t42, 1
  store i64 %t46, ptr %m2, align 8
  br label %L35
L37:
  br label %L1
L7:
  %t47 = call ptr @"??2@YAPEAX_KAEAUArena@@@Z"(i64 4, ptr %v98)
  %t48 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t47, i32 1)
  br label %L1
L8:
  %t49 = call ptr @"??2Owned@@SAPEAX_K@Z"(i64 4)
  %t50 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t49, i32 1)
          to label %L70 unwind label %L38
L70:
  br label %L1
L9:
  %t51 = sext i32 2 to i64
  %t52 = call ptr @"??_UOwned@@SAPEAX_K@Z"(i64 16)
  %t53 = getelementptr inbounds i8, ptr %t52, i64 8
  store i64 2, ptr %t52, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t53, i8 0, i64 8, i1 false)
  store i64 0, ptr %m3, align 8
  %t54 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t53, i32 1)
          to label %L71 unwind label %L40
L71:
  store i64 1, ptr %m3, align 8
  %t55 = getelementptr inbounds i8, ptr %t53, i64 4
  %t56 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t55, i32 2)
          to label %L72 unwind label %L40
L72:
  store i64 2, ptr %m3, align 8
  br label %L1
L10:
  %t57 = call i32 @"?count@@YAHH@Z"(i32 2)
  %t58 = call ptr @"??2Told@@SAPEAX_KPEBDH@Z"(i64 4, ptr @.str.0, i32 %t57)
  %t59 = invoke ptr @"??0Told@@QEAA@H@Z"(ptr %t58, i32 1)
          to label %L73 unwind label %L41
L73:
  br label %L1
L11:
  %t60 = call i32 @"?count@@YAHH@Z"(i32 4)
  %t61 = sext i32 %t60 to i64
  %t62 = mul i64 %t61, 4
  %t63 = add i64 %t62, 8
  %t64 = icmp ugt i64 %t61, 4611686018427387901
  %t65 = select i1 %t64, i64 -1, i64 %t63
  %t66 = icmp ult i64 %t61, 2
  %t67 = select i1 %t66, i64 -1, i64 %t65
  %t68 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t67)
  %t69 = getelementptr inbounds i8, ptr %t68, i64 8
  store i64 %t61, ptr %t68, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t69, i8 0, i64 8, i1 false)
  store i64 0, ptr %m4, align 8
  %t70 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t69, i32 1)
          to label %L74 unwind label %L43
L74:
  store i64 1, ptr %m4, align 8
  %t71 = getelementptr inbounds i8, ptr %t69, i64 4
  %t72 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t71, i32 2)
          to label %L75 unwind label %L43
L75:
  store i64 2, ptr %m4, align 8
  %t73 = sub i64 %t61, 2
  %t74 = getelementptr inbounds i8, ptr %t69, i64 8
  store i64 0, ptr %m5, align 8
  br label %L45
L45:
  %t75 = load i64, ptr %m5, align 8
  %t76 = icmp ult i64 %t75, %t73
  br i1 %t76, label %L46, label %L47
L46:
  %t77 = getelementptr inbounds [4 x i8], ptr %t74, i64 %t75
  call void @llvm.memset.p0.i64(ptr align 1 %t77, i8 0, i64 4, i1 false)
  %t78 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t77)
          to label %L76 unwind label %L44
L76:
  %t79 = add i64 %t75, 1
  store i64 %t79, ptr %m5, align 8
  br label %L45
L47:
  %t80 = icmp ne ptr %t69, null
  br i1 %t80, label %L48, label %L49
L48:
  %t81 = getelementptr inbounds i8, ptr %t69, i64 -8
  %t82 = load i64, ptr %t81, align 8
  store i64 %t82, ptr %m6, align 8
  br label %L50
L50:
  %t83 = load i64, ptr %m6, align 8
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %L51, label %L52
L51:
  %t85 = sub i64 %t83, 1
  store i64 %t85, ptr %m6, align 8
  %t86 = getelementptr inbounds [4 x i8], ptr %t69, i64 %t85
  call void @"??1Part@@QEAA@XZ"(ptr %t86)
  br label %L50
L52:
  %t87 = mul i64 %t82, 4
  %t88 = add i64 %t87, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t81, i64 %t88)
  br label %L49
L49:
  br label %L1
L12:
  %t89 = load i32, ptr @"?made@@3HA", align 4
  %t90 = icmp sgt i32 %t89, 100
  br i1 %t90, label %L53, label %L54
L53:
  %t91 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t92 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t91, i32 1)
          to label %L77 unwind label %L56
L77:
  %t93 = icmp ne ptr %t91, null
  br i1 %t93, label %L57, label %L58
L57:
  call void @"??1Part@@QEAA@XZ"(ptr %t91)
  call void @"??3@YAXPEAX_K@Z"(ptr %t91, i64 4)
  br label %L58
L58:
  br label %L55
L54:
  %t94 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t94, i8 0, i64 8, i1 false)
  %t95 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t94, i32 1)
          to label %L78 unwind label %L59
L78:
  %t96 = getelementptr inbounds i8, ptr %t94, i64 4
  %t97 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t96, i32 2)
          to label %L79 unwind label %L60
L79:
  %t98 = getelementptr inbounds i8, ptr %t94, i64 4
  %t99 = icmp ne ptr %t94, null
  br i1 %t99, label %L62, label %L63
L62:
  %t100 = getelementptr inbounds i8, ptr %t94, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t100)
  call void @"??1Part@@QEAA@XZ"(ptr %t94)
  call void @"??3@YAXPEAX_K@Z"(ptr %t94, i64 8)
  br label %L63
L63:
  br label %L55
L55:
  br label %L1
L13:
  %t101 = call i32 @"?kept@@YAHH@Z"(i32 1)
  call void @"?note@@YAXI@Z"(i32 %t101)
  br label %L1
L14:
  %t102 = call i32 @"?per_thread@@YAHH@Z"(i32 1)
  call void @"?note@@YAXI@Z"(i32 %t102)
  br label %L1
L1:
  ret void
L15:
  %cl15 = cleanuppad within none []
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 4) [ "funclet"(token %cl15) ]
  cleanupret from %cl15 unwind to caller
L18:
  %cl18 = cleanuppad within none []
  call void @"??_V@YAXPEAX_K@Z"(ptr %t10, i64 %t9) [ "funclet"(token %cl18) ]
  cleanupret from %cl18 unwind to caller
L19:
  %cl19 = cleanuppad within none []
  br label %L80
L80:
  %t103 = load i64, ptr %m0, align 8
  %t104 = icmp ne i64 %t103, 0
  br i1 %t104, label %L81, label %L82
L81:
  %t105 = sub i64 %t103, 1
  store i64 %t105, ptr %m0, align 8
  %t106 = mul i64 %t105, 4
  %t107 = getelementptr inbounds i8, ptr %t11, i64 %t106
  call void @"??1Part@@QEAA@XZ"(ptr %t107) [ "funclet"(token %cl19) ]
  br label %L80
L82:
  cleanupret from %cl19 unwind label %L18
L28:
  %cl28 = cleanuppad within none []
  call void @"??3@YAXPEAX_K@Z"(ptr %t26, i64 8) [ "funclet"(token %cl28) ]
  cleanupret from %cl28 unwind to caller
L29:
  %cl29 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t26) [ "funclet"(token %cl29) ]
  cleanupret from %cl29 unwind label %L28
L33:
  %cl33 = cleanuppad within none []
  call void @"??3@YAXPEAXAEAUArena@@H@Z"(ptr %t34, ptr %v98, i32 %t33) [ "funclet"(token %cl33) ]
  cleanupret from %cl33 unwind to caller
L34:
  %cl34 = cleanuppad within none []
  call void @"??_V@YAXPEAXAEAUArena@@@Z"(ptr %t41, ptr %v98) [ "funclet"(token %cl34) ]
  cleanupret from %cl34 unwind to caller
L38:
  %cl38 = cleanuppad within none []
  call void @"??3Owned@@SAXPEAX_K@Z"(ptr %t49, i64 4) [ "funclet"(token %cl38) ]
  cleanupret from %cl38 unwind to caller
L39:
  %cl39 = cleanuppad within none []
  call void @"??_VOwned@@SAXPEAX@Z"(ptr %t52) [ "funclet"(token %cl39) ]
  cleanupret from %cl39 unwind to caller
L40:
  %cl40 = cleanuppad within none []
  br label %L83
L83:
  %t108 = load i64, ptr %m3, align 8
  %t109 = icmp ne i64 %t108, 0
  br i1 %t109, label %L84, label %L85
L84:
  %t110 = sub i64 %t108, 1
  store i64 %t110, ptr %m3, align 8
  %t111 = mul i64 %t110, 4
  %t112 = getelementptr inbounds i8, ptr %t53, i64 %t111
  call void @"??1Part@@QEAA@XZ"(ptr %t112) [ "funclet"(token %cl40) ]
  br label %L83
L85:
  cleanupret from %cl40 unwind label %L39
L41:
  %cl41 = cleanuppad within none []
  call void @"??3Told@@SAXPEAXPEBDH@Z"(ptr %t58, ptr @.str.0, i32 %t57) [ "funclet"(token %cl41) ]
  cleanupret from %cl41 unwind to caller
L42:
  %cl42 = cleanuppad within none []
  call void @"??_V@YAXPEAX_K@Z"(ptr %t68, i64 %t67) [ "funclet"(token %cl42) ]
  cleanupret from %cl42 unwind to caller
L43:
  %cl43 = cleanuppad within none []
  br label %L86
L86:
  %t113 = load i64, ptr %m4, align 8
  %t114 = icmp ne i64 %t113, 0
  br i1 %t114, label %L87, label %L88
L87:
  %t115 = sub i64 %t113, 1
  store i64 %t115, ptr %m4, align 8
  %t116 = mul i64 %t115, 4
  %t117 = getelementptr inbounds i8, ptr %t69, i64 %t116
  call void @"??1Part@@QEAA@XZ"(ptr %t117) [ "funclet"(token %cl43) ]
  br label %L86
L88:
  cleanupret from %cl43 unwind label %L42
L44:
  %cl44 = cleanuppad within none []
  br label %L89
L89:
  %t118 = load i64, ptr %m5, align 8
  %t119 = icmp ne i64 %t118, 0
  br i1 %t119, label %L90, label %L91
L90:
  %t120 = sub i64 %t118, 1
  store i64 %t120, ptr %m5, align 8
  %t121 = mul i64 %t120, 4
  %t122 = getelementptr inbounds i8, ptr %t74, i64 %t121
  call void @"??1Part@@QEAA@XZ"(ptr %t122) [ "funclet"(token %cl44) ]
  br label %L89
L91:
  cleanupret from %cl44 unwind label %L43
L56:
  %cl56 = cleanuppad within none []
  call void @"??3@YAXPEAX_K@Z"(ptr %t91, i64 4) [ "funclet"(token %cl56) ]
  cleanupret from %cl56 unwind to caller
L59:
  %cl59 = cleanuppad within none []
  call void @"??3@YAXPEAX_K@Z"(ptr %t94, i64 8) [ "funclet"(token %cl59) ]
  cleanupret from %cl59 unwind to caller
L60:
  %cl60 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t94) [ "funclet"(token %cl60) ]
  cleanupret from %cl60 unwind label %L59
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  store i32 0, ptr %v100, align 4
  store i32 0, ptr %v101, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v101, align 4
  %t1 = icmp slt i32 %t0, 13
  br i1 %t1, label %L2, label %L4
L2:
  store i32 1, ptr %v102, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v102, align 4
  %t3 = icmp sle i32 %t2, 6
  br i1 %t3, label %L6, label %L8
L6:
  store i32 0, ptr @"?log@@3IA", align 4
  store i32 0, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr %v102, align 4
  store i32 %t4, ptr @"?throw_at@@3HA", align 4
  %t5 = load i32, ptr %v101, align 4
  invoke void @"?use@@YAXH@Z"(i32 %t5)
          to label %L12 unwind label %L9
L12:
  br label %L10
L9:
  %cs9 = catchswitch within none [label %L11] unwind to caller
L11:
  %cp11 = catchpad within %cs9 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXI@Z"(i32 2) [ "funclet"(token %cp11) ]
  catchret from %cp11 to label %L10
L10:
  %t6 = load i32, ptr %v100, align 4
  %t7 = mul i32 %t6, 131
  %t8 = load i32, ptr @"?log@@3IA", align 4
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v100, align 4
  br label %L7
L7:
  %t10 = load i32, ptr %v102, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v102, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t12 = load i32, ptr %v101, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v101, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v100, align 4
  %t15 = and i32 %t14, 16777215
  ret i32 %t15
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Part@@QEAA@XZ"(ptr @"static.91.0")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.92.1", i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  call void @"??1Part@@QEAA@XZ"(ptr @"static.92.1")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1Part@@QEAA@XZ"(ptr @"static.95.2")
  ret void
}

define linkonce_odr dso_local ptr @"??0Part@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?start@Part@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  invoke void @"?note@@YAXI@Z"(i32 %t1)
          to label %L3 unwind label %L1
L3:
  br label %L2
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
L1:
  %cl1 = cleanuppad within none []
  call void @__std_terminate() [ "funclet"(token %cl1) ]
  unreachable
}

$"??1Part@@QEAA@XZ" = comdat any

define internal i32 @"?count@@YAHH@Z"(i32 %a0) {
L0:
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?start@Part@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?throw_at@@3HA", align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t7, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2Owned@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v66 = alloca i64, align 8
  store i64 %a0, ptr %v66, align 8
  ret ptr @"?room@@3PADA"
}

$"??2Owned@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@H@Z"(ptr %this, i32 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v64, align 4
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Owned@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UOwned@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v71 = alloca i64, align 8
  store i64 %a0, ptr %v71, align 8
  ret ptr @"?room@@3PADA"
}

$"??_UOwned@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Told@@SAPEAX_KPEBDH@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v79 = alloca i64, align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  store i64 %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  store i32 %a2, ptr %v81, align 4
  ret ptr @"?room@@3PADA"
}

$"??2Told@@SAPEAX_KPEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Told@@QEAA@H@Z"(ptr %this, i32 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v77, align 4
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Told@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??3Owned@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i64, align 8
  store ptr %a0, ptr %v68, align 8
  store i64 %a1, ptr %v69, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = icmp eq ptr %t0, @"?room@@3PADA"
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i64, ptr %v69, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add i32 400, %t3
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 1, %L2 ]
  call void @"?note@@YAXI@Z"(i32 %t5)
  ret void
}

$"??3Owned@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??_VOwned@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = icmp eq ptr %t0, @"?room@@3PADA"
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 500, %L1 ], [ 1, %L2 ]
  call void @"?note@@YAXI@Z"(i32 %t2)
  ret void
}

$"??_VOwned@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??3Told@@SAXPEAXPEBDH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  store i32 %a2, ptr %v85, align 4
  %t0 = load ptr, ptr %v83, align 8
  %t1 = icmp eq ptr %t0, @"?room@@3PADA"
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v84, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = load i32, ptr %v85, align 4
  %t7 = sext i8 %t5 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = add i32 600, %t8
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ %t9, %L1 ], [ 1, %L2 ]
  call void @"?note@@YAXI@Z"(i32 %t10)
  ret void
}

$"??3Told@@SAXPEAXPEBDH@Z" = comdat any

define linkonce_odr dso_local void @"?start@Part@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = load i32, ptr @"?throw_at@@3HA", align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t5, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"?start@Part@@QEAAXXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local void @_Init_thread_abort(ptr)

declare dso_local i32 @atexit(ptr)

declare dso_local i32 @__tlregdtor(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare i32 @__CxxFrameHandler3(...)

declare void @__std_terminate()

declare void @_CxxThrowException(ptr, ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@"static.91.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.91.0.guard" = internal global i32 0, align 4

@"static.92.1" = internal global [8 x i8] zeroinitializer, align 4

@"static.92.1.guard" = internal global i32 0, align 4

@"static.95.2" = internal thread_local global [4 x i8] zeroinitializer, align 4

@"static.95.2.thread" = internal thread_local global i32 0, align 4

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

