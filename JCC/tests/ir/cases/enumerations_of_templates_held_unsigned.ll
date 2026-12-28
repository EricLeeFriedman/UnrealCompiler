target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?bits@@YAHPEAU?$Held@H@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i2
  %t3 = zext i2 %t2 to i32
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = lshr i8 %t5, 5
  %t7 = trunc i8 %t6 to i2
  %t8 = zext i2 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t3, %t9
  %t11 = load ptr, ptr %v32, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = lshr i8 %t12, 2
  %t14 = trunc i8 %t13 to i3
  %t15 = sext i3 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t10, %t16
  ret i32 %t17
}

define dso_local zeroext i1 @"?is_three@@YA_NPEAU?$Held@H@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i2
  %t3 = zext i2 %t2 to i32
  %t4 = icmp eq i32 %t3, 3
  ret i1 %t4
}

define dso_local i32 @"?chosen@@YAHPEAU?$Held@H@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i2
  %t3 = zext i2 %t2 to i32
  switch i32 %t3, label %L3 [
    i32 3, label %L2
  ]
L2:
  ret i32 7
L3:
  ret i32 1
L1:
  unreachable
}

define dso_local i64 @"?longer@@YA_JW4Few@?$Held@H@@@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = zext i32 %t0 to i64
  ret i64 %t1
}

define dso_local i64 @"?longer_sum@@YA_JW4Few@?$Held@H@@_J@Z"(i32 %a0, i64 %a1) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca i64, align 8
  store i32 %a0, ptr %v40, align 4
  store i64 %a1, ptr %v41, align 8
  %t0 = load i64, ptr %v41, align 8
  %t1 = load i32, ptr %v40, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = add nsw i64 %t0, %t2
  ret i64 %t3
}

define dso_local i64 @"?longer_still@@YA_KW4Few@?$Held@H@@_K@Z"(i32 %a0, i64 %a1) {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca i64, align 8
  store i32 %a0, ptr %v43, align 4
  store i64 %a1, ptr %v44, align 8
  %t0 = load i32, ptr %v43, align 4
  %t1 = load i64, ptr %v44, align 8
  %t2 = zext i32 %t0 to i64
  %t3 = mul i64 %t2, %t1
  ret i64 %t3
}

define dso_local double @"?floating@@YANW4Few@?$Held@H@@@Z"(i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = uitofp i32 %t0 to double
  ret double %t1
}

define dso_local double @"?floating_sum@@YANW4Few@?$Held@H@@N@Z"(i32 %a0, double %a1) {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca double, align 8
  store i32 %a0, ptr %v48, align 4
  store double %a1, ptr %v49, align 8
  %t0 = load double, ptr %v49, align 8
  %t1 = load i32, ptr %v48, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = fadd double %t0, %t2
  ret double %t3
}

define dso_local double @"?floating_choice@@YANW4Few@?$Held@H@@_N@Z"(i32 %a0, i1 zeroext %a1) {
L0:
  %v51 = alloca i32, align 4
  %v52 = alloca i8, align 1
  store i32 %a0, ptr %v51, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v52, align 1
  %t1 = load i8, ptr %v52, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v51, align 4
  %t4 = sitofp i32 %t3 to double
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi double [ %t4, %L1 ], [ 0x4004000000000000, %L2 ]
  ret double %t5
}

define dso_local zeroext i1 @"?below@@YA_NW4Few@?$Held@H@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = load i32, ptr %v55, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define dso_local zeroext i1 @"?below_zero@@YA_NW4Few@?$Held@H@@@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = icmp slt i32 %t0, 0
  ret i1 %t1
}

define dso_local i32 @"?halved@@YAHW4Few@?$Held@H@@@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = sdiv i32 %t0, 2
  %t2 = load i32, ptr %v59, align 4
  %t3 = srem i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?shifted@@YAHW4Few@?$Held@H@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = load i32, ptr %v62, align 4
  %t2 = ashr i32 %t0, %t1
  ret i32 %t2
}

define dso_local i64 @"?halved_long@@YA_JW4Long@?$Held@H@@@Z"(i64 %a0) {
L0:
  %v64 = alloca i64, align 8
  store i64 %a0, ptr %v64, align 8
  %t0 = load i64, ptr %v64, align 8
  %t1 = sext i32 2 to i64
  %t2 = sdiv i64 %t0, %t1
  ret i64 %t2
}

