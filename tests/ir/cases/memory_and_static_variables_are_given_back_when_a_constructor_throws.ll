target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3IA" = internal global i32 0, align 4

@"?made@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

@"?room@@3PADA" = internal global [512 x i8] zeroinitializer, align 1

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
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load atomic i32, ptr @"static.91.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.91.0.guard")
  %t4 = load atomic i32, ptr @"static.91.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v91 = getelementptr inbounds i8, ptr @"static.91.0", i64 0
  %t6 = load i32, ptr %v89, align 4
  %t7 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v91, i32 %t6)
          to label %L15 unwind label %L4
L15:
  %t8 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.91.0.guard")
  br label %L3
L3:
  %t9 = load atomic i32, ptr @"static.92.1.guard" unordered, align 4
  %t10 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp sgt i32 %t9, %t11
  br i1 %t12, label %L7, label %L9
L7:
  call void @_Init_thread_header(ptr @"static.92.1.guard")
  %t13 = load atomic i32, ptr @"static.92.1.guard" unordered, align 4
  %t14 = icmp eq i32 %t13, -1
  br i1 %t14, label %L8, label %L9
L8:
  %v92 = getelementptr inbounds i8, ptr @"static.92.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  %t15 = load i32, ptr %v89, align 4
  %t16 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v92, i32 %t15)
          to label %L16 unwind label %L10
L16:
  %t17 = getelementptr inbounds i8, ptr %v92, i64 4
  %t18 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t17, i32 3)
          to label %L17 unwind label %L11
L17:
  %t19 = getelementptr inbounds i8, ptr %v92, i64 4
  %t20 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"static.92.1.guard")
  br label %L9
L9:
  %t21 = load i32, ptr @"static.91.0", align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr @"static.92.1", i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  ret i32 %t27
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
  call void @"??1Part@@QEAA@XZ"(ptr %v92) [ "funclet"(token %cl11) ]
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
          to label %L66 unwind label %L15
L66:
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
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store i64 %t5, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 0, ptr %m0, align 8
  br label %L20
L20:
  %t10 = load i64, ptr %m0, align 8
  %t11 = icmp ult i64 %t10, %t5
  br i1 %t11, label %L21, label %L22
L21:
  %t12 = getelementptr inbounds [4 x i8], ptr %t9, i64 %t10
  %t13 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t12)
          to label %L67 unwind label %L19
L67:
  %t14 = add i64 %t10, 1
  store i64 %t14, ptr %m0, align 8
  br label %L20
L22:
  %t15 = icmp ne ptr %t9, null
  br i1 %t15, label %L23, label %L24
L23:
  %t16 = getelementptr inbounds i8, ptr %t9, i64 -8
  %t17 = load i64, ptr %t16, align 8
  store i64 %t17, ptr %m1, align 8
  br label %L25
L25:
  %t18 = load i64, ptr %m1, align 8
  %t19 = icmp ne i64 %t18, 0
  br i1 %t19, label %L26, label %L27
L26:
  %t20 = sub i64 %t18, 1
  store i64 %t20, ptr %m1, align 8
  %t21 = getelementptr inbounds [4 x i8], ptr %t9, i64 %t20
  call void @"??1Part@@QEAA@XZ"(ptr %t21)
  br label %L25
L27:
  %t22 = mul i64 %t17, 4
  %t23 = add i64 %t22, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t16, i64 %t23)
  br label %L24
L24:
  br label %L1
L4:
  %t24 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t24, i8 0, i64 8, i1 false)
  %t25 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t24, i32 1)
          to label %L68 unwind label %L28
L68:
  %t26 = getelementptr inbounds i8, ptr %t24, i64 4
  %t27 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t26, i32 2)
          to label %L69 unwind label %L29
L69:
  %t28 = getelementptr inbounds i8, ptr %t24, i64 4
  %t29 = icmp ne ptr %t24, null
  br i1 %t29, label %L31, label %L32
L31:
  %t30 = getelementptr inbounds i8, ptr %t24, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t30)
  call void @"??1Part@@QEAA@XZ"(ptr %t24)
  call void @"??3@YAXPEAX_K@Z"(ptr %t24, i64 8)
  br label %L32
L32:
  br label %L1
L5:
  %t31 = call i32 @"?count@@YAHH@Z"(i32 5)
  %t32 = call ptr @"??2@YAPEAX_KAEAUArena@@H@Z"(i64 4, ptr %v98, i32 %t31)
  %t33 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t32, i32 1)
          to label %L70 unwind label %L33
L70:
  br label %L1
L6:
  %t34 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t35 = sext i32 %t34 to i64
  %t36 = mul i64 %t35, 4
  %t37 = call ptr @"??_U@YAPEAX_KAEAUArena@@@Z"(i64 %t36, ptr %v98)
  store i64 0, ptr %m2, align 8
  br label %L35
L35:
  %t38 = load i64, ptr %m2, align 8
  %t39 = icmp ult i64 %t38, %t35
  br i1 %t39, label %L36, label %L37
L36:
  %t40 = getelementptr inbounds [4 x i8], ptr %t37, i64 %t38
  %t41 = invoke ptr @"??0Plain@@QEAA@XZ"(ptr %t40)
          to label %L71 unwind label %L34
