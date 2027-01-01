target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?table@@3QBUTable@@B", i8 0, i64 240, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 40
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 88
  store i32 -1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 136
  store i32 -1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 184
  store i32 -1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 232
  store i32 -1, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?table@@3QBUTable@@B", i8 0, i64 48, i1 false)
  %t5 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 40
  store i32 -1, ptr %t5, align 4
  store ptr @.str.0, ptr @"?table@@3QBUTable@@B", align 8
  %t6 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 8
  store { ptr, i32, i32, i32 } { ptr @"??_9Ma@@$BA@AA", i32 0, i32 0, i32 0 }, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 32
  store { i32, i32, i32 } { i32 40, i32 0, i32 0 }, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 48
  call void @llvm.memset.p0.i64(ptr align 8 %t8, i8 0, i64 48, i1 false)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 40
  store i32 -1, ptr %t9, align 4
  store ptr @.str.1, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  store { ptr, i32, i32, i32 } { ptr @"??_9Me@@$BA@AA", i32 0, i32 16, i32 4 }, ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 32
  store { i32, i32, i32 } { i32 8, i32 0, i32 0 }, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 96
  call void @llvm.memset.p0.i64(ptr align 8 %t12, i8 0, i64 48, i1 false)
  %t13 = getelementptr inbounds i8, ptr %t12, i64 40
  store i32 -1, ptr %t13, align 4
  store ptr @.str.2, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t12, i64 8
  store { ptr, i32, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 16, i32 0, i32 0 }, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %t12, i64 32
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 144
  call void @llvm.memset.p0.i64(ptr align 8 %t16, i8 0, i64 48, i1 false)
  %t17 = getelementptr inbounds i8, ptr %t16, i64 40
  store i32 -1, ptr %t17, align 4
  store ptr @.str.3, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %t16, i64 8
  store { ptr, i32, i32, i32 } { ptr @"?w@Mu@@QEAAHXZ", i32 0, i32 0, i32 0 }, ptr %t18, align 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 32
  store { i32, i32, i32 } { i32 24, i32 0, i32 0 }, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 192
  call void @llvm.memset.p0.i64(ptr align 8 %t20, i8 0, i64 48, i1 false)
  %t21 = getelementptr inbounds i8, ptr %t20, i64 40
  store i32 -1, ptr %t21, align 4
  store ptr @.str.4, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t20, i64 8
  store { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, ptr %t22, align 8
  %t23 = getelementptr inbounds i8, ptr %t20, i64 32
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %t23, align 4
  ret void
}

