target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?gk@@3UK1@@A", i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 8
  store i32 -1, ptr %t0, align 4
  store { i32, i32, i32 } { i32 12, i32 0, i32 0 }, ptr @"?gk@@3UK1@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 16
  store { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 40
  store i32 5, ptr %t2, align 4
  ret void
}

@"?gk@@3UK1@@A" = dso_local global [48 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?gk2@@3UK2@@A", i8 0, i64 80, i1 false)
  store { ptr, i32, i32, i32 } { ptr @"?q@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr @"?gk2@@3UK2@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?gk2@@3UK2@@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 48, i1 false)
  store { ptr, i32, i32, i32 } { ptr @"?q@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  store { ptr, i32, i32, i32 } { ptr @"?w@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?gk2@@3UK2@@A", i64 72
  store i32 7, ptr %t2, align 4
  ret void
}

@"?gk2@@3UK2@@A" = dso_local global [80 x i8] zeroinitializer, align 8

@"?gz@@3PEQS1@@HEQ1@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

define internal void @"global.init.2"() {
L0:
  %t2 = insertvalue { ptr, i32, i32, i32 } zeroinitializer, ptr @"?g1@A1@@QEAAHXZ", 0
  %t3 = add i32 0, 8
  %t0 = insertvalue { ptr, i32, i32, i32 } %t2, i32 %t3, 1
  %t1 = icmp eq ptr @"?g1@A1@@QEAAHXZ", null
  %t4 = select i1 %t1, { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, { ptr, i32, i32, i32 } %t0
  store { ptr, i32, i32, i32 } %t4, ptr @"?gb@@3P8S1@@EAAHXZEQ1@", align 8
  ret void
}

@"?gb@@3P8S1@@EAAHXZEQ1@" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t1 = icmp eq i32 0, -1
  %t3 = add i32 0, 8
  %t0 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t3, 0
  %t4 = select i1 %t1, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t0
  store { i32, i32, i32 } %t4, ptr @"?gd@@3PEQS1@@HEQ1@", align 4
  ret void
}

@"?gd@@3PEQS1@@HEQ1@" = dso_local global [12 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF", align 4

define dso_local i32 @"?call3@@YAHAEAUS3@@P81@EAAHXZPEQ1@H@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  store ptr %a2, ptr %v60, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load { ptr, i32, i32, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32, i32, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32, i32, i32 } %t2, 1
  %t5 = extractvalue { ptr, i32, i32, i32 } %t2, 3
  %t6 = extractvalue { ptr, i32, i32, i32 } %t2, 2
  %t7 = icmp ne i32 %t5, 0
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = getelementptr inbounds i8, ptr %t0, i32 %t6
  %t9 = load ptr, ptr %t8, align 8
  %t10 = ashr exact i32 %t5, 2
  %t11 = getelementptr inbounds i32, ptr %t9, i32 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t8, i32 %t12
  br label %L2
L2:
  %t14 = phi ptr [ %t0, %L0 ], [ %t13, %L1 ]
  %t15 = getelementptr inbounds i8, ptr %t14, i32 %t4
  %t16 = call i32 %t3(ptr %t15)
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v58, align 8
  %t19 = load ptr, ptr %v60, align 8
  %t20 = load { i32, i32, i32 }, ptr %t19, align 4
  %t21 = extractvalue { i32, i32, i32 } %t20, 2
  %t22 = extractvalue { i32, i32, i32 } %t20, 1
  %t23 = icmp ne i32 %t21, 0
  br i1 %t23, label %L3, label %L4
L3:
  %t24 = getelementptr inbounds i8, ptr %t18, i32 %t22
  %t25 = load ptr, ptr %t24, align 8
  %t26 = ashr exact i32 %t21, 2
  %t27 = getelementptr inbounds i32, ptr %t25, i32 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %t24, i32 %t28
  br label %L4
L4:
  %t30 = phi ptr [ %t18, %L2 ], [ %t29, %L3 ]
  %t31 = extractvalue { i32, i32, i32 } %t20, 0
  %t32 = getelementptr inbounds i8, ptr %t30, i32 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t17, %t33
  ret i32 %t34
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %v75 = alloca [16 x i8], align 8
  %v76 = alloca [48 x i8], align 8
  %v77 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v75, i64 8
  store ptr @"??_7S1@@6B@", ptr %v75, align 8
  %t1 = getelementptr inbounds i8, ptr %v75, i64 12
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v75, i64 8
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 48, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v76, i64 8
  store i32 -1, ptr %t3, align 4
  store { i32, i32, i32 } { i32 12, i32 0, i32 0 }, ptr %v76, align 4
  %t4 = getelementptr inbounds i8, ptr %v76, i64 16
  store { ptr, i32, i32, i32 } { ptr @"??_9S1@@$BA@AA", i32 0, i32 0, i32 0 }, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v76, i64 40
  store i32 1, ptr %t5, align 4
  %t6 = load { i32, i32, i32 }, ptr %v76, align 4
  %t7 = extractvalue { i32, i32, i32 } %t6, 2
  %t8 = extractvalue { i32, i32, i32 } %t6, 1
  %t9 = icmp ne i32 %t7, 0
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = getelementptr inbounds i8, ptr %v75, i32 %t8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = ashr exact i32 %t7, 2
  %t13 = getelementptr inbounds i32, ptr %t11, i32 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %t10, i32 %t14
  br label %L2
L2:
  %t16 = phi ptr [ %v75, %L0 ], [ %t15, %L1 ]
  %t17 = extractvalue { i32, i32, i32 } %t6, 0
  %t18 = getelementptr inbounds i8, ptr %t16, i32 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = getelementptr inbounds i8, ptr %v76, i64 16
  %t22 = load { ptr, i32, i32, i32 }, ptr %t21, align 8
  %t23 = extractvalue { ptr, i32, i32, i32 } %t22, 0
  %t24 = extractvalue { ptr, i32, i32, i32 } %t22, 1
  %t25 = extractvalue { ptr, i32, i32, i32 } %t22, 3
  %t26 = extractvalue { ptr, i32, i32, i32 } %t22, 2
  %t27 = icmp ne i32 %t25, 0
  br i1 %t27, label %L3, label %L4
L3:
  %t28 = getelementptr inbounds i8, ptr %v75, i32 %t26
  %t29 = load ptr, ptr %t28, align 8
  %t30 = ashr exact i32 %t25, 2
  %t31 = getelementptr inbounds i32, ptr %t29, i32 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %t28, i32 %t32
  br label %L4
L4:
  %t34 = phi ptr [ %v75, %L2 ], [ %t33, %L3 ]
  %t35 = getelementptr inbounds i8, ptr %t34, i32 %t24
  %t36 = call i32 %t23(ptr %t35)
  %t37 = mul nsw i32 %t36, 10
  %t38 = add nsw i32 %t20, %t37
  store i32 %t38, ptr %v77, align 4
  %t40 = icmp eq i32 0, -1
  %t42 = add i32 0, 8
  %t39 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t42, 0
  %t43 = select i1 %t40, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t39
  store { i32, i32, i32 } %t43, ptr %v76, align 4
  %t44 = getelementptr inbounds i8, ptr %v76, i64 16
  store { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, ptr %t44, align 8
  %t45 = load i32, ptr %v77, align 4
  %t46 = mul nsw i32 %t45, 100
  %t47 = load { i32, i32, i32 }, ptr %v76, align 4
  %t48 = extractvalue { i32, i32, i32 } %t47, 2
  %t49 = extractvalue { i32, i32, i32 } %t47, 1
  %t50 = icmp ne i32 %t48, 0
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = getelementptr inbounds i8, ptr %v75, i32 %t49
  %t52 = load ptr, ptr %t51, align 8
  %t53 = ashr exact i32 %t48, 2
  %t54 = getelementptr inbounds i32, ptr %t52, i32 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = getelementptr inbounds i8, ptr %t51, i32 %t55
  br label %L6
L6:
  %t57 = phi ptr [ %v75, %L4 ], [ %t56, %L5 ]
  %t58 = extractvalue { i32, i32, i32 } %t47, 0
  %t59 = getelementptr inbounds i8, ptr %t57, i32 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul nsw i32 %t60, 10
  %t62 = add nsw i32 %t46, %t61
  %t63 = getelementptr inbounds i8, ptr %v76, i64 16
  %t64 = load { ptr, i32, i32, i32 }, ptr %t63, align 8
  %t65 = extractvalue { ptr, i32, i32, i32 } %t64, 0
  %t66 = extractvalue { ptr, i32, i32, i32 } %t64, 1
  %t67 = extractvalue { ptr, i32, i32, i32 } %t64, 3
  %t68 = extractvalue { ptr, i32, i32, i32 } %t64, 2
  %t69 = icmp ne i32 %t67, 0
  br i1 %t69, label %L7, label %L8
L7:
  %t70 = getelementptr inbounds i8, ptr %v75, i32 %t68
  %t71 = load ptr, ptr %t70, align 8
  %t72 = ashr exact i32 %t67, 2
  %t73 = getelementptr inbounds i32, ptr %t71, i32 %t72
  %t74 = load i32, ptr %t73, align 4
  %t75 = getelementptr inbounds i8, ptr %t70, i32 %t74
  br label %L8
L8:
  %t76 = phi ptr [ %v75, %L6 ], [ %t75, %L7 ]
  %t77 = getelementptr inbounds i8, ptr %t76, i32 %t66
  %t78 = call i32 %t65(ptr %t77)
  %t79 = add nsw i32 %t62, %t78
  ret i32 %t79
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %v79 = alloca [16 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v79, i64 8
  store ptr @"??_7S1@@6B@", ptr %v79, align 8
  %t1 = getelementptr inbounds i8, ptr %v79, i64 12
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v79, i64 8
  store i32 4, ptr %t2, align 4
  %t3 = load { i32, i32, i32 }, ptr @"?gk@@3UK1@@A", align 4
  %t4 = extractvalue { i32, i32, i32 } %t3, 2
  %t5 = extractvalue { i32, i32, i32 } %t3, 1
  %t6 = icmp ne i32 %t4, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = getelementptr inbounds i8, ptr %v79, i32 %t5
  %t8 = load ptr, ptr %t7, align 8
  %t9 = ashr exact i32 %t4, 2
  %t10 = getelementptr inbounds i32, ptr %t8, i32 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %t7, i32 %t11
  br label %L2
L2:
  %t13 = phi ptr [ %v79, %L0 ], [ %t12, %L1 ]
  %t14 = extractvalue { i32, i32, i32 } %t3, 0
  %t15 = getelementptr inbounds i8, ptr %t13, i32 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 16
  %t19 = load { ptr, i32, i32, i32 }, ptr %t18, align 8
  %t20 = extractvalue { ptr, i32, i32, i32 } %t19, 0
  %t21 = extractvalue { ptr, i32, i32, i32 } %t19, 1
  %t22 = extractvalue { ptr, i32, i32, i32 } %t19, 3
  %t23 = extractvalue { ptr, i32, i32, i32 } %t19, 2
  %t24 = icmp ne i32 %t22, 0
  br i1 %t24, label %L3, label %L4
L3:
  %t25 = getelementptr inbounds i8, ptr %v79, i32 %t23
  %t26 = load ptr, ptr %t25, align 8
  %t27 = ashr exact i32 %t22, 2
  %t28 = getelementptr inbounds i32, ptr %t26, i32 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %t25, i32 %t29
  br label %L4
L4:
  %t31 = phi ptr [ %v79, %L2 ], [ %t30, %L3 ]
  %t32 = getelementptr inbounds i8, ptr %t31, i32 %t21
  %t33 = call i32 %t20(ptr %t32)
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t17, %t34
  %t36 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 40
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t35, %t37
  %t39 = load { i32, i32, i32 }, ptr @"?gz@@3PEQS1@@HEQ1@", align 4
  %t40 = extractvalue { i32, i32, i32 } %t39, 0
  %t41 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t42 = icmp eq i32 %t40, %t41
  %t43 = extractvalue { i32, i32, i32 } %t39, 1
  %t44 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t45 = icmp eq i32 %t43, %t44
  %t46 = and i1 %t42, %t45
  %t47 = extractvalue { i32, i32, i32 } %t39, 2
  %t48 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t49 = icmp eq i32 %t47, %t48
  %t50 = and i1 %t46, %t49
  %t51 = zext i1 %t50 to i32
  %t52 = mul nsw i32 %t51, 1000
  %t53 = add nsw i32 %t38, %t52
  %t54 = load { ptr, i32, i32, i32 }, ptr @"?gb@@3P8S1@@EAAHXZEQ1@", align 8
  %t55 = extractvalue { ptr, i32, i32, i32 } %t54, 0
  %t56 = extractvalue { ptr, i32, i32, i32 } %t54, 1
  %t57 = extractvalue { ptr, i32, i32, i32 } %t54, 3
  %t58 = extractvalue { ptr, i32, i32, i32 } %t54, 2
  %t59 = icmp ne i32 %t57, 0
  br i1 %t59, label %L5, label %L6
L5:
  %t60 = getelementptr inbounds i8, ptr %v79, i32 %t58
  %t61 = load ptr, ptr %t60, align 8
  %t62 = ashr exact i32 %t57, 2
  %t63 = getelementptr inbounds i32, ptr %t61, i32 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = getelementptr inbounds i8, ptr %t60, i32 %t64
  br label %L6
L6:
  %t66 = phi ptr [ %v79, %L4 ], [ %t65, %L5 ]
  %t67 = getelementptr inbounds i8, ptr %t66, i32 %t56
  %t68 = call i32 %t55(ptr %t67)
  %t69 = mul nsw i32 %t68, 10000
  %t70 = add nsw i32 %t53, %t69
  %t71 = load { i32, i32, i32 }, ptr @"?gd@@3PEQS1@@HEQ1@", align 4
  %t72 = extractvalue { i32, i32, i32 } %t71, 2
  %t73 = extractvalue { i32, i32, i32 } %t71, 1
  %t74 = icmp ne i32 %t72, 0
  br i1 %t74, label %L7, label %L8
L7:
  %t75 = getelementptr inbounds i8, ptr %v79, i32 %t73
  %t76 = load ptr, ptr %t75, align 8
  %t77 = ashr exact i32 %t72, 2
  %t78 = getelementptr inbounds i32, ptr %t76, i32 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = getelementptr inbounds i8, ptr %t75, i32 %t79
  br label %L8
L8:
  %t81 = phi ptr [ %v79, %L6 ], [ %t80, %L7 ]
  %t82 = extractvalue { i32, i32, i32 } %t71, 0
  %t83 = getelementptr inbounds i8, ptr %t81, i32 %t82
  %t84 = load i32, ptr %t83, align 4
  %t85 = mul nsw i32 %t84, 100000
  %t86 = add nsw i32 %t70, %t85
  ret i32 %t86
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %v81 = alloca [24 x i8], align 8
  %v82 = alloca [80 x i8], align 8
  store ptr @"??_7A0@@6B@", ptr %v81, align 8
  %t0 = getelementptr inbounds i8, ptr %v81, i64 16
  store ptr @"??_7S2@@6B@", ptr %v81, align 8
  %t1 = getelementptr inbounds i8, ptr %v81, i64 20
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v81, i64 16
  store i32 6, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 80, i1 false)
  store { ptr, i32, i32, i32 } { ptr @"?q@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr %v82, align 8
  %t3 = getelementptr inbounds i8, ptr %v82, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 48, i1 false)
  store { ptr, i32, i32, i32 } { ptr @"?w@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  store { ptr, i32, i32, i32 } { ptr @"?q@S2@@QEAAHH@Z", i32 0, i32 0, i32 0 }, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v82, i64 72
  store i32 2, ptr %t5, align 4
  %t6 = load { ptr, i32, i32, i32 }, ptr %v82, align 8
  %t7 = extractvalue { ptr, i32, i32, i32 } %t6, 0
  %t8 = extractvalue { ptr, i32, i32, i32 } %t6, 1
  %t9 = extractvalue { ptr, i32, i32, i32 } %t6, 3
  %t10 = extractvalue { ptr, i32, i32, i32 } %t6, 2
  %t11 = icmp ne i32 %t9, 0
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = getelementptr inbounds i8, ptr %v81, i32 %t10
  %t13 = load ptr, ptr %t12, align 8
  %t14 = ashr exact i32 %t9, 2
  %t15 = getelementptr inbounds i32, ptr %t13, i32 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %t12, i32 %t16
  br label %L2
L2:
  %t18 = phi ptr [ %v81, %L0 ], [ %t17, %L1 ]
  %t19 = getelementptr inbounds i8, ptr %t18, i32 %t8
  %t20 = call i32 %t7(ptr %t19, i32 1)
  %t21 = mul nsw i32 %t20, 1000
  %t22 = getelementptr inbounds i8, ptr %v82, i64 24
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 24
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load { ptr, i32, i32, i32 }, ptr %t25, align 8
  %t27 = extractvalue { ptr, i32, i32, i32 } %t26, 0
  %t28 = extractvalue { ptr, i32, i32, i32 } %t26, 1
  %t29 = extractvalue { ptr, i32, i32, i32 } %t26, 3
  %t30 = extractvalue { ptr, i32, i32, i32 } %t26, 2
  %t31 = icmp ne i32 %t29, 0
  br i1 %t31, label %L3, label %L4
L3:
  %t32 = getelementptr inbounds i8, ptr %v81, i32 %t30
  %t33 = load ptr, ptr %t32, align 8
  %t34 = ashr exact i32 %t29, 2
  %t35 = getelementptr inbounds i32, ptr %t33, i32 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %t32, i32 %t36
  br label %L4
L4:
  %t38 = phi ptr [ %v81, %L2 ], [ %t37, %L3 ]
  %t39 = getelementptr inbounds i8, ptr %t38, i32 %t28
  %t40 = call i32 %t27(ptr %t39, i32 2)
  %t41 = mul nsw i32 %t40, 10
  %t42 = add nsw i32 %t21, %t41
  %t43 = getelementptr inbounds i8, ptr @"?gk2@@3UK2@@A", i64 24
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 24
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t45
  %t47 = load { ptr, i32, i32, i32 }, ptr %t46, align 8
  %t48 = extractvalue { ptr, i32, i32, i32 } %t47, 0
  %t49 = extractvalue { ptr, i32, i32, i32 } %t47, 1
  %t50 = extractvalue { ptr, i32, i32, i32 } %t47, 3
  %t51 = extractvalue { ptr, i32, i32, i32 } %t47, 2
  %t52 = icmp ne i32 %t50, 0
  br i1 %t52, label %L5, label %L6
L5:
  %t53 = getelementptr inbounds i8, ptr %v81, i32 %t51
  %t54 = load ptr, ptr %t53, align 8
  %t55 = ashr exact i32 %t50, 2
  %t56 = getelementptr inbounds i32, ptr %t54, i32 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = getelementptr inbounds i8, ptr %t53, i32 %t57
  br label %L6
L6:
  %t59 = phi ptr [ %v81, %L4 ], [ %t58, %L5 ]
  %t60 = getelementptr inbounds i8, ptr %t59, i32 %t49
  %t61 = call i32 %t48(ptr %t60, i32 1)
  %t62 = add nsw i32 %t42, %t61
  %t63 = getelementptr inbounds i8, ptr %v82, i64 72
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t62, %t64
  ret i32 %t65
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [24 x i8], align 8
  %v84 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0S3@@QEAA@XZ"(ptr %v84, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v84, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %v84, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v84, i64 %t5
  store i32 3, ptr %t6, align 4
  store { i32, i32, i32 } { i32 8, i32 0, i32 0 }, ptr %m0, align 4
  store { ptr, i32, i32, i32 } { ptr @"?u@S3@@QEAAHXZ", i32 0, i32 0, i32 0 }, ptr %m1, align 8
  %t7 = call i32 @"?call3@@YAHAEAUS3@@P81@EAAHXZPEQ1@H@Z"(ptr %v84, ptr %m1, ptr %m0)
  ret i32 %t7
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %v86 = alloca { ptr, i32, i32, i32 }, align 8
  %v87 = alloca { i32, i32, i32 }, align 4
  %v88 = alloca [48 x i8], align 8
  store { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, ptr %v86, align 8
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v88, i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v88, i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = load { ptr, i32, i32, i32 }, ptr %v86, align 8
  %t2 = extractvalue { ptr, i32, i32, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t4 = icmp eq ptr %t2, %t3
  %t5 = icmp eq ptr %t2, null
  %t6 = extractvalue { ptr, i32, i32, i32 } %t1, 1
  %t7 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t8 = icmp eq i32 %t6, %t7
  %t9 = extractvalue { ptr, i32, i32, i32 } %t1, 2
  %t10 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t11 = icmp eq i32 %t9, %t10
  %t12 = and i1 %t8, %t11
  %t13 = extractvalue { ptr, i32, i32, i32 } %t1, 3
  %t14 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t15 = icmp eq i32 %t13, %t14
  %t16 = and i1 %t12, %t15
  %t17 = or i1 %t5, %t16
  %t18 = and i1 %t4, %t17
  %t19 = load { i32, i32, i32 }, ptr %v87, align 4
  %t20 = extractvalue { i32, i32, i32 } %t19, 0
  %t21 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t22 = icmp eq i32 %t20, %t21
  %t23 = extractvalue { i32, i32, i32 } %t19, 1
  %t24 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t25 = icmp eq i32 %t23, %t24
  %t26 = and i1 %t22, %t25
  %t27 = extractvalue { i32, i32, i32 } %t19, 2
  %t28 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t29 = icmp eq i32 %t27, %t28
  %t30 = and i1 %t26, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 2
  %t33 = zext i1 %t18 to i32
  %t34 = add nsw i32 %t33, %t32
  %t35 = load { i32, i32, i32 }, ptr %v88, align 4
  %t36 = extractvalue { i32, i32, i32 } %t35, 0
  %t37 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t38 = icmp eq i32 %t36, %t37
  %t39 = extractvalue { i32, i32, i32 } %t35, 1
  %t40 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t41 = icmp eq i32 %t39, %t40
  %t42 = and i1 %t38, %t41
  %t43 = extractvalue { i32, i32, i32 } %t35, 2
  %t44 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t45 = icmp eq i32 %t43, %t44
  %t46 = and i1 %t42, %t45
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 4
  %t49 = add nsw i32 %t34, %t48
  %t50 = getelementptr inbounds i8, ptr %v88, i64 16
  %t51 = load { ptr, i32, i32, i32 }, ptr %t50, align 8
  %t52 = extractvalue { ptr, i32, i32, i32 } %t51, 0
  %t53 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t54 = icmp eq ptr %t52, %t53
  %t55 = icmp eq ptr %t52, null
  %t56 = extractvalue { ptr, i32, i32, i32 } %t51, 1
  %t57 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t58 = icmp eq i32 %t56, %t57
  %t59 = extractvalue { ptr, i32, i32, i32 } %t51, 2
  %t60 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t61 = icmp eq i32 %t59, %t60
  %t62 = and i1 %t58, %t61
  %t63 = extractvalue { ptr, i32, i32, i32 } %t51, 3
  %t64 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t65 = icmp eq i32 %t63, %t64
  %t66 = and i1 %t62, %t65
  %t67 = or i1 %t55, %t66
  %t68 = and i1 %t54, %t67
  %t69 = zext i1 %t68 to i32
  %t70 = mul nsw i32 %t69, 8
  %t71 = add nsw i32 %t49, %t70
  %t72 = load { i32, i32, i32 }, ptr %v87, align 4
  %t73 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 0
  %t74 = extractvalue { i32, i32, i32 } %t72, 0
  %t75 = icmp eq i32 %t73, %t74
  %t76 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 1
  %t77 = extractvalue { i32, i32, i32 } %t72, 1
  %t78 = icmp eq i32 %t76, %t77
  %t79 = and i1 %t75, %t78
  %t80 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 2
  %t81 = extractvalue { i32, i32, i32 } %t72, 2
  %t82 = icmp eq i32 %t80, %t81
  %t83 = and i1 %t79, %t82
  %t84 = zext i1 %t83 to i32
  %t85 = mul nsw i32 %t84, 16
  %t86 = add nsw i32 %t71, %t85
  %t87 = load { i32, i32, i32 }, ptr @"?gk@@3UK1@@A", align 4
  %t88 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 0
  %t89 = extractvalue { i32, i32, i32 } %t87, 0
  %t90 = icmp eq i32 %t88, %t89
  %t91 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 1
  %t92 = extractvalue { i32, i32, i32 } %t87, 1
  %t93 = icmp eq i32 %t91, %t92
  %t94 = and i1 %t90, %t93
  %t95 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 2
  %t96 = extractvalue { i32, i32, i32 } %t87, 2
  %t97 = icmp eq i32 %t95, %t96
  %t98 = and i1 %t94, %t97
  %t99 = zext i1 %t98 to i32
  %t100 = mul nsw i32 %t99, 32
  %t101 = add nsw i32 %t86, %t100
  %t102 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 16
  %t103 = load { ptr, i32, i32, i32 }, ptr %t102, align 8
  %t104 = extractvalue { ptr, i32, i32, i32 } %t103, 0
  %t105 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 0
  %t106 = icmp eq ptr %t104, %t105
  %t107 = icmp eq ptr %t104, null
  %t108 = extractvalue { ptr, i32, i32, i32 } %t103, 1
  %t109 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 1
  %t110 = icmp eq i32 %t108, %t109
  %t111 = extractvalue { ptr, i32, i32, i32 } %t103, 2
  %t112 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 2
  %t113 = icmp eq i32 %t111, %t112
  %t114 = and i1 %t110, %t113
  %t115 = extractvalue { ptr, i32, i32, i32 } %t103, 3
  %t116 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 3
  %t117 = icmp eq i32 %t115, %t116
  %t118 = and i1 %t114, %t117
  %t119 = or i1 %t107, %t118
  %t120 = and i1 %t106, %t119
  %t121 = zext i1 %t120 to i32
  %t122 = mul nsw i32 %t121, 64
  %t123 = add nsw i32 %t101, %t122
  %t124 = getelementptr inbounds i8, ptr %v88, i64 16
  %t125 = load { ptr, i32, i32, i32 }, ptr %t124, align 8
  %t126 = getelementptr inbounds i8, ptr @"?gk@@3UK1@@A", i64 16
  %t127 = load { ptr, i32, i32, i32 }, ptr %t126, align 8
  %t128 = extractvalue { ptr, i32, i32, i32 } %t125, 0
  %t129 = extractvalue { ptr, i32, i32, i32 } %t127, 0
  %t130 = icmp eq ptr %t128, %t129
  %t131 = icmp eq ptr %t128, null
  %t132 = extractvalue { ptr, i32, i32, i32 } %t125, 1
  %t133 = extractvalue { ptr, i32, i32, i32 } %t127, 1
  %t134 = icmp eq i32 %t132, %t133
  %t135 = extractvalue { ptr, i32, i32, i32 } %t125, 2
  %t136 = extractvalue { ptr, i32, i32, i32 } %t127, 2
  %t137 = icmp eq i32 %t135, %t136
  %t138 = and i1 %t134, %t137
  %t139 = extractvalue { ptr, i32, i32, i32 } %t125, 3
  %t140 = extractvalue { ptr, i32, i32, i32 } %t127, 3
  %t141 = icmp eq i32 %t139, %t140
  %t142 = and i1 %t138, %t141
  %t143 = or i1 %t131, %t142
  %t144 = and i1 %t130, %t143
  %t145 = xor i1 %t144, true
  %t146 = zext i1 %t145 to i32
  %t147 = mul nsw i32 %t146, 128
  %t148 = add nsw i32 %t123, %t147
  ret i32 %t148
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %v90 = alloca [16 x i8], align 8
  %v91 = alloca i32, align 4
  %v92 = alloca { i32, i32, i32 }, align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca { ptr, i32, i32, i32 }, align 8
  %t0 = getelementptr inbounds i8, ptr %v90, i64 8
  store ptr @"??_7S1@@6B@", ptr %v90, align 8
  %t1 = getelementptr inbounds i8, ptr %v90, i64 8
  store i32 8, ptr %t1, align 4
  store i32 0, ptr %v91, align 4
  %t2 = load i32, ptr %v91, align 4
  %t4 = icmp eq i32 %t2, -1
  %t6 = add i32 %t2, 8
  %t3 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t6, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t3
  store { i32, i32, i32 } %t7, ptr %v92, align 4
  store ptr @"?g1@A1@@QEAAHXZ", ptr %v93, align 8
  %t8 = load ptr, ptr %v93, align 8
  %t11 = insertvalue { ptr, i32, i32, i32 } zeroinitializer, ptr %t8, 0
  %t12 = add i32 0, 8
  %t9 = insertvalue { ptr, i32, i32, i32 } %t11, i32 %t12, 1
  %t10 = icmp eq ptr %t8, null
  %t13 = select i1 %t10, { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, { ptr, i32, i32, i32 } %t9
  store { ptr, i32, i32, i32 } %t13, ptr %v94, align 8
  %t14 = load { i32, i32, i32 }, ptr %v92, align 4
  %t15 = extractvalue { i32, i32, i32 } %t14, 2
  %t16 = extractvalue { i32, i32, i32 } %t14, 1
  %t17 = icmp ne i32 %t15, 0
  br i1 %t17, label %L1, label %L2
L1:
  %t18 = getelementptr inbounds i8, ptr %v90, i32 %t16
  %t19 = load ptr, ptr %t18, align 8
  %t20 = ashr exact i32 %t15, 2
  %t21 = getelementptr inbounds i32, ptr %t19, i32 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %t18, i32 %t22
  br label %L2
L2:
  %t24 = phi ptr [ %v90, %L0 ], [ %t23, %L1 ]
  %t25 = extractvalue { i32, i32, i32 } %t14, 0
  %t26 = getelementptr inbounds i8, ptr %t24, i32 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = load { ptr, i32, i32, i32 }, ptr %v94, align 8
  %t30 = extractvalue { ptr, i32, i32, i32 } %t29, 0
  %t31 = extractvalue { ptr, i32, i32, i32 } %t29, 1
  %t32 = extractvalue { ptr, i32, i32, i32 } %t29, 3
  %t33 = extractvalue { ptr, i32, i32, i32 } %t29, 2
  %t34 = icmp ne i32 %t32, 0
  br i1 %t34, label %L3, label %L4
L3:
  %t35 = getelementptr inbounds i8, ptr %v90, i32 %t33
  %t36 = load ptr, ptr %t35, align 8
  %t37 = ashr exact i32 %t32, 2
  %t38 = getelementptr inbounds i32, ptr %t36, i32 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = getelementptr inbounds i8, ptr %t35, i32 %t39
  br label %L4
L4:
  %t41 = phi ptr [ %v90, %L2 ], [ %t40, %L3 ]
  %t42 = getelementptr inbounds i8, ptr %t41, i32 %t31
  %t43 = call i32 %t30(ptr %t42)
  %t44 = add nsw i32 %t28, %t43
  ret i32 %t44
}

define internal void @"lambda.0"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i1 zeroext %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v99 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = load i8, ptr %v99, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = load ptr, ptr %v97, align 8
  %t4 = load { i32, i32, i32 }, ptr %t3, align 4
  br label %L3
L3:
  %t5 = phi { i32, i32, i32 } [ { i32 12, i32 0, i32 0 }, %L1 ], [ %t4, %L2 ]
  store { i32, i32, i32 } %t5, ptr %ret, align 4
  ret void
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v96 = alloca [16 x i8], align 8
  %v97 = alloca { i32, i32, i32 }, align 4
  %v98 = alloca [12 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 8
  store ptr @"??_7S1@@6B@", ptr %v96, align 8
  %t1 = getelementptr inbounds i8, ptr %v96, i64 12
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 2, ptr %t2, align 4
  %t4 = icmp eq i32 0, -1
  %t6 = add i32 0, 8
  %t3 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t6, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t3
  store { i32, i32, i32 } %t7, ptr %v97, align 4
  %t8 = load { i32, i32, i32 }, ptr %v97, align 4
  store { i32, i32, i32 } %t8, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v98, ptr align 4 %m0, i64 12, i1 false)
  call void @"lambda.0"(ptr %v98, ptr sret([12 x i8]) align 4 %m1, i1 zeroext true)
  %t9 = load { i32, i32, i32 }, ptr %m1, align 4
  %t10 = extractvalue { i32, i32, i32 } %t9, 2
  %t11 = extractvalue { i32, i32, i32 } %t9, 1
  %t12 = icmp ne i32 %t10, 0
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = getelementptr inbounds i8, ptr %v96, i32 %t11
  %t14 = load ptr, ptr %t13, align 8
  %t15 = ashr exact i32 %t10, 2
  %t16 = getelementptr inbounds i32, ptr %t14, i32 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %t13, i32 %t17
  br label %L2
L2:
  %t19 = phi ptr [ %v96, %L0 ], [ %t18, %L1 ]
  %t20 = extractvalue { i32, i32, i32 } %t9, 0
  %t21 = getelementptr inbounds i8, ptr %t19, i32 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  call void @"lambda.0"(ptr %v98, ptr sret([12 x i8]) align 4 %m2, i1 zeroext false)
  %t24 = load { i32, i32, i32 }, ptr %m2, align 4
  %t25 = extractvalue { i32, i32, i32 } %t24, 2
  %t26 = extractvalue { i32, i32, i32 } %t24, 1
  %t27 = icmp ne i32 %t25, 0
  br i1 %t27, label %L3, label %L4
L3:
  %t28 = getelementptr inbounds i8, ptr %v96, i32 %t26
  %t29 = load ptr, ptr %t28, align 8
  %t30 = ashr exact i32 %t25, 2
  %t31 = getelementptr inbounds i32, ptr %t29, i32 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %t28, i32 %t32
  br label %L4
L4:
  %t34 = phi ptr [ %v96, %L2 ], [ %t33, %L3 ]
  %t35 = extractvalue { i32, i32, i32 } %t24, 0
  %t36 = getelementptr inbounds i8, ptr %t34, i32 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t23, %t37
  ret i32 %t38
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %v101 = alloca [12 x i8], align 4
  %v102 = alloca [24 x i8], align 8
  %v103 = alloca i32, align 4
  %v104 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v101, i64 8
  store i32 -1, ptr %t0, align 4
  store { i32, i32, i32 } { i32 16, i32 0, i32 0 }, ptr %v101, align 4
  store ptr @"??_7A0@@6B@", ptr %v102, align 8
  store ptr @"??_7V4@@6B@", ptr %v102, align 8
  %t1 = getelementptr inbounds i8, ptr %v102, i64 16
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v102, i64 8
  store i32 6, ptr %t2, align 4
  %t3 = load { i32, i32, i32 }, ptr %v101, align 4
  %t4 = extractvalue { i32, i32, i32 } %t3, 2
  %t5 = extractvalue { i32, i32, i32 } %t3, 1
  %t6 = icmp ne i32 %t4, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = getelementptr inbounds i8, ptr %v102, i32 %t5
  %t8 = load ptr, ptr %t7, align 8
  %t9 = ashr exact i32 %t4, 2
  %t10 = getelementptr inbounds i32, ptr %t8, i32 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = getelementptr inbounds i8, ptr %t7, i32 %t11
  br label %L2
L2:
  %t13 = phi ptr [ %v102, %L0 ], [ %t12, %L1 ]
  %t14 = extractvalue { i32, i32, i32 } %t3, 0
  %t15 = getelementptr inbounds i8, ptr %t13, i32 %t14
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v103, align 4
  %t18 = icmp eq i32 8, 0
  %t20 = add i32 8, 0
  %t17 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t20, 0
  %t21 = select i1 %t18, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t17
  store { i32, i32, i32 } %t21, ptr %v101, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 12, i1 false)
  %t22 = getelementptr inbounds i8, ptr %v104, i64 8
  store i32 -1, ptr %t22, align 4
  %t23 = load i32, ptr %v103, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load { i32, i32, i32 }, ptr %v101, align 4
  %t26 = extractvalue { i32, i32, i32 } %t25, 2
  %t27 = extractvalue { i32, i32, i32 } %t25, 1
  %t28 = icmp ne i32 %t26, 0
  br i1 %t28, label %L3, label %L4
L3:
  %t29 = getelementptr inbounds i8, ptr %v102, i32 %t27
  %t30 = load ptr, ptr %t29, align 8
  %t31 = ashr exact i32 %t26, 2
  %t32 = getelementptr inbounds i32, ptr %t30, i32 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = getelementptr inbounds i8, ptr %t29, i32 %t33
  br label %L4
L4:
  %t35 = phi ptr [ %v102, %L2 ], [ %t34, %L3 ]
  %t36 = extractvalue { i32, i32, i32 } %t25, 0
  %t37 = getelementptr inbounds i8, ptr %t35, i32 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t24, %t38
  %t40 = load { i32, i32, i32 }, ptr %v104, align 4
  %t41 = extractvalue { i32, i32, i32 } %t40, 0
  %t42 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t43 = icmp eq i32 %t41, %t42
  %t44 = extractvalue { i32, i32, i32 } %t40, 1
  %t45 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t46 = icmp eq i32 %t44, %t45
  %t47 = and i1 %t43, %t46
  %t48 = extractvalue { i32, i32, i32 } %t40, 2
  %t49 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t50 = icmp eq i32 %t48, %t49
  %t51 = and i1 %t47, %t50
  %t52 = zext i1 %t51 to i32
  %t53 = mul nsw i32 %t52, 100
  %t54 = add nsw i32 %t39, %t53
  %t55 = load { i32, i32, i32 }, ptr %v101, align 4
  %t56 = extractvalue { i32, i32, i32 } %t55, 2
  %t57 = icmp ne i32 %t56, -1
  br i1 %t57, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t58 = phi i32 [ 1000, %L5 ], [ 0, %L6 ]
  %t59 = add nsw i32 %t54, %t58
  ret i32 %t59
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %v107 = alloca [16 x i8], align 8
  %t0 = load atomic i32, ptr @"static.106.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.106.1.guard")
  %t4 = load atomic i32, ptr @"static.106.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v106 = getelementptr inbounds i8, ptr @"static.106.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v106, i8 0, i64 48, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v106, i64 8
  store i32 -1, ptr %t6, align 4
  store { i32, i32, i32 } { i32 12, i32 0, i32 0 }, ptr %v106, align 4
  %t7 = getelementptr inbounds i8, ptr %v106, i64 16
  store { ptr, i32, i32, i32 } { ptr @"??_9S1@@$BA@AA", i32 0, i32 0, i32 0 }, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v106, i64 40
  store i32 2, ptr %t8, align 4
  call void @_Init_thread_footer(ptr @"static.106.1.guard")
  br label %L3
L3:
  %t9 = getelementptr inbounds i8, ptr %v107, i64 8
  store ptr @"??_7S1@@6B@", ptr %v107, align 8
  %t10 = getelementptr inbounds i8, ptr %v107, i64 12
  store i32 7, ptr %t10, align 4
  %t11 = load { i32, i32, i32 }, ptr @"static.106.1", align 4
  %t12 = extractvalue { i32, i32, i32 } %t11, 2
  %t13 = extractvalue { i32, i32, i32 } %t11, 1
  %t14 = icmp ne i32 %t12, 0
  br i1 %t14, label %L4, label %L5
L4:
  %t15 = getelementptr inbounds i8, ptr %v107, i32 %t13
  %t16 = load ptr, ptr %t15, align 8
  %t17 = ashr exact i32 %t12, 2
  %t18 = getelementptr inbounds i32, ptr %t16, i32 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %t15, i32 %t19
  br label %L5
L5:
  %t21 = phi ptr [ %v107, %L3 ], [ %t20, %L4 ]
  %t22 = extractvalue { i32, i32, i32 } %t11, 0
  %t23 = getelementptr inbounds i8, ptr %t21, i32 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = getelementptr inbounds i8, ptr @"static.106.1", i64 16
  %t27 = load { ptr, i32, i32, i32 }, ptr %t26, align 8
  %t28 = extractvalue { ptr, i32, i32, i32 } %t27, 0
  %t29 = extractvalue { ptr, i32, i32, i32 } %t27, 1
  %t30 = extractvalue { ptr, i32, i32, i32 } %t27, 3
  %t31 = extractvalue { ptr, i32, i32, i32 } %t27, 2
  %t32 = icmp ne i32 %t30, 0
  br i1 %t32, label %L6, label %L7
L6:
  %t33 = getelementptr inbounds i8, ptr %v107, i32 %t31
  %t34 = load ptr, ptr %t33, align 8
  %t35 = ashr exact i32 %t30, 2
  %t36 = getelementptr inbounds i32, ptr %t34, i32 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = getelementptr inbounds i8, ptr %t33, i32 %t37
  br label %L7
L7:
  %t39 = phi ptr [ %v107, %L5 ], [ %t38, %L6 ]
  %t40 = getelementptr inbounds i8, ptr %t39, i32 %t29
  %t41 = call i32 %t28(ptr %t40)
  %t42 = add nsw i32 %t25, %t41
  %t43 = sext i32 10000 to i64
  %t44 = mul i64 48, %t43
  %t45 = sext i32 %t42 to i64
  %t46 = add i64 %t45, %t44
  %t47 = trunc i64 %t46 to i32
  ret i32 %t47
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %v109 = alloca { i32, i32, i32 }, align 4
  %v110 = alloca [16 x i8], align 8
  %t1 = icmp eq i32 0, -1
  %t3 = add i32 0, 8
  %t0 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t3, 0
  %t4 = select i1 %t1, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t0
  store { i32, i32, i32 } %t4, ptr %v109, align 4
  %t5 = getelementptr inbounds i8, ptr %v110, i64 8
  store ptr @"??_7S1@@6B@", ptr %v110, align 8
  %t6 = getelementptr inbounds i8, ptr %v110, i64 8
  store i32 6, ptr %t6, align 4
  %t7 = load { i32, i32, i32 }, ptr %v109, align 4
  %t8 = extractvalue { i32, i32, i32 } %t7, 2
  %t9 = extractvalue { i32, i32, i32 } %t7, 1
  %t10 = icmp ne i32 %t8, 0
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = getelementptr inbounds i8, ptr %v110, i32 %t9
  %t12 = load ptr, ptr %t11, align 8
  %t13 = ashr exact i32 %t8, 2
  %t14 = getelementptr inbounds i32, ptr %t12, i32 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %t11, i32 %t15
  br label %L2
L2:
  %t17 = phi ptr [ %v110, %L0 ], [ %t16, %L1 ]
  %t18 = extractvalue { i32, i32, i32 } %t7, 0
  %t19 = getelementptr inbounds i8, ptr %t17, i32 %t18
  %t20 = load i32, ptr %t19, align 4
  ret i32 %t20
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %v112 = alloca [16 x i8], align 8
  %v113 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v112, i64 8
  store ptr @"??_7S1@@6B@", ptr %v112, align 8
  %t1 = getelementptr inbounds i8, ptr %v112, i64 12
  store i32 4, ptr %t1, align 4
  %t2 = load { i32, i32, i32 }, ptr @"?gd@@3PEQS1@@HEQ1@", align 4
  %t3 = extractvalue { i32, i32, i32 } %t2, 2
  %t4 = icmp eq i32 %t3, -1
  %t5 = extractvalue { i32, i32, i32 } %t2, 0
  %t6 = add i32 %t5, -8
  %t7 = select i1 %t4, i32 -1, i32 %t6
  store i32 %t7, ptr %v113, align 4
  %t8 = getelementptr inbounds i8, ptr %v112, i64 8
  store i32 9, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v112, i64 8
  %t10 = load i32, ptr %v113, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?t12@@YAHXZ"() {
L0:
  %v123 = alloca [16 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v123, i64 8
  store ptr @"??_7S1@@6B@", ptr %v123, align 8
  %t1 = getelementptr inbounds i8, ptr %v123, i64 12
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v123, i64 8
  store i32 5, ptr %t2, align 4
  %t3 = call i32 @"??$tm@$GM@A@A@@@YAHAEAUS1@@@Z"(ptr %v123)
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"??$tf@$J?h@S1@@QEAAHXZA@A@A@@@YAHAEAUS1@@@Z"(ptr %v123)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t1@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 35044
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t2@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 441345
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t3@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 6128
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t4@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 52
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t5@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 239
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t6@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 88
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t7@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 12
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t8@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 1156
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t9@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 480709
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t10@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 6
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t11@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 9
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t12@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 45
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0S3@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8S3@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  br label %L2
L2:
  ret ptr %this
}

$"??0S3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?h@S1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"?h@S1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?q@S2@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 20
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v41, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?q@S2@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?w@S2@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v44, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?w@S2@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g1@A1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g1@A1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?u@S3@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t2, %t9
  ret i32 %t10
}

$"?u@S3@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tm@$GM@A@A@@@YAHAEAUS1@@@Z"(ptr %a0) comdat {
L0:
  %v115 = alloca ptr, align 8
  store ptr %a0, ptr %v115, align 8
  %t0 = load ptr, ptr %v115, align 8
  %t1 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 2
  %t2 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 1
  %t3 = icmp ne i32 %t1, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = getelementptr inbounds i8, ptr %t0, i32 %t2
  %t5 = load ptr, ptr %t4, align 8
  %t6 = ashr exact i32 %t1, 2
  %t7 = getelementptr inbounds i32, ptr %t5, i32 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t4, i32 %t8
  br label %L2
L2:
  %t10 = phi ptr [ %t0, %L0 ], [ %t9, %L1 ]
  %t11 = extractvalue { i32, i32, i32 } { i32 12, i32 0, i32 0 }, 0
  %t12 = getelementptr inbounds i8, ptr %t10, i32 %t11
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

$"??$tm@$GM@A@A@@@YAHAEAUS1@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tf@$J?h@S1@@QEAAHXZA@A@A@@@YAHAEAUS1@@@Z"(ptr %a0) comdat {
L0:
  %v119 = alloca ptr, align 8
  store ptr %a0, ptr %v119, align 8
  %t0 = load ptr, ptr %v119, align 8
  %t1 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 0
  %t2 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 1
  %t3 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 3
  %t4 = extractvalue { ptr, i32, i32, i32 } { ptr @"?h@S1@@QEAAHXZ", i32 0, i32 0, i32 0 }, 2
  %t5 = icmp ne i32 %t3, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = getelementptr inbounds i8, ptr %t0, i32 %t4
  %t7 = load ptr, ptr %t6, align 8
  %t8 = ashr exact i32 %t3, 2
  %t9 = getelementptr inbounds i32, ptr %t7, i32 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %t6, i32 %t10
  br label %L2
L2:
  %t12 = phi ptr [ %t0, %L0 ], [ %t11, %L1 ]
  %t13 = getelementptr inbounds i8, ptr %t12, i32 %t2
  %t14 = call i32 %t1(ptr %t13)
  ret i32 %t14
}

$"??$tf@$J?h@S1@@QEAAHXZA@A@A@@@YAHAEAUS1@@@Z" = comdat any

@"??_7S1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@S1@@UEAAHXZ"], comdat, align 8

$"??_7S1@@6B@" = comdat any

@"??_7A0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vv@A0@@UEAAHXZ"], comdat, align 8

$"??_7A0@@6B@" = comdat any

@"??_7S2@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vv@S2@@UEAAHXZ"], comdat, align 8

$"??_7S2@@6B@" = comdat any

@"??_7V4@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vv@A0@@UEAAHXZ"], comdat, align 8

$"??_7V4@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?v@S1@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 2
  ret i32 %t3
}

$"?v@S1@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vv@A0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?vv@A0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vv@S2@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 20
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?vv@S2@@UEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"??_9S1@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9S1@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

@"static.106.1" = internal global [48 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"static.106.1.guard" = internal global i32 0, align 4

$"??_8S3@@7B@" = comdat any

@"??_8S3@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