L71:
  %t42 = add i64 %t38, 1
  store i64 %t42, ptr %m2, align 8
  br label %L35
L37:
  br label %L1
L7:
  %t43 = call ptr @"??2@YAPEAX_KAEAUArena@@@Z"(i64 4, ptr %v98)
  %t44 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t43, i32 1)
  br label %L1
L8:
  %t45 = call ptr @"??2Owned@@SAPEAX_K@Z"(i64 4)
  %t46 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t45, i32 1)
          to label %L72 unwind label %L38
L72:
  br label %L1
L9:
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 4
  %t49 = add i64 %t48, 8
  %t51 = call ptr @"??_UOwned@@SAPEAX_K@Z"(i64 %t49)
  store i64 %t47, ptr %t51, align 8
  %t52 = getelementptr inbounds i8, ptr %t51, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t52, i8 0, i64 8, i1 false)
  %t53 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t52, i32 1)
          to label %L73 unwind label %L39
L73:
  %t54 = getelementptr inbounds i8, ptr %t52, i64 4
  %t55 = invoke ptr @"??0Owned@@QEAA@H@Z"(ptr %t54, i32 2)
          to label %L74 unwind label %L40
L74:
  %t56 = getelementptr inbounds i8, ptr %t52, i64 4
  br label %L1
L10:
  %t57 = call i32 @"?count@@YAHH@Z"(i32 2)
  %t58 = call ptr @"??2Told@@SAPEAX_KPEBDH@Z"(i64 4, ptr @.str.0, i32 %t57)
  %t59 = invoke ptr @"??0Told@@QEAA@H@Z"(ptr %t58, i32 1)
          to label %L75 unwind label %L42
L75:
  br label %L1
L11:
  %t60 = call i32 @"?count@@YAHH@Z"(i32 4)
  %t61 = sext i32 %t60 to i64
  %t62 = mul i64 %t61, 4
  %t63 = add i64 %t62, 8
  %t64 = icmp ult i64 %t61, 2
  %t65 = select i1 %t64, i64 -1, i64 %t63
  %t66 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t65)
  store i64 %t61, ptr %t66, align 8
  %t67 = getelementptr inbounds i8, ptr %t66, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t67, i8 0, i64 8, i1 false)
  %t68 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t67, i32 1)
          to label %L76 unwind label %L43
L76:
  %t69 = getelementptr inbounds i8, ptr %t67, i64 4
  %t70 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t69, i32 2)
          to label %L77 unwind label %L44
L77:
  %t71 = getelementptr inbounds i8, ptr %t67, i64 4
  store i64 2, ptr %m3, align 8
  br label %L47
L47:
  %t72 = load i64, ptr %m3, align 8
  %t73 = icmp ult i64 %t72, %t61
  br i1 %t73, label %L48, label %L49
L48:
  %t74 = getelementptr inbounds [4 x i8], ptr %t67, i64 %t72
  call void @llvm.memset.p0.i64(ptr align 1 %t74, i8 0, i64 4, i1 false)
  %t75 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t74)
          to label %L78 unwind label %L46
L78:
  %t76 = add i64 %t72, 1
  store i64 %t76, ptr %m3, align 8
  br label %L47
L49:
  %t77 = icmp ne ptr %t67, null
  br i1 %t77, label %L50, label %L51
L50:
  %t78 = getelementptr inbounds i8, ptr %t67, i64 -8
  %t79 = load i64, ptr %t78, align 8
  store i64 %t79, ptr %m4, align 8
  br label %L52
L52:
  %t80 = load i64, ptr %m4, align 8
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %L53, label %L54
L53:
  %t82 = sub i64 %t80, 1
  store i64 %t82, ptr %m4, align 8
  %t83 = getelementptr inbounds [4 x i8], ptr %t67, i64 %t82
  call void @"??1Part@@QEAA@XZ"(ptr %t83)
  br label %L52
L54:
  %t84 = mul i64 %t79, 4
  %t85 = add i64 %t84, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t78, i64 %t85)
  br label %L51
L51:
  br label %L1
L12:
  %t86 = load i32, ptr @"?made@@3HA", align 4
  %t87 = icmp sgt i32 %t86, 100
  br i1 %t87, label %L55, label %L56
L55:
  %t88 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t89 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t88, i32 1)
          to label %L79 unwind label %L58
L79:
  %t90 = icmp ne ptr %t88, null
  br i1 %t90, label %L59, label %L60
L59:
  call void @"??1Part@@QEAA@XZ"(ptr %t88)
  call void @"??3@YAXPEAX_K@Z"(ptr %t88, i64 4)
  br label %L60
L60:
  br label %L57
L56:
  %t91 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t91, i8 0, i64 8, i1 false)
  %t92 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t91, i32 1)
          to label %L80 unwind label %L61
L80:
  %t93 = getelementptr inbounds i8, ptr %t91, i64 4
  %t94 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t93, i32 2)
          to label %L81 unwind label %L62
L81:
  %t95 = getelementptr inbounds i8, ptr %t91, i64 4
  %t96 = icmp ne ptr %t91, null
  br i1 %t96, label %L64, label %L65
