target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store ptr @"??_7X@@6B@", ptr @"?whole@@3UTwice@@A", align 8
  store ptr @"??_7A@@6B@", ptr @"?whole@@3UTwice@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?whole@@3UTwice@@A", i64 24
  store ptr @"??_7X@@6B@", ptr %t0, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  store ptr @"??_7Twice@@6BA@@@", ptr @"?whole@@3UTwice@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?whole@@3UTwice@@A", i64 24
  store ptr @"??_7Twice@@6BB@@@", ptr %t1, align 8
  ret void
}

@"?whole@@3UTwice@@A" = internal global [56 x i8] zeroinitializer, align 8

@"?kSecond@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UTwice@@A", i64 32) }>, align 8

@"?kFirst@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UTwice@@A", i64 8) }>, align 8

@"?kD@@3UD@@B" = internal constant [16 x i8] c"\05\00\00\00\00\00\00\00\00\00\00\00\00\00\04@", align 8

@"?kConstants@@3QBHB" = dso_local constant [3 x i32] [i32 5, i32 25, i32 5], align 4

define dso_local i32 @"?of_template@@YAHXZ"() {
L0:
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v25)
  store ptr %v25, ptr %v26, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load double, ptr %t2, align 8
  %t4 = sitofp i32 1 to double
  %t5 = fadd double %t3, %t4
  store double %t5, ptr %t2, align 8
  %t6 = load i32, ptr %v25, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = getelementptr inbounds i8, ptr %v25, i64 8
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 10 to double
  %t11 = fmul double %t9, %t10
  %t12 = fptosi double %t11 to i32
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define dso_local i32 @"?calls@@YAHXZ"() {
L0:
  %v28 = alloca [16 x i8], align 8
  %v29 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v28)
  store ptr %v28, ptr %v29, align 8
  %t1 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %v28)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v29, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call i32 @"?f@?$H@N@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local void @"?set@@YAXPEAUTwice@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %v51, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %v51, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 12
  %t7 = trunc i32 5 to i8
  %t8 = load i8, ptr %t6, align 1
  %t9 = and i8 %t8, -241
  %t10 = and i8 %t7, 15
  %t11 = shl i8 %t10, 4
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %t6, align 1
  %t13 = load ptr, ptr %v51, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 24
  %t15 = getelementptr inbounds i8, ptr %t14, i64 12
  %t16 = trunc i32 6 to i8
  %t17 = load i8, ptr %t15, align 1
  %t18 = and i8 %t17, -241
  %t19 = and i8 %t16, 15
  %t20 = shl i8 %t19, 4
  %t21 = or i8 %t18, %t20
  store i8 %t21, ptr %t15, align 1
  %t22 = load ptr, ptr %v51, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 16
  store i32 7, ptr %t23, align 4
  %t24 = load ptr, ptr %v51, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 16
  store i32 8, ptr %t26, align 4
  %t27 = load ptr, ptr %v51, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 48
  store i32 9, ptr %t28, align 4
  ret void
}

define dso_local i32 @"?read@@YAHAEAUTwice@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v53, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  %t9 = load ptr, ptr %v53, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 12
  %t11 = load i8, ptr %t10, align 1
  %t12 = lshr i8 %t11, 4
  %t13 = trunc i8 %t12 to i4
  %t14 = zext i4 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t8, %t15
  %t17 = load ptr, ptr %v53, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 24
  %t19 = getelementptr inbounds i8, ptr %t18, i64 12
  %t20 = load i8, ptr %t19, align 1
  %t21 = lshr i8 %t20, 4
  %t22 = trunc i8 %t21 to i4
  %t23 = zext i4 %t22 to i32
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t16, %t24
  %t26 = load ptr, ptr %v53, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 16
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10000
  %t30 = add nsw i32 %t25, %t29
  %t31 = load ptr, ptr %v53, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 24
  %t33 = getelementptr inbounds i8, ptr %t32, i64 16
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 100000
  %t36 = add nsw i32 %t30, %t35
  %t37 = load ptr, ptr %v53, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 48
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 %t39, 1000000
  %t41 = add nsw i32 %t36, %t40
  ret i32 %t41
}