define dso_local double @"?floating_long@@YANW4Long@?$Held@H@@@Z"(i64 %a0) {
L0:
  %v66 = alloca i64, align 8
  store i64 %a0, ptr %v66, align 8
  %t0 = load i64, ptr %v66, align 8
  %t1 = uitofp i64 %t0 to double
  ret double %t1
}

define dso_local i64 @"?wide@@YA_JPEAU?$Held@H@@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i48, ptr %t1, align 1
  %t3 = trunc i48 %t2 to i41
  %t4 = zext i41 %t3 to i64
  ret i64 %t4
}

define dso_local i32 @"?which@@YAHH@Z"(i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  ret i32 1
}

define dso_local i32 @"?which@@YAHI@Z"(i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  ret i32 2
}

define dso_local i32 @"?which@@YAH_J@Z"(i64 %a0) {
L0:
  %v74 = alloca i64, align 8
  store i64 %a0, ptr %v74, align 8
  ret i32 3
}

define dso_local i32 @"?which@@YAH_K@Z"(i64 %a0) {
L0:
  %v76 = alloca i64, align 8
  store i64 %a0, ptr %v76, align 8
  ret i32 4
}

define dso_local i32 @"?which_of@@YAHPEAU?$Held@H@@@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"?which@@YAHH@Z"(i32 %t2)
  %t4 = load ptr, ptr %v78, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  %t6 = load i64, ptr %t5, align 8
  %t7 = call i32 @"?which@@YAH_J@Z"(i64 %t6)
  %t8 = mul nsw i32 10, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = call i32 @"?which@@YAHH@Z"(i32 4294967295)
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v78, align 8
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i2
  %t16 = zext i2 %t15 to i32
  %t17 = call i32 @"?which@@YAHH@Z"(i32 %t16)
  %t18 = mul nsw i32 1000, %t17
  %t19 = add nsw i32 %t12, %t18
  ret i32 %t19
}

define dso_local i32 @"?only@@YAHI@Z"(i32 %a0) {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  ret i32 5
}

define dso_local i32 @"?only@@YAHN@Z"(double %a0) {
L0:
  %v82 = alloca double, align 8
  store double %a0, ptr %v82, align 8
  ret i32 6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v89 = alloca [32 x i8], align 8
  %v90 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v89, i8 0, i64 32, i1 false)
  %t0 = trunc i32 3 to i8
  %t1 = load i8, ptr %v89, align 1
  %t2 = and i8 %t1, -4
  %t3 = and i8 %t0, 3
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v89, align 1
  %t6 = trunc i32 2 to i8
  %t7 = load i8, ptr %v89, align 1
  %t8 = and i8 %t7, -97
  %t9 = and i8 %t6, 3
  %t10 = shl i8 %t9, 5
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v89, align 1
  %t12 = trunc i32 4294967295 to i8
  %t13 = load i8, ptr %v89, align 1
  %t14 = and i8 %t13, -29
  %t15 = and i8 %t12, 7
  %t16 = shl i8 %t15, 2
  %t17 = or i8 %t14, %t16
  store i8 %t17, ptr %v89, align 1
  %t18 = getelementptr inbounds i8, ptr %v89, i64 8
  %t19 = trunc i64 1099511627776 to i48
  %t20 = load i48, ptr %t18, align 1
  %t21 = and i48 %t20, -2199023255552
  %t22 = and i48 %t19, 2199023255551
  %t23 = shl i48 %t22, 0
  %t24 = or i48 %t21, %t23
  store i48 %t24, ptr %t18, align 1
  %t25 = sub nsw i32 0, 1
  %t26 = getelementptr inbounds i8, ptr %v89, i64 16
  store i32 %t25, ptr %t26, align 4
  store i32 0, ptr %v90, align 4
  %t27 = call i32 @"?bits@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t28 = add nsw i32 3, 20
  %t29 = sub nsw i32 %t28, 100
  %t30 = icmp ne i32 %t27, %t29
  br i1 %t30, label %L1, label %L2
L1:
  %t31 = load i32, ptr %v90, align 4
  %t32 = or i32 %t31, 1
  store i32 %t32, ptr %v90, align 4
  br label %L2