L64:
  %t97 = getelementptr inbounds i8, ptr %t91, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t97)
  call void @"??1Part@@QEAA@XZ"(ptr %t91)
  call void @"??3@YAXPEAX_K@Z"(ptr %t91, i64 8)
  br label %L65
L65:
  br label %L57
L57:
  br label %L1
L13:
  %t98 = call i32 @"?kept@@YAHH@Z"(i32 1)
  call void @"?note@@YAXI@Z"(i32 %t98)
  br label %L1
L14:
  %t99 = call i32 @"?per_thread@@YAHH@Z"(i32 1)
  call void @"?note@@YAXI@Z"(i32 %t99)
  br label %L1
L1:
  ret void
L15:
  %cl15 = cleanuppad within none []
  call void @"??3@YAXPEAX@Z"(ptr %t1) [ "funclet"(token %cl15) ]
  cleanupret from %cl15 unwind to caller
L18:
  %cl18 = cleanuppad within none []
  call void @"??_V@YAXPEAX@Z"(ptr %t8) [ "funclet"(token %cl18) ]
  cleanupret from %cl18 unwind to caller
L19:
  %cl19 = cleanuppad within none []
  br label %L82
L82:
  %t100 = load i64, ptr %m0, align 8
  %t101 = icmp ne i64 %t100, 0
  br i1 %t101, label %L83, label %L84
L83:
  %t102 = sub i64 %t100, 1
  store i64 %t102, ptr %m0, align 8
  %t103 = mul i64 %t102, 4
  %t104 = getelementptr inbounds i8, ptr %t9, i64 %t103
  call void @"??1Part@@QEAA@XZ"(ptr %t104) [ "funclet"(token %cl19) ]
  br label %L82
L84:
  cleanupret from %cl19 unwind label %L18
L28:
  %cl28 = cleanuppad within none []
  call void @"??3@YAXPEAX@Z"(ptr %t24) [ "funclet"(token %cl28) ]
  cleanupret from %cl28 unwind to caller
L29:
  %cl29 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t24) [ "funclet"(token %cl29) ]
  cleanupret from %cl29 unwind label %L28
L33:
  %cl33 = cleanuppad within none []
  call void @"??3@YAXPEAXAEAUArena@@H@Z"(ptr %t32, ptr %v98, i32 %t31) [ "funclet"(token %cl33) ]
  cleanupret from %cl33 unwind to caller
L34:
  %cl34 = cleanuppad within none []
  call void @"??_V@YAXPEAXAEAUArena@@@Z"(ptr %t37, ptr %v98) [ "funclet"(token %cl34) ]
  cleanupret from %cl34 unwind to caller
L38:
  %cl38 = cleanuppad within none []
  call void @"??3Owned@@SAXPEAX_K@Z"(ptr %t45, i64 4) [ "funclet"(token %cl38) ]
  cleanupret from %cl38 unwind to caller
L39:
  %cl39 = cleanuppad within none []
  call void @"??_VOwned@@SAXPEAX@Z"(ptr %t51) [ "funclet"(token %cl39) ]
  cleanupret from %cl39 unwind to caller
L40:
  %cl40 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t52) [ "funclet"(token %cl40) ]
  cleanupret from %cl40 unwind label %L39
L42:
  %cl42 = cleanuppad within none []
  call void @"??3Told@@SAXPEAXPEBDH@Z"(ptr %t58, ptr @.str.0, i32 %t57) [ "funclet"(token %cl42) ]
  cleanupret from %cl42 unwind to caller
L43:
  %cl43 = cleanuppad within none []
  call void @"??_V@YAXPEAX@Z"(ptr %t66) [ "funclet"(token %cl43) ]
  cleanupret from %cl43 unwind to caller
L44:
  %cl44 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t67) [ "funclet"(token %cl44) ]
  cleanupret from %cl44 unwind label %L43
L46:
  %cl46 = cleanuppad within none []
  br label %L85
L85:
  %t105 = load i64, ptr %m3, align 8
  %t106 = icmp ne i64 %t105, 0
  br i1 %t106, label %L86, label %L87
L86:
  %t107 = sub i64 %t105, 1
  store i64 %t107, ptr %m3, align 8
  %t108 = mul i64 %t107, 4
  %t109 = getelementptr inbounds i8, ptr %t67, i64 %t108
  call void @"??1Part@@QEAA@XZ"(ptr %t109) [ "funclet"(token %cl46) ]
  br label %L85
L87:
  cleanupret from %cl46 unwind label %L43
L58:
  %cl58 = cleanuppad within none []
  call void @"??3@YAXPEAX@Z"(ptr %t88) [ "funclet"(token %cl58) ]
  cleanupret from %cl58 unwind to caller
L61:
  %cl61 = cleanuppad within none []
  call void @"??3@YAXPEAX@Z"(ptr %t91) [ "funclet"(token %cl61) ]
  cleanupret from %cl61 unwind to caller
L62:
  %cl62 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t91) [ "funclet"(token %cl62) ]
  cleanupret from %cl62 unwind label %L61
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

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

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