@"?table@@3QBUTable@@B" = dso_local global [240 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00", align 16

@"?gc@@3P8Mc@@EAAHXZEQ1@" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?k@Mb@@QEAAHXZ", [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8

@"?ge@@3P8Me@@EAAHXZEQ1@" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?e@Md@@QEAAHXZ", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.1"() {
L0:
  store { i32, i32 } { i32 8, i32 0 }, ptr @"?gd@@3PEQMe@@HEQ1@", align 4
  ret void
}

@"?gd@@3PEQMe@@HEQ1@" = dso_local global [8 x i8] c"\00\00\00\00\FF\FF\FF\FF", align 4

@"?gs@@3P8Ma@@EAAHXZEQ1@" = dso_local global ptr null, align 8

$"?gi@@3PAP8Mc@@EAAHXZA" = comdat any

@"?gi@@3PAP8Mc@@EAAHXZA" = linkonce_odr dso_local global <{ ptr, [8 x i8], ptr, [24 x i8] }> <{ ptr @"??_9Ma@@$BA@AA", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_9Mb@@$BA@AA", [24 x i8] c"\10\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, comdat, align 16

define internal void @"global.init.2"() {
L0:
  store { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, ptr @"?hold@@3UHold@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?hold@@3UHold@@A", i64 16
  store { i32, i32 } { i32 -8, i32 0 }, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?hold@@3UHold@@A", i64 24
  store i32 3, ptr %t1, align 4
  ret void
}

@"?hold@@3UHold@@A" = dso_local global [32 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00", align 8

@"?holds@@3PAUHold@@A" = dso_local global <{ ptr, [56 x i8] }> <{ ptr @"??_9Md@@$BA@AA", [56 x i8] c"\00\00\00\00\04\00\00\00\F8\FF\FF\FF\00\00\00\00\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\09\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?u_a@@YAHH@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  %v49 = alloca [64 x i8], align 8
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = call ptr @"??0Mu@@QEAA@XZ"(ptr %v49, i32 1)
  store i32 0, ptr %v50, align 4
  %t1 = load i32, ptr %v47, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 48
  %t4 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load { ptr, i32, i32, i32 }, ptr %t5, align 8
  %t7 = extractvalue { ptr, i32, i32, i32 } %t6, 0
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i32, ptr %v47, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 48
  %t12 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load { ptr, i32, i32, i32 }, ptr %t13, align 8
  %t15 = extractvalue { ptr, i32, i32, i32 } %t14, 0
  %t16 = extractvalue { ptr, i32, i32, i32 } %t14, 1
  %t17 = extractvalue { ptr, i32, i32, i32 } %t14, 3
  %t18 = extractvalue { ptr, i32, i32, i32 } %t14, 2
  %t19 = icmp ne i32 %t17, 0
  br i1 %t19, label %L3, label %L4
L3:
  %t20 = getelementptr inbounds i8, ptr %v49, i32 %t18
  %t21 = load ptr, ptr %t20, align 8
  %t22 = ashr exact i32 %t17, 2
  %t23 = getelementptr inbounds i32, ptr %t21, i32 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %t20, i32 %t24
  br label %L4
L4:
  %t26 = phi ptr [ %v49, %L1 ], [ %t25, %L3 ]
  %t27 = getelementptr inbounds i8, ptr %t26, i32 %t16
  %t28 = call i32 %t15(ptr %t27)
  store i32 %t28, ptr %v50, align 4
  br label %L2
L2:
  %t29 = load i32, ptr %v47, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = mul i64 %t30, 48
  %t32 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 32
  %t34 = load { i32, i32, i32 }, ptr %t33, align 4
  %t35 = extractvalue { i32, i32, i32 } %t34, 2
  %t36 = icmp ne i32 %t35, -1
  br i1 %t36, label %L5, label %L6
L5:
  %t37 = load i32, ptr %v47, align 4
  %t38 = sext i32 %t37 to i64
  %t39 = mul i64 %t38, 48
  %t40 = getelementptr inbounds i8, ptr @"?table@@3QBUTable@@B", i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 32
  %t42 = load { i32, i32, i32 }, ptr %t41, align 4
  %t43 = extractvalue { i32, i32, i32 } %t42, 2
  %t44 = extractvalue { i32, i32, i32 } %t42, 1
  %t45 = icmp ne i32 %t43, 0
  br i1 %t45, label %L7, label %L8
L7:
  %t46 = getelementptr inbounds i8, ptr %v49, i32 %t44
  %t47 = load ptr, ptr %t46, align 8
  %t48 = ashr exact i32 %t43, 2
  %t49 = getelementptr inbounds i32, ptr %t47, i32 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = getelementptr inbounds i8, ptr %t46, i32 %t50
  br label %L8
L8:
  %t52 = phi ptr [ %v49, %L5 ], [ %t51, %L7 ]
  %t53 = extractvalue { i32, i32, i32 } %t42, 0
  %t54 = getelementptr inbounds i8, ptr %t52, i32 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 100
  %t57 = load i32, ptr %v50, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v50, align 4
  br label %L6
L6:
  %t59 = load i32, ptr %v50, align 4
  ret i32 %t59
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %v58 = alloca [40 x i8], align 8
  %v59 = alloca [56 x i8], align 8
  store ptr @"??_7Ma@@6B@", ptr %v58, align 8
  %t0 = getelementptr inbounds i8, ptr %v58, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v58, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v58, align 8
  %t3 = getelementptr inbounds i8, ptr %v58, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v58, i64 32
  store i32 4, ptr %t4, align 4
  %t5 = call ptr @"??0Me@@QEAA@XZ"(ptr %v59, i32 1)
  %t6 = load { ptr, i32 }, ptr @"?gc@@3P8Mc@@EAAHXZEQ1@", align 8
  %t7 = extractvalue { ptr, i32 } %t6, 0
  %t8 = extractvalue { ptr, i32 } %t6, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %v58, i64 %t9
  %t11 = call i32 %t7(ptr %t10)
  %t12 = load { ptr, i32, i32 }, ptr @"?ge@@3P8Me@@EAAHXZEQ1@", align 8
  %t13 = extractvalue { ptr, i32, i32 } %t12, 0
  %t14 = extractvalue { ptr, i32, i32 } %t12, 1
  %t15 = extractvalue { ptr, i32, i32 } %t12, 2
  %t16 = getelementptr inbounds i8, ptr %v59, i64 16
  %t17 = load ptr, ptr %t16, align 8
  %t18 = ashr exact i32 %t15, 2
  %t19 = getelementptr inbounds i32, ptr %t17, i32 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %t16, i32 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i32 %t14
  %t23 = call i32 %t13(ptr %t22)
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t11, %t24
  %t26 = load { i32, i32 }, ptr @"?gd@@3PEQMe@@HEQ1@", align 4
  %t27 = extractvalue { i32, i32 } %t26, 1
  %t28 = getelementptr inbounds i8, ptr %v59, i64 16
  %t29 = load ptr, ptr %t28, align 8
  %t30 = ashr exact i32 %t27, 2
  %t31 = getelementptr inbounds i32, ptr %t29, i32 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %t28, i32 %t32
  %t34 = extractvalue { i32, i32 } %t26, 0
  %t35 = getelementptr inbounds i8, ptr %t33, i32 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t25, %t37
  %t39 = load { ptr, i32 }, ptr @"?gh@@3Q8Mc@@EAAHXZEQ1@", align 8
  %t40 = extractvalue { ptr, i32 } %t39, 0
  %t41 = extractvalue { ptr, i32 } %t39, 1
  %t42 = sext i32 %t41 to i64
  %t43 = getelementptr inbounds i8, ptr %v58, i64 %t42
  %t44 = call i32 %t40(ptr %t43)
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t38, %t45
  %t47 = load ptr, ptr @"?gs@@3P8Ma@@EAAHXZEQ1@", align 8
  %t48 = icmp eq ptr %t47, null
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t46, %t49
  %t51 = sext i32 2 to i64
  %t52 = mul i64 %t51, 16
  %t53 = getelementptr inbounds i8, ptr @"?gi@@3PAP8Mc@@EAAHXZA", i64 %t52
  %t54 = load { ptr, i32 }, ptr %t53, align 8
  %t55 = extractvalue { ptr, i32 } %t54, 0
  %t56 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t57 = extractvalue { ptr, i32 } %t54, 1
  %t58 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t59 = icmp eq ptr %t55, %t56
  %t60 = icmp eq ptr %t55, null
  %t61 = icmp eq i32 %t57, %t58
  %t62 = or i1 %t60, %t61
  %t63 = and i1 %t59, %t62
  %t64 = zext i1 %t63 to i32
  %t65 = mul nsw i32 %t64, 2
  %t66 = add nsw i32 %t50, %t65
  %t67 = sext i32 1 to i64
  %t68 = mul i64 %t67, 16
  %t69 = getelementptr inbounds i8, ptr @"?gi@@3PAP8Mc@@EAAHXZA", i64 %t68
  %t70 = load { ptr, i32 }, ptr %t69, align 8
  %t71 = extractvalue { ptr, i32 } %t70, 0
  %t72 = extractvalue { ptr, i32 } %t70, 1
  %t73 = sext i32 %t72 to i64
  %t74 = getelementptr inbounds i8, ptr %v58, i64 %t73
  %t75 = call i32 %t71(ptr %t74)
  %t76 = add nsw i32 %t66, %t75
  ret i32 %t76
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %v65 = alloca [40 x i8], align 8
  %v66 = alloca [56 x i8], align 8
  %t0 = load atomic i32, ptr @"static.61.4.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.61.4.guard")
  %t4 = load atomic i32, ptr @"static.61.4.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v61 = getelementptr inbounds i8, ptr @"static.61.4", i64 0
  %t6 = load { ptr, i32 }, ptr @"?gc@@3P8Mc@@EAAHXZEQ1@", align 8
  store { ptr, i32 } %t6, ptr %v61, align 8
  call void @_Init_thread_footer(ptr @"static.61.4.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.62.5.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.62.5.guard")
  %t11 = load atomic i32, ptr @"static.62.5.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v62 = getelementptr inbounds i8, ptr @"static.62.5", i64 0
  %t13 = load { ptr, i32, i32 }, ptr @"?ge@@3P8Me@@EAAHXZEQ1@", align 8
  store { ptr, i32, i32 } %t13, ptr %v62, align 8
  call void @_Init_thread_footer(ptr @"static.62.5.guard")
  br label %L6
L6:
  %t14 = load atomic i32, ptr @"static.63.6.guard" unordered, align 4
  %t15 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp sgt i32 %t14, %t16
  br i1 %t17, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.63.6.guard")
  %t18 = load atomic i32, ptr @"static.63.6.guard" unordered, align 4
  %t19 = icmp eq i32 %t18, -1
  br i1 %t19, label %L8, label %L9
L8:
  %v63 = getelementptr inbounds i8, ptr @"static.63.6", i64 0
  %t20 = load { i32, i32 }, ptr @"?gd@@3PEQMe@@HEQ1@", align 4
  store { i32, i32 } %t20, ptr %v63, align 4
  call void @_Init_thread_footer(ptr @"static.63.6.guard")
  br label %L9
L9:
  %t21 = load atomic i32, ptr @"static.64.7.guard" unordered, align 4
  %t22 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp sgt i32 %t21, %t23
  br i1 %t24, label %L10, label %L12, !prof !{!"branch_weights", i32 1, i32 2000}
L10:
  call void @_Init_thread_header(ptr @"static.64.7.guard")
  %t25 = load atomic i32, ptr @"static.64.7.guard" unordered, align 4
  %t26 = icmp eq i32 %t25, -1
  br i1 %t26, label %L11, label %L12
L11:
  %v64 = getelementptr inbounds i8, ptr @"static.64.7", i64 0
  call void @_Init_thread_footer(ptr @"static.64.7.guard")
  br label %L12
L12:
  store ptr @"??_7Ma@@6B@", ptr %v65, align 8
  %t27 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 1, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v65, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t28, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  store i32 2, ptr %t29, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v65, align 8
  %t30 = getelementptr inbounds i8, ptr %v65, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t30, align 8
  %t31 = getelementptr inbounds i8, ptr %v65, i64 32
  store i32 4, ptr %t31, align 4
  %t32 = call ptr @"??0Me@@QEAA@XZ"(ptr %v66, i32 1)
  %t33 = load { ptr, i32 }, ptr @"static.61.4", align 8
  %t34 = extractvalue { ptr, i32 } %t33, 0
  %t35 = extractvalue { ptr, i32 } %t33, 1
  %t36 = sext i32 %t35 to i64
  %t37 = getelementptr inbounds i8, ptr %v65, i64 %t36
  %t38 = call i32 %t34(ptr %t37)
  %t39 = load { ptr, i32, i32 }, ptr @"static.62.5", align 8
  %t40 = extractvalue { ptr, i32, i32 } %t39, 0
  %t41 = extractvalue { ptr, i32, i32 } %t39, 1
  %t42 = extractvalue { ptr, i32, i32 } %t39, 2
  %t43 = getelementptr inbounds i8, ptr %v66, i64 16
  %t44 = load ptr, ptr %t43, align 8
  %t45 = ashr exact i32 %t42, 2
  %t46 = getelementptr inbounds i32, ptr %t44, i32 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = getelementptr inbounds i8, ptr %t43, i32 %t47
  %t49 = getelementptr inbounds i8, ptr %t48, i32 %t41
  %t50 = call i32 %t40(ptr %t49)
  %t51 = mul nsw i32 %t50, 10
  %t52 = add nsw i32 %t38, %t51
  %t53 = load { i32, i32 }, ptr @"static.63.6", align 4
  %t54 = extractvalue { i32, i32 } %t53, 1
  %t55 = getelementptr inbounds i8, ptr %v66, i64 16
  %t56 = load ptr, ptr %t55, align 8
  %t57 = ashr exact i32 %t54, 2
  %t58 = getelementptr inbounds i32, ptr %t56, i32 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = getelementptr inbounds i8, ptr %t55, i32 %t59
  %t61 = extractvalue { i32, i32 } %t53, 0
  %t62 = getelementptr inbounds i8, ptr %t60, i32 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 100
  %t65 = add nsw i32 %t52, %t64
  %t66 = load { ptr, i32, i32 }, ptr @"static.64.7", align 8
  %t67 = extractvalue { ptr, i32, i32 } %t66, 0
  %t68 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t69 = icmp eq ptr %t67, %t68
  %t70 = icmp eq ptr %t67, null
  %t71 = extractvalue { ptr, i32, i32 } %t66, 1
  %t72 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t73 = icmp eq i32 %t71, %t72
  %t74 = extractvalue { ptr, i32, i32 } %t66, 2
  %t75 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t76 = icmp eq i32 %t74, %t75
  %t77 = and i1 %t73, %t76
  %t78 = or i1 %t70, %t77
  %t79 = and i1 %t69, %t78
  %t80 = zext i1 %t79 to i32
  %t81 = add nsw i32 %t65, %t80
  ret i32 %t81
}

define dso_local i32 @"?back@@YAHP8Mc@@EAAHXZ@Z"(ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca [40 x i8], align 8
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load { ptr, i32 }, ptr %t0, align 8
  %t2 = extractvalue { ptr, i32 } %t1, 0
  store ptr %t2, ptr %v69, align 8
  store ptr @"??_7Ma@@6B@", ptr %v70, align 8
  %t3 = getelementptr inbounds i8, ptr %v70, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v70, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t5, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v70, align 8
  %t6 = getelementptr inbounds i8, ptr %v70, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v70, i64 32
  store i32 4, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v70, i64 16
  store ptr %t8, ptr %v71, align 8
  %t9 = load ptr, ptr %v69, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load ptr, ptr %v71, align 8
  %t12 = load ptr, ptr %v69, align 8
  %t13 = call i32 %t12(ptr %t11)
  br label %L3
L2:
  %t14 = sub nsw i32 0, 1
  br label %L3
L3:
  %t15 = phi i32 [ %t13, %L1 ], [ %t14, %L2 ]
  ret i32 %t15
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store { ptr, i32 } { ptr @"??_9Mc@@$BA@AA", i32 16 }, ptr %m0, align 8
  %t0 = call i32 @"?back@@YAHP8Mc@@EAAHXZ@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  store { ptr, i32 } { ptr @"?k@Mb@@QEAAHXZ", i32 16 }, ptr %m1, align 8
  %t2 = call i32 @"?back@@YAHP8Mc@@EAAHXZ@Z"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  store { ptr, i32 } zeroinitializer, ptr %m2, align 8
  %t4 = call i32 @"?back@@YAHP8Mc@@EAAHXZ@Z"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?backv@@YAHP8Me@@EAAHXZ@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  %v75 = alloca { ptr, i32, i32 }, align 8
  %v76 = alloca [56 x i8], align 8
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load { ptr, i32, i32 }, ptr %t0, align 8
  store { ptr, i32, i32 } %t1, ptr %v75, align 8
  %t2 = call ptr @"??0Me@@QEAA@XZ"(ptr %v76, i32 1)
  %t3 = getelementptr inbounds i8, ptr %v76, i64 16
  store ptr %t3, ptr %v77, align 8
  %t4 = load { ptr, i32, i32 }, ptr %v75, align 8
  %t5 = extractvalue { ptr, i32, i32 } %t4, 0
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %v77, align 8
  %t8 = load { ptr, i32, i32 }, ptr %v75, align 8
  %t9 = extractvalue { ptr, i32, i32 } %t8, 0
  %t10 = extractvalue { ptr, i32, i32 } %t8, 1
  %t11 = extractvalue { ptr, i32, i32 } %t8, 2
  %t12 = load ptr, ptr %t7, align 8
  %t13 = ashr exact i32 %t11, 2
  %t14 = getelementptr inbounds i32, ptr %t12, i32 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %t7, i32 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i32 %t10
  %t18 = call i32 %t9(ptr %t17)
  br label %L3
L2:
  %t19 = sub nsw i32 0, 1
  br label %L3
L3:
  %t20 = phi i32 [ %t18, %L1 ], [ %t19, %L2 ]
  ret i32 %t20
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, ptr %m0, align 8
  %t0 = call i32 @"?backv@@YAHP8Me@@EAAHXZ@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100
  store { ptr, i32, i32 } { ptr @"??_9Md@@$BA@AA", i32 0, i32 4 }, ptr %m1, align 8
  %t2 = call i32 @"?backv@@YAHP8Me@@EAAHXZ@Z"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  store { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, ptr %m2, align 8
  %t4 = call i32 @"?backv@@YAHP8Me@@EAAHXZ@Z"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?backd@@YAHPEQMe@@H@Z"(i64 %a0) {
L0:
  %v79 = alloca [8 x i8], align 4
  %v81 = alloca { i32, i32 }, align 4
  %v82 = alloca [56 x i8], align 8
  %v83 = alloca ptr, align 8
  store i64 %a0, ptr %v79, align 4
  %t0 = load { i32, i32 }, ptr %v79, align 4
  store { i32, i32 } %t0, ptr %v81, align 4
  %t1 = call ptr @"??0Me@@QEAA@XZ"(ptr %v82, i32 1)
  %t2 = getelementptr inbounds i8, ptr %v82, i64 16
  store ptr %t2, ptr %v83, align 8
  %t3 = load { i32, i32 }, ptr %v81, align 4
  %t4 = extractvalue { i32, i32 } %t3, 1
  %t5 = icmp ne i32 %t4, -1
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v83, align 8
  %t7 = load { i32, i32 }, ptr %v81, align 4
  %t8 = extractvalue { i32, i32 } %t7, 1
  %t9 = load ptr, ptr %t6, align 8
  %t10 = ashr exact i32 %t8, 2
  %t11 = getelementptr inbounds i32, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t6, i32 %t12
  %t14 = extractvalue { i32, i32 } %t7, 0
  %t15 = getelementptr inbounds i8, ptr %t13, i32 %t14
  %t16 = load i32, ptr %t15, align 4
  br label %L3
L2:
  %t17 = sub nsw i32 0, 1
  br label %L3
L3:
  %t18 = phi i32 [ %t16, %L1 ], [ %t17, %L2 ]
  ret i32 %t18
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  store { i32, i32 } { i32 8, i32 0 }, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?backd@@YAHPEQMe@@H@Z"(i64 %t0)
  %t2 = mul nsw i32 %t1, 10
  store { i32, i32 } { i32 0, i32 -1 }, ptr %m1, align 4
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"?backd@@YAHPEQMe@@H@Z"(i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %v106 = alloca [56 x i8], align 8
  %v107 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0Me@@QEAA@XZ"(ptr %v106, i32 1)
  store ptr @"??_7Ma@@6B@", ptr %v107, align 8
  %t1 = getelementptr inbounds i8, ptr %v107, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v107, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v107, align 8
  %t4 = getelementptr inbounds i8, ptr %v107, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v107, i64 32
  store i32 4, ptr %t5, align 4
  store { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, ptr %m0, align 8
  call void @"??$bind@UMe@@UMd@@H$$V@@YA?AU?$Del@UMe@@H$$V@@PEAUMe@@P8Md@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %m1, ptr %v106, ptr %m0)
  %t6 = call i32 @"??R?$Del@UMe@@H$$V@@QEBAHXZ"(ptr %m1)
  %t7 = mul nsw i32 %t6, 100
  call void @"??$bind@UMc@@UMb@@H$$V@@YA?AU?$Del@UMc@@H$$V@@PEAUMc@@P8Mb@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %m2, ptr %v107, ptr @"?k@Mb@@QEAAHXZ")
  %t8 = call i32 @"??R?$Del@UMc@@H$$V@@QEBAHXZ"(ptr %m2)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  call void @"??$bind@UMc@@UMb@@H$$V@@YA?AU?$Del@UMc@@H$$V@@PEAUMc@@P8Mb@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %m3, ptr %v107, ptr @"??_9Mb@@$BA@AA")
  %t11 = call i32 @"??R?$Del@UMc@@H$$V@@QEBAHXZ"(ptr %m3)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %v110 = alloca { ptr, i32 }, align 8
  %v111 = alloca { ptr, i32 }, align 8
  %v112 = alloca [40 x i8], align 8
  store { ptr, i32 } { ptr @"??_9Mc@@$BA@AA", i32 16 }, ptr %v110, align 8
  %t0 = load { ptr, i32 }, ptr %v110, align 8
  store { ptr, i32 } %t0, ptr %v111, align 8
  store ptr @"??_7Ma@@6B@", ptr %v112, align 8
  %t1 = getelementptr inbounds i8, ptr %v112, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v112, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v112, align 8
  %t4 = getelementptr inbounds i8, ptr %v112, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v112, i64 32
  store i32 4, ptr %t5, align 4
  %t6 = load { ptr, i32 }, ptr %v111, align 8
  %t7 = extractvalue { ptr, i32 } %t6, 0
  %t8 = extractvalue { ptr, i32 } %t6, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %v112, i64 %t9
  %t11 = call i32 %t7(ptr %t10)
  ret i32 %t11
}

define dso_local i32 @"?u_i@@YAHH@Z"(i32 %a0) {
L0:
  %v113 = alloca i32, align 4
  %v115 = alloca { ptr, i32 }, align 8
  %v116 = alloca { ptr, i32 }, align 8
  %v117 = alloca [40 x i8], align 8
  store i32 %a0, ptr %v113, align 4
  %t0 = load i32, ptr %v113, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load { ptr, i32 }, ptr @"?gc@@3P8Mc@@EAAHXZEQ1@", align 8
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi { ptr, i32 } [ %t2, %L1 ], [ { ptr @"??_9Ma@@$BA@AA", i32 0 }, %L2 ]
  store { ptr, i32 } %t3, ptr %v115, align 8
  %t4 = load i32, ptr %v113, align 4
  %t5 = icmp sgt i32 %t4, 1
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  %t6 = load { ptr, i32 }, ptr %v115, align 8
  br label %L6
L6:
  %t7 = phi { ptr, i32 } [ zeroinitializer, %L4 ], [ %t6, %L5 ]
  store { ptr, i32 } %t7, ptr %v116, align 8
  store ptr @"??_7Ma@@6B@", ptr %v117, align 8
  %t8 = getelementptr inbounds i8, ptr %v117, i64 8
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v117, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 2, ptr %t10, align 4
  store ptr @"??_7Mc@@6BMa@@@", ptr %v117, align 8
  %t11 = getelementptr inbounds i8, ptr %v117, i64 16
  store ptr @"??_7Mc@@6BMb@@@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %v117, i64 32
  store i32 4, ptr %t12, align 4
  %t13 = load { ptr, i32 }, ptr %v116, align 8
  %t14 = load { ptr, i32 }, ptr %v115, align 8
  %t15 = extractvalue { ptr, i32 } %t13, 0
  %t16 = extractvalue { ptr, i32 } %t14, 0
  %t17 = extractvalue { ptr, i32 } %t13, 1
  %t18 = extractvalue { ptr, i32 } %t14, 1
  %t19 = icmp eq ptr %t15, %t16
  %t20 = icmp eq ptr %t15, null
  %t21 = icmp eq i32 %t17, %t18
  %t22 = or i1 %t20, %t21
  %t23 = and i1 %t19, %t22
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = load { ptr, i32 }, ptr %v116, align 8
  %t25 = extractvalue { ptr, i32 } %t24, 0
  %t26 = extractvalue { ptr, i32 } %t24, 1
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %v117, i64 %t27
  %t29 = call i32 %t25(ptr %t28)
  br label %L9
L8:
  br label %L9
L9:
  %t30 = phi i32 [ %t29, %L7 ], [ 7, %L8 ]
  ret i32 %t30
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %t0 = icmp eq i32 8, 8
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load { i32, i32 }, ptr @"?gd@@3PEQMe@@HEQ1@", align 4
  %t2 = extractvalue { i32, i32 } %t1, 0
  %t3 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t4 = icmp eq i32 %t2, %t3
  %t5 = extractvalue { i32, i32 } %t1, 1
  %t6 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t7 = icmp eq i32 %t5, %t6
  %t8 = and i1 %t4, %t7
  %t9 = xor i1 %t8, true
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load { ptr, i32, i32 }, ptr @"?ge@@3P8Me@@EAAHXZEQ1@", align 8
  %t12 = extractvalue { ptr, i32, i32 } %t11, 0
  %t13 = extractvalue { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, 0
  %t14 = icmp eq ptr %t12, %t13
  %t15 = icmp eq ptr %t12, null
  %t16 = extractvalue { ptr, i32, i32 } %t11, 1
  %t17 = extractvalue { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, 1
  %t18 = icmp eq i32 %t16, %t17
  %t19 = extractvalue { ptr, i32, i32 } %t11, 2
  %t20 = extractvalue { ptr, i32, i32 } { ptr @"?e@Md@@QEAAHXZ", i32 0, i32 0 }, 2
  %t21 = icmp eq i32 %t19, %t20
  %t22 = and i1 %t18, %t21
  %t23 = or i1 %t15, %t22
  %t24 = and i1 %t14, %t23
  br label %L4
L4:
  %t25 = phi i1 [ false, %L2 ], [ %t24, %L3 ]
  %t26 = zext i1 %t25 to i32
  ret i32 %t26
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  %v128 = alloca [56 x i8], align 8
  %t0 = call ptr @"??0Me@@QEAA@XZ"(ptr %v128, i32 1)
  %t1 = load { ptr, i32, i32 }, ptr @"?hold@@3UHold@@A", align 8
  %t2 = extractvalue { ptr, i32, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32, i32 } %t1, 1
  %t4 = extractvalue { ptr, i32, i32 } %t1, 2
  %t5 = getelementptr inbounds i8, ptr %v128, i64 16
  %t6 = load ptr, ptr %t5, align 8
  %t7 = ashr exact i32 %t4, 2
  %t8 = getelementptr inbounds i32, ptr %t6, i32 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %t5, i32 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i32 %t3
  %t12 = call i32 %t2(ptr %t11)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = getelementptr inbounds i8, ptr @"?hold@@3UHold@@A", i64 16
  %t15 = load { i32, i32 }, ptr %t14, align 4
  %t16 = extractvalue { i32, i32 } %t15, 1
  %t17 = getelementptr inbounds i8, ptr %v128, i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = ashr exact i32 %t16, 2
  %t20 = getelementptr inbounds i32, ptr %t18, i32 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %t17, i32 %t21
  %t23 = extractvalue { i32, i32 } %t15, 0
  %t24 = getelementptr inbounds i8, ptr %t22, i32 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t13, %t26
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 32
  %t30 = getelementptr inbounds i8, ptr @"?holds@@3PAUHold@@A", i64 %t29
  %t31 = load { ptr, i32, i32 }, ptr %t30, align 8
  %t32 = extractvalue { ptr, i32, i32 } %t31, 0
  %t33 = extractvalue { ptr, i32, i32 } %t31, 1
  %t34 = extractvalue { ptr, i32, i32 } %t31, 2
  %t35 = getelementptr inbounds i8, ptr %v128, i64 16
  %t36 = load ptr, ptr %t35, align 8
  %t37 = ashr exact i32 %t34, 2
  %t38 = getelementptr inbounds i32, ptr %t36, i32 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = getelementptr inbounds i8, ptr %t35, i32 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i32 %t33
  %t42 = call i32 %t32(ptr %t41)
  %t43 = add nsw i32 %t27, %t42
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 32
  %t46 = getelementptr inbounds i8, ptr @"?holds@@3PAUHold@@A", i64 %t45
  %t47 = load { ptr, i32, i32 }, ptr %t46, align 8
  %t48 = extractvalue { ptr, i32, i32 } %t47, 0
  %t49 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t50 = icmp eq ptr %t48, %t49
  %t51 = icmp eq ptr %t48, null
  %t52 = extractvalue { ptr, i32, i32 } %t47, 1
  %t53 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t54 = icmp eq i32 %t52, %t53
  %t55 = extractvalue { ptr, i32, i32 } %t47, 2
  %t56 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t57 = icmp eq i32 %t55, %t56
  %t58 = and i1 %t54, %t57
  %t59 = or i1 %t51, %t58
  %t60 = and i1 %t50, %t59
  %t61 = zext i1 %t60 to i32
  %t62 = add nsw i32 %t43, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 32
  %t65 = getelementptr inbounds i8, ptr @"?holds@@3PAUHold@@A", i64 %t64
  %t66 = getelementptr inbounds i8, ptr %t65, i64 16
  %t67 = load { i32, i32 }, ptr %t66, align 4
  %t68 = extractvalue { i32, i32 } %t67, 0
  %t69 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t70 = icmp eq i32 %t68, %t69
  %t71 = extractvalue { i32, i32 } %t67, 1
  %t72 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t73 = icmp eq i32 %t71, %t72
  %t74 = and i1 %t70, %t73
  %t75 = sext i32 1 to i64
  %t76 = mul i64 %t75, 32
  %t77 = getelementptr inbounds i8, ptr @"?holds@@3PAUHold@@A", i64 %t76
  %t78 = getelementptr inbounds i8, ptr %t77, i64 24
  %t79 = load i32, ptr %t78, align 4
  %t80 = zext i1 %t74 to i32
  %t81 = mul nsw i32 %t80, %t79
  %t82 = add nsw i32 %t62, %t81
  ret i32 %t82
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v130 = alloca i32, align 4
  store i32 0, ptr %v130, align 4
  %t0 = load i32, ptr %v130, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_b@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v130, align 4
  %t4 = load i32, ptr %v130, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_c@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v130, align 4
  %t8 = load i32, ptr %v130, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_d@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v130, align 4
  %t12 = load i32, ptr %v130, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_e@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v130, align 4
  %t16 = load i32, ptr %v130, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_f@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v130, align 4
  %t20 = load i32, ptr %v130, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_g@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v130, align 4
  %t24 = load i32, ptr %v130, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_h@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v130, align 4
  %t28 = load i32, ptr %v130, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_j@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v130, align 4
  %t32 = load i32, ptr %v130, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_l@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v130, align 4
  %t36 = load i32, ptr %v130, align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0Mu@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Mu@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_7Mb@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  %t3 = call ptr @"??0Me@@QEAA@XZ"(ptr %this, i32 0)
  store ptr @"??_7Mu@@6BMa@@@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr @"??_7Mu@@6BMd@@@", ptr %t9, align 8
  %t10 = getelementptr inbounds i8, ptr %this, i64 40
  store i32 10, ptr %t10, align 4
  ret ptr %this
}

$"??0Mu@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Me@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Me@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_7Mb@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  store ptr @"??_7Ma@@6B@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0Md@@QEAA@XZ"(ptr %t4, i32 0)
  store ptr @"??_7Me@@6BMa@@@", ptr %this, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7Me@@6BMd@@@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 8, ptr %t12, align 4
  ret ptr %this
}

$"??0Me@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Md@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Md@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Mb@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 2, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Md@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 6, ptr %t7, align 4
  ret ptr %this
}

$"??0Md@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?e@Md@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?e@Md@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@Mu@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?w@Mu@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@Mb@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?k@Mb@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??$bind@UMe@@UMd@@H$$V@@YA?AU?$Del@UMe@@H$$V@@PEAUMe@@P8Md@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v100 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  store ptr %a1, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v100, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load ptr, ptr %v102, align 8
  %t3 = load { ptr, i32, i32 }, ptr %t2, align 8
  store { ptr, i32, i32 } %t3, ptr %t1, align 8
  ret void
}

$"??$bind@UMe@@UMd@@H$$V@@YA?AU?$Del@UMe@@H$$V@@PEAUMe@@P8Md@@EAAHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Del@UMe@@H$$V@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load { ptr, i32, i32 }, ptr %t3, align 8
  %t5 = extractvalue { ptr, i32, i32 } %t4, 0
  %t6 = extractvalue { ptr, i32, i32 } %t4, 1
  %t7 = extractvalue { ptr, i32, i32 } %t4, 2
  %t8 = getelementptr inbounds i8, ptr %t1, i64 16
  %t9 = load ptr, ptr %t8, align 8
  %t10 = ashr exact i32 %t7, 2
  %t11 = getelementptr inbounds i32, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t8, i32 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i32 %t6
  %t15 = call i32 %t5(ptr %t14)
  ret i32 %t15
}

$"??R?$Del@UMe@@H$$V@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??$bind@UMc@@UMb@@H$$V@@YA?AU?$Del@UMc@@H$$V@@PEAUMc@@P8Mb@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v100 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  store ptr %a1, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v100, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load ptr, ptr %v102, align 8
  %t3 = insertvalue { ptr, i32 } zeroinitializer, ptr %t2, 0
  %t4 = extractvalue { ptr, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32 } %t3, 1
  %t6 = add i32 %t5, 16
  %t7 = insertvalue { ptr, i32 } %t3, i32 %t6, 1
  %t8 = icmp eq ptr %t4, null
  %t9 = select i1 %t8, { ptr, i32 } zeroinitializer, { ptr, i32 } %t7
  store { ptr, i32 } %t9, ptr %t1, align 8
  ret void
}

$"??$bind@UMc@@UMb@@H$$V@@YA?AU?$Del@UMc@@H$$V@@PEAUMc@@P8Mb@@EAAHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Del@UMc@@H$$V@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load { ptr, i32 }, ptr %t3, align 8
  %t5 = extractvalue { ptr, i32 } %t4, 0
  %t6 = extractvalue { ptr, i32 } %t4, 1
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  %t9 = call i32 %t5(ptr %t8)
  ret i32 %t9
}

$"??R?$Del@UMc@@H$$V@@QEBAHXZ" = comdat any

@"??_7Ma@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Ma@@UEAAHXZ"], comdat, align 8

$"??_7Ma@@6B@" = comdat any

@"??_7Mb@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Mb@@UEAAHXZ"], comdat, align 8