L2:
  %t33 = call zeroext i1 @"?is_three@@YA_NPEAU?$Held@H@@@Z"(ptr %v89)
  %t34 = xor i1 %t33, true
  br i1 %t34, label %L4, label %L3
L3:
  %t35 = call i32 @"?chosen@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t36 = icmp ne i32 %t35, 7
  br label %L4
L4:
  %t37 = phi i1 [ true, %L2 ], [ %t36, %L3 ]
  br i1 %t37, label %L5, label %L6
L5:
  %t38 = load i32, ptr %v90, align 4
  %t39 = or i32 %t38, 2
  store i32 %t39, ptr %v90, align 4
  br label %L6
L6:
  %t40 = getelementptr inbounds i8, ptr %v89, i64 16
  %t41 = load i32, ptr %t40, align 4
  %t42 = call i64 @"?longer@@YA_JW4Few@?$Held@H@@@Z"(i32 %t41)
  %t43 = icmp ne i64 %t42, 4294967295
  br i1 %t43, label %L8, label %L7
L7:
  %t44 = sext i32 1 to i64
  %t45 = getelementptr inbounds i8, ptr %v89, i64 16
  %t46 = load i32, ptr %t45, align 4
  %t47 = call i64 @"?longer_sum@@YA_JW4Few@?$Held@H@@_J@Z"(i32 %t46, i64 %t44)
  %t48 = icmp ne i64 %t47, 4294967296
  br label %L8
L8:
  %t49 = phi i1 [ true, %L6 ], [ %t48, %L7 ]
  br i1 %t49, label %L10, label %L9
L9:
  %t50 = sext i32 2 to i64
  %t51 = getelementptr inbounds i8, ptr %v89, i64 16
  %t52 = load i32, ptr %t51, align 4
  %t53 = call i64 @"?longer_still@@YA_KW4Few@?$Held@H@@_K@Z"(i32 %t52, i64 %t50)
  %t54 = icmp ne i64 %t53, 8589934590
  br label %L10
L10:
  %t55 = phi i1 [ true, %L8 ], [ %t54, %L9 ]
  br i1 %t55, label %L11, label %L12
L11:
  %t56 = load i32, ptr %v90, align 4
  %t57 = or i32 %t56, 4
  store i32 %t57, ptr %v90, align 4
  br label %L12
L12:
  %t58 = getelementptr inbounds i8, ptr %v89, i64 16
  %t59 = load i32, ptr %t58, align 4
  %t60 = call double @"?floating@@YANW4Few@?$Held@H@@@Z"(i32 %t59)
  %t61 = fcmp une double %t60, 0x41EFFFFFFFE00000
  br i1 %t61, label %L14, label %L13
L13:
  %t62 = sitofp i32 1 to double
  %t63 = getelementptr inbounds i8, ptr %v89, i64 16
  %t64 = load i32, ptr %t63, align 4
  %t65 = call double @"?floating_sum@@YANW4Few@?$Held@H@@N@Z"(i32 %t64, double %t62)
  %t66 = sitofp i32 0 to double
  %t67 = fcmp une double %t65, %t66
  br label %L14
L14:
  %t68 = phi i1 [ true, %L12 ], [ %t67, %L13 ]
  br i1 %t68, label %L16, label %L15
L15:
  %t69 = getelementptr inbounds i8, ptr %v89, i64 16
  %t70 = load i32, ptr %t69, align 4
  %t71 = call double @"?floating_choice@@YANW4Few@?$Held@H@@_N@Z"(i32 %t70, i1 zeroext true)
  %t72 = sub nsw i32 0, 1
  %t73 = sitofp i32 %t72 to double
  %t74 = fcmp une double %t71, %t73
  br label %L16
L16:
  %t75 = phi i1 [ true, %L14 ], [ %t74, %L15 ]
  br i1 %t75, label %L17, label %L18
L17:
  %t76 = load i32, ptr %v90, align 4
  %t77 = or i32 %t76, 8
  store i32 %t77, ptr %v90, align 4
  br label %L18
L18:
  %t78 = getelementptr inbounds i8, ptr %v89, i64 16
  %t79 = load i32, ptr %t78, align 4
  %t80 = call zeroext i1 @"?below@@YA_NW4Few@?$Held@H@@0@Z"(i32 %t79, i32 1)
  %t81 = xor i1 %t80, true
  br i1 %t81, label %L20, label %L19