define dso_local i32 @"?called@@YAHAEAUTwice@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call i32 @"?f@X@@QEAAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v55, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = call i32 @"?f@X@@QEAAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v55, align 8
  %t8 = call i32 @"?g@X@@UEAAHXZ"(ptr %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v55, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 24
  %t13 = call i32 @"?g@X@@UEAAHXZ"(ptr %t12)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define dso_local i32 @"?through_virtual@@YAHXZ"() {
L0:
  %v64 = alloca [72 x i8], align 8
  %t0 = call ptr @"??0W@@QEAA@XZ"(ptr %v64, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v64, i64 32
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 6, ptr %t8, align 4
  %t9 = call i32 @"?in@W@@QEAAHXZ"(ptr %v64)
  %t10 = mul nsw i32 %t9, 100
  %t11 = getelementptr inbounds i8, ptr %v64, i64 32
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t10, %t19
  %t21 = call i32 @"?f@X@@QEAAHXZ"(ptr %v64)
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

define dso_local i32 @"?brought_in@@YAHXZ"() {
L0:
  %v72 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Named@@QEAA@XZ"(ptr %v72)
  %t1 = call i32 @"?in@Named@@QEAAHXZ"(ptr %v72)
  %t2 = getelementptr inbounds i8, ptr %v72, i64 8
  %t3 = load double, ptr %t2, align 8
  %t4 = sitofp i32 100 to double
  %t5 = fmul double %t3, %t4
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t1, %t6
  %t8 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %v72)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?brought_from_afar@@YAHXZ"() {
L0:
  %v94 = alloca [16 x i8], align 8
  %v95 = alloca [16 x i8], align 8
  %v96 = alloca [16 x i8], align 8
  %v97 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Both@@QEAA@XZ"(ptr %v94)
  %t1 = call ptr @"??0Both@@QEAA@XZ"(ptr %v95)
  %t2 = call ptr @"??0Both@@QEAA@XZ"(ptr %v96)
  %t3 = call ptr @"??0Both@@QEAA@XZ"(ptr %v97)
  %t4 = call i32 @"?in@Far@@QEAAHXZ"(ptr %v94)
  %t5 = getelementptr inbounds i8, ptr %v94, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = sitofp i32 1000 to double
  %t8 = fmul double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  %t11 = call i32 @"?in@Farther@@QEAAHXZ"(ptr %v95)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %v95)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"?in@?$FarIn@N@@QEAAHXZ"(ptr %v96)
  %t16 = add nsw i32 %t14, %t15
  %t17 = getelementptr inbounds i8, ptr %v96, i64 8
  %t18 = load double, ptr %t17, align 8
  %t19 = sitofp i32 1000 to double
  %t20 = fmul double %t18, %t19
  %t21 = fptosi double %t20 to i32
  %t22 = add nsw i32 %t16, %t21
  %t23 = call i32 @"?in@?$FarIn@H@@QEAAHXZ"(ptr %v97)
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define dso_local i32 @"?in_template@@YAHXZ"() {
L0:
  %v111 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0?$All@HND@@QEAA@HND@Z"(ptr %v111, i32 1, double 0x4004000000000000, i8 97)
  %t1 = call i32 @"??$get@H@?$All@HND@@QEAAHXZ"(ptr %v111)
  %t2 = call double @"??$get@N@?$All@HND@@QEAANXZ"(ptr %v111)
  %t3 = sitofp i32 10 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t1, %t6
  %t8 = call i8 @"??$of@D@?$All@HND@@QEAADXZ"(ptr %v111)
  %t9 = sext i8 %t8 to i32
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v120 = alloca [16 x i8], align 8
  %v121 = alloca i32, align 4
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v120)
  call void @"?set@@YAXPEAUTwice@@@Z"(ptr @"?whole@@3UTwice@@A")
  store i32 0, ptr %v121, align 4
  %t1 = call i32 @"?of_template@@YAHXZ"()
  %t2 = icmp eq i32 %t1, 535
  %t3 = load i32, ptr %v121, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v121, align 4
  %t6 = call i32 @"?calls@@YAHXZ"()
  %t7 = icmp eq i32 %t6, 1005
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i32, ptr %v121, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v121, align 4
  %t12 = call i32 @"?in@D@@QEAAHXZ"(ptr %v120)
  %t13 = icmp eq i32 %t12, 502
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = load i32, ptr %v121, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v121, align 4
  %t18 = call i32 @"?in_call@D@@QEAAHXZ"(ptr %v120)
  %t19 = icmp eq i32 %t18, 1005
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 8
  %t22 = load i32, ptr %v121, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v121, align 4
  %t24 = call i32 @"?read@@YAHAEAUTwice@@@Z"(ptr @"?whole@@3UTwice@@A")
  %t25 = icmp eq i32 %t24, 9876543
  %t26 = zext i1 %t25 to i32
  %t27 = mul nsw i32 %t26, 16
  %t28 = load i32, ptr %v121, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v121, align 4
  %t30 = call i32 @"?called@@YAHAEAUTwice@@@Z"(ptr @"?whole@@3UTwice@@A")
  %t31 = icmp eq i32 %t30, 5443
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 32
  %t34 = load i32, ptr %v121, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v121, align 4
  %t36 = call i32 @"?in@Twice@@QEAAHXZ"(ptr @"?whole@@3UTwice@@A")
  %t37 = icmp eq i32 %t36, 34
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 64
  %t40 = load i32, ptr %v121, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v121, align 4
  %t42 = call i32 @"?in_call@Twice@@QEAAHXZ"(ptr @"?whole@@3UTwice@@A")
  %t43 = icmp eq i32 %t42, 34
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 128
  %t46 = load i32, ptr %v121, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v121, align 4
  %t48 = call i32 @"?through_virtual@@YAHXZ"()
  %t49 = icmp eq i32 %t48, 5656
  %t50 = zext i1 %t49 to i32
  %t51 = mul nsw i32 %t50, 256
  %t52 = load i32, ptr %v121, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v121, align 4
  %t54 = load ptr, ptr @"?kSecond@@3PEAHEA", align 8
  %t55 = load i32, ptr %t54, align 4
  %t56 = icmp eq i32 %t55, 4
  br i1 %t56, label %L1, label %L2
L1:
  %t57 = load ptr, ptr @"?kFirst@@3PEAHEA", align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 3
  br label %L2
L2:
  %t60 = phi i1 [ false, %L0 ], [ %t59, %L1 ]
  br i1 %t60, label %L3, label %L4
L3:
  %t61 = call i32 @"?pointer@Twice@@QEAAHXZ"(ptr @"?whole@@3UTwice@@A")
  %t62 = icmp eq i32 %t61, 4
  br label %L4
L4:
  %t63 = phi i1 [ false, %L2 ], [ %t62, %L3 ]
  %t64 = zext i1 %t63 to i32
  %t65 = mul nsw i32 %t64, 512
  %t66 = load i32, ptr %v121, align 4
  %t67 = add nsw i32 %t66, %t65
  store i32 %t67, ptr %v121, align 4
  %t68 = call i32 @"?brought_in@@YAHXZ"()
  %t69 = icmp eq i32 %t68, 22275
  %t70 = zext i1 %t69 to i32
  %t71 = mul nsw i32 %t70, 1024
  %t72 = load i32, ptr %v121, align 4
  %t73 = add nsw i32 %t72, %t71
  store i32 %t73, ptr %v121, align 4
  %t74 = call i32 @"?in_template@@YAHXZ"()
  %t75 = icmp eq i32 %t74, 97251
  %t76 = zext i1 %t75 to i32
  %t77 = mul nsw i32 %t76, 2048
  %t78 = load i32, ptr %v121, align 4
  %t79 = add nsw i32 %t78, %t77
  store i32 %t79, ptr %v121, align 4
  %t80 = sext i32 0 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr @"?kConstants@@3QBHB", i64 %t81
  %t83 = load i32, ptr %t82, align 4
  %t84 = icmp eq i32 %t83, 5
  br i1 %t84, label %L5, label %L6
L5:
  %t85 = sext i32 1 to i64
  %t86 = mul i64 %t85, 4
  %t87 = getelementptr inbounds i8, ptr @"?kConstants@@3QBHB", i64 %t86
  %t88 = load i32, ptr %t87, align 4
  %t89 = icmp eq i32 %t88, 25
  br label %L6
L6:
  %t90 = phi i1 [ false, %L4 ], [ %t89, %L5 ]
  br i1 %t90, label %L7, label %L8
L7:
  %t91 = sext i32 2 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr @"?kConstants@@3QBHB", i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = icmp eq i32 %t94, 5
  br label %L8
L8:
  %t96 = phi i1 [ false, %L6 ], [ %t95, %L7 ]
  %t97 = zext i1 %t96 to i32
  %t98 = mul nsw i32 %t97, 4096
  %t99 = load i32, ptr %v121, align 4
  %t100 = add nsw i32 %t99, %t98
  store i32 %t100, ptr %v121, align 4
  %t101 = call i32 @"?brought_from_afar@@YAHXZ"()
  %t102 = add nsw i32 525, 2500
  %t103 = add nsw i32 %t102, 21
  %t104 = add nsw i32 %t103, 2
  %t105 = add nsw i32 %t104, 525
  %t106 = add nsw i32 %t105, 2500
  %t107 = add nsw i32 %t106, 2100
  %t108 = icmp eq i32 %t101, %t107
  %t109 = zext i1 %t108 to i32
  %t110 = mul nsw i32 %t109, 8192
  %t111 = load i32, ptr %v121, align 4
  %t112 = add nsw i32 %t111, %t110
  store i32 %t112, ptr %v121, align 4
  %t113 = load i32, ptr %v121, align 4
  ret i32 %t113
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_8W@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  store ptr @"??_7X@@6B@", ptr %t1, align 8
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  br label %L2
L2:
  %t2 = getelementptr inbounds i8, ptr %this, i64 32
  %t3 = call ptr @"??0V@@QEAA@XZ"(ptr %t2, i32 0)
  store ptr @"??_7X@@6B@", ptr %this, align 8
  store ptr @"??_7B@@6B@", ptr %this, align 8
  store ptr @"??_7W@@6BB@@@", ptr %this, align 8
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr @"??_7W@@6BV@@@", ptr %t9, align 8
  ret ptr %this
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8V@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7X@@6B@", ptr %t0, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7V@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$H@H@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = call ptr @"??0?$H@N@@QEAA@N@Z"(ptr %t2, double 0x4004000000000000)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?f@?$H@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@N@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 2 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  ret i32 %t4
}

$"?f@?$H@N@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@X@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@X@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@X@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"?g@X@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@W@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

$"?in@W@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Named@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$H@H@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = call ptr @"??0?$H@N@@QEAA@N@Z"(ptr %t2, double 0x4004000000000000)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Named@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?in@Named@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 10 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %t6)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

$"?in@Named@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$H@H@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = call ptr @"??0?$H@N@@QEAA@N@Z"(ptr %t2, double 0x4004000000000000)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?in@Far@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 10 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = call i32 @"?f@?$H@N@@QEBAHXZ"(ptr %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"?in@Far@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@Farther@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?in@Farther@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@?$FarIn@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 10 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = call i32 @"?f@?$H@N@@QEBAHXZ"(ptr %t7)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"?in@?$FarIn@N@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@?$FarIn@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?in@?$FarIn@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$All@HND@@QEAA@HND@Z"(ptr %this, i32 %a0, double %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca i32, align 4
  %v124 = alloca double, align 8
  %v125 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v123, align 4
  store double %a1, ptr %v124, align 8
  store i8 %a2, ptr %v125, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v123, align 4
  %t2 = call ptr @"??0?$H@H@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = load double, ptr %v124, align 8
  %t5 = call ptr @"??0?$H@N@@QEAA@N@Z"(ptr %t3, double %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 16
  %t7 = load i8, ptr %v125, align 1
  %t8 = call ptr @"??0?$H@D@@QEAA@D@Z"(ptr %t6, i8 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$All@HND@@QEAA@HND@Z" = comdat any

define linkonce_odr dso_local i32 @"??$get@H@?$All@HND@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$get@H@?$All@HND@@QEAAHXZ" = comdat any

define linkonce_odr dso_local double @"??$get@N@?$All@HND@@QEAANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  ret double %t2
}

$"??$get@N@?$All@HND@@QEAANXZ" = comdat any

define linkonce_odr dso_local i8 @"??$of@D@?$All@HND@@QEAADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i8, ptr %t1, align 1
  ret i8 %t2
}

$"??$of@D@?$All@HND@@QEAADXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"?in@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in_call@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@?$H@H@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call i32 @"?f@?$H@N@@QEBAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?in_call@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@Twice@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"?in@Twice@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in_call@Twice@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@X@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = call i32 @"?f@X@@QEAAHXZ"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?in_call@Twice@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pointer@Twice@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr %t2, ptr %v50, align 8
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?pointer@Twice@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0?$H@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@N@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v16, align 8
  store double %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$H@N@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v16, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v16, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$H@D@@QEAA@D@Z" = comdat any

@"??_7X@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7X@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7Twice@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7Twice@@6BA@@@" = comdat any

@"??_7Twice@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7Twice@@6BB@@@" = comdat any

@"??_7W@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7W@@6BB@@@" = comdat any

define linkonce_odr dso_local i32 @"?g@X@@WDA@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -48
  %t1 = tail call i32 @"?g@X@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@X@@WDA@EAAHXZ" = comdat any

@"??_7W@@6BV@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@WDA@EAAHXZ"], comdat, align 8

$"??_7W@@6BV@@@" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@X@@UEAAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"??_8W@@7B@" = comdat any

@"??_8W@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -32, i32 16], comdat, align 4

$"??_8V@@7B@" = comdat any

@"??_8V@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