$"??_7Mb@@6B@" = comdat any

@"??_7Mc@@6BMa@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Ma@@UEAAHXZ"], comdat, align 8

$"??_7Mc@@6BMa@@@" = comdat any

@"??_7Mc@@6BMb@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Mc@@UEAAHXZ"], comdat, align 8

$"??_7Mc@@6BMb@@@" = comdat any

@"??_7Mu@@6BMa@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Ma@@UEAAHXZ"], comdat, align 8

$"??_7Mu@@6BMa@@@" = comdat any

define linkonce_odr dso_local i32 @"?h@Me@@W7EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call i32 @"?h@Me@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?h@Me@@W7EAAHXZ" = comdat any

@"??_7Mu@@6BMd@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Me@@W7EAAHXZ"], comdat, align 8

$"??_7Mu@@6BMd@@@" = comdat any

@"??_7Me@@6BMa@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@Ma@@UEAAHXZ"], comdat, align 8

$"??_7Me@@6BMa@@@" = comdat any

@"??_7Me@@6BMd@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Me@@UEAAHXZ"], comdat, align 8

$"??_7Me@@6BMd@@@" = comdat any

@"??_7Md@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Md@@UEAAHXZ"], comdat, align 8

$"??_7Md@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@Ma@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@Ma@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Mb@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 3
  ret i32 %t3
}

$"?h@Mb@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Mc@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 5
  ret i32 %t3
}

$"?h@Mc@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Me@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 9
  ret i32 %t3
}

$"?h@Me@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Md@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 7
  ret i32 %t3
}

$"?h@Md@@UEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"w\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"n\00", align 1

$"??_9Ma@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Ma@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Me@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Me@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Mb@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Mb@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9Md@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Md@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

@"?gh@@3Q8Mc@@EAAHXZEQ1@" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"??_9Mb@@$BA@AA", [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8

@"static.61.4" = internal global { ptr, i32 } zeroinitializer, align 8

@"static.61.4.guard" = internal global i32 0, align 4

@"static.62.5" = internal global { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, align 8

@"static.62.5.guard" = internal global i32 0, align 4

@"static.63.6" = internal global { i32, i32 } { i32 0, i32 -1 }, align 4

@"static.63.6.guard" = internal global i32 0, align 4

@"static.64.7" = internal global { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, align 8

@"static.64.7.guard" = internal global i32 0, align 4

$"??_9Mc@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Mc@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_8Mu@@7B@" = comdat any

@"??_8Mu@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8Me@@7B@" = comdat any

@"??_8Me@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Md@@7B@" = comdat any

@"??_8Md@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