L19:
  %t82 = getelementptr inbounds i8, ptr %v89, i64 16
  %t83 = load i32, ptr %t82, align 4
  %t84 = call zeroext i1 @"?below_zero@@YA_NW4Few@?$Held@H@@@Z"(i32 %t83)
  %t85 = xor i1 %t84, true
  br label %L20
L20:
  %t86 = phi i1 [ true, %L18 ], [ %t85, %L19 ]
  br i1 %t86, label %L22, label %L21
L21:
  %t87 = getelementptr inbounds i8, ptr %v89, i64 16
  %t88 = load i32, ptr %t87, align 4
  %t89 = call i32 @"?halved@@YAHW4Few@?$Held@H@@@Z"(i32 %t88)
  %t90 = sub nsw i32 0, 1
  %t91 = icmp ne i32 %t89, %t90
  br label %L22
L22:
  %t92 = phi i1 [ true, %L20 ], [ %t91, %L21 ]
  br i1 %t92, label %L24, label %L23
L23:
  %t93 = getelementptr inbounds i8, ptr %v89, i64 16
  %t94 = load i32, ptr %t93, align 4
  %t95 = call i32 @"?shifted@@YAHW4Few@?$Held@H@@H@Z"(i32 %t94, i32 1)
  %t96 = sub nsw i32 0, 1
  %t97 = icmp ne i32 %t95, %t96
  br label %L24
L24:
  %t98 = phi i1 [ true, %L22 ], [ %t97, %L23 ]
  br i1 %t98, label %L25, label %L26
L25:
  %t99 = load i32, ptr %v90, align 4
  %t100 = or i32 %t99, 16
  store i32 %t100, ptr %v90, align 4
  br label %L26
L26:
  %t101 = call i64 @"?halved_long@@YA_JW4Long@?$Held@H@@@Z"(i64 1099511627776)
  %t102 = sext i32 39 to i64
  %t103 = shl i64 1, %t102
  %t104 = icmp ne i64 %t101, %t103
  br i1 %t104, label %L28, label %L27
L27:
  %t105 = call double @"?floating_long@@YANW4Long@?$Held@H@@@Z"(i64 1099511627776)
  %t106 = fcmp une double %t105, 0x4270000000000000
  br label %L28
L28:
  %t107 = phi i1 [ true, %L26 ], [ %t106, %L27 ]
  br i1 %t107, label %L30, label %L29
L29:
  %t108 = call i64 @"?wide@@YA_JPEAU?$Held@H@@@Z"(ptr %v89)
  %t109 = sext i32 40 to i64
  %t110 = shl i64 1, %t109
  %t111 = icmp ne i64 %t108, %t110
  br label %L30
L30:
  %t112 = phi i1 [ true, %L28 ], [ %t111, %L29 ]
  br i1 %t112, label %L31, label %L32
L31:
  %t113 = load i32, ptr %v90, align 4
  %t114 = or i32 %t113, 32
  store i32 %t114, ptr %v90, align 4
  br label %L32
L32:
  %t115 = call i32 @"?which_of@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t116 = icmp ne i32 %t115, 1131
  br i1 %t116, label %L34, label %L33
L33:
  %t117 = call i32 @"??$sum_of@D@@YAHXZ"()
  %t118 = sub nsw i32 0, 1
  %t119 = icmp ne i32 %t117, %t118
  br label %L34
L34:
  %t120 = phi i1 [ true, %L32 ], [ %t119, %L33 ]
  br i1 %t120, label %L35, label %L36
L35:
  %t121 = load i32, ptr %v90, align 4
  %t122 = or i32 %t121, 64
  store i32 %t122, ptr %v90, align 4
  br label %L36
L36:
  %t123 = load i32, ptr %v90, align 4
  ret i32 %t123
}

define linkonce_odr dso_local i32 @"??$sum_of@D@@YAHXZ"() comdat {
L0:
  %v87 = alloca i32, align 4
  %t0 = sub nsw i32 1, 2
  store i32 %t0, ptr %v87, align 4
  %t1 = load i32, ptr %v87, align 4
  ret i32 %t1
}

$"??$sum_of@D@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

