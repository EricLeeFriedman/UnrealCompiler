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
  %t0 = load i32, ptr %v89, align 1
  %t1 = and i32 %t0, -4
  %t2 = and i32 3, 3
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v89, align 1
  %t5 = load i32, ptr %v89, align 1
  %t6 = and i32 %t5, -97
  %t7 = and i32 2, 3
  %t8 = shl i32 %t7, 5
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v89, align 1
  %t10 = load i32, ptr %v89, align 1
  %t11 = and i32 %t10, -29
  %t12 = and i32 4294967295, 7
  %t13 = shl i32 %t12, 2
  %t14 = or i32 %t11, %t13
  store i32 %t14, ptr %v89, align 1
  %t15 = getelementptr inbounds i8, ptr %v89, i64 8
  %t16 = load i64, ptr %t15, align 1
  %t17 = and i64 %t16, -2199023255552
  %t18 = and i64 1099511627776, 2199023255551
  %t19 = shl i64 %t18, 0
  %t20 = or i64 %t17, %t19
  store i64 %t20, ptr %t15, align 1
  %t21 = sub nsw i32 0, 1
  %t22 = getelementptr inbounds i8, ptr %v89, i64 16
  store i32 %t21, ptr %t22, align 4
  store i32 0, ptr %v90, align 4
  %t23 = call i32 @"?bits@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t24 = add nsw i32 3, 20
  %t25 = sub nsw i32 %t24, 100
  %t26 = icmp ne i32 %t23, %t25
  br i1 %t26, label %L1, label %L2
L1:
  %t27 = load i32, ptr %v90, align 4
  %t28 = or i32 %t27, 1
  store i32 %t28, ptr %v90, align 4
  br label %L2
L2:
  %t29 = call zeroext i1 @"?is_three@@YA_NPEAU?$Held@H@@@Z"(ptr %v89)
  %t30 = xor i1 %t29, true
  br i1 %t30, label %L4, label %L3
L3:
  %t31 = call i32 @"?chosen@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t32 = icmp ne i32 %t31, 7
  br label %L4
L4:
  %t33 = phi i1 [ true, %L2 ], [ %t32, %L3 ]
  br i1 %t33, label %L5, label %L6
L5:
  %t34 = load i32, ptr %v90, align 4
  %t35 = or i32 %t34, 2
  store i32 %t35, ptr %v90, align 4
  br label %L6
L6:
  %t36 = getelementptr inbounds i8, ptr %v89, i64 16
  %t37 = load i32, ptr %t36, align 4
  %t38 = call i64 @"?longer@@YA_JW4Few@?$Held@H@@@Z"(i32 %t37)
  %t39 = icmp ne i64 %t38, 4294967295
  br i1 %t39, label %L8, label %L7
L7:
  %t40 = sext i32 1 to i64
  %t41 = getelementptr inbounds i8, ptr %v89, i64 16
  %t42 = load i32, ptr %t41, align 4
  %t43 = call i64 @"?longer_sum@@YA_JW4Few@?$Held@H@@_J@Z"(i32 %t42, i64 %t40)
  %t44 = icmp ne i64 %t43, 4294967296
  br label %L8
L8:
  %t45 = phi i1 [ true, %L6 ], [ %t44, %L7 ]
  br i1 %t45, label %L10, label %L9
L9:
  %t46 = sext i32 2 to i64
  %t47 = getelementptr inbounds i8, ptr %v89, i64 16
  %t48 = load i32, ptr %t47, align 4
  %t49 = call i64 @"?longer_still@@YA_KW4Few@?$Held@H@@_K@Z"(i32 %t48, i64 %t46)
  %t50 = icmp ne i64 %t49, 8589934590
  br label %L10
L10:
  %t51 = phi i1 [ true, %L8 ], [ %t50, %L9 ]
  br i1 %t51, label %L11, label %L12
L11:
  %t52 = load i32, ptr %v90, align 4
  %t53 = or i32 %t52, 4
  store i32 %t53, ptr %v90, align 4
  br label %L12
L12:
  %t54 = getelementptr inbounds i8, ptr %v89, i64 16
  %t55 = load i32, ptr %t54, align 4
  %t56 = call double @"?floating@@YANW4Few@?$Held@H@@@Z"(i32 %t55)
  %t57 = fcmp une double %t56, 0x41EFFFFFFFE00000
  br i1 %t57, label %L14, label %L13
L13:
  %t58 = sitofp i32 1 to double
  %t59 = getelementptr inbounds i8, ptr %v89, i64 16
  %t60 = load i32, ptr %t59, align 4
  %t61 = call double @"?floating_sum@@YANW4Few@?$Held@H@@N@Z"(i32 %t60, double %t58)
  %t62 = sitofp i32 0 to double
  %t63 = fcmp une double %t61, %t62
  br label %L14
L14:
  %t64 = phi i1 [ true, %L12 ], [ %t63, %L13 ]
  br i1 %t64, label %L16, label %L15
L15:
  %t65 = getelementptr inbounds i8, ptr %v89, i64 16
  %t66 = load i32, ptr %t65, align 4
  %t67 = call double @"?floating_choice@@YANW4Few@?$Held@H@@_N@Z"(i32 %t66, i1 zeroext true)
  %t68 = sub nsw i32 0, 1
  %t69 = sitofp i32 %t68 to double
  %t70 = fcmp une double %t67, %t69
  br label %L16
L16:
  %t71 = phi i1 [ true, %L14 ], [ %t70, %L15 ]
  br i1 %t71, label %L17, label %L18
L17:
  %t72 = load i32, ptr %v90, align 4
  %t73 = or i32 %t72, 8
  store i32 %t73, ptr %v90, align 4
  br label %L18
L18:
  %t74 = getelementptr inbounds i8, ptr %v89, i64 16
  %t75 = load i32, ptr %t74, align 4
  %t76 = call zeroext i1 @"?below@@YA_NW4Few@?$Held@H@@0@Z"(i32 %t75, i32 1)
  %t77 = xor i1 %t76, true
  br i1 %t77, label %L20, label %L19
L19:
  %t78 = getelementptr inbounds i8, ptr %v89, i64 16
  %t79 = load i32, ptr %t78, align 4
  %t80 = call zeroext i1 @"?below_zero@@YA_NW4Few@?$Held@H@@@Z"(i32 %t79)
  %t81 = xor i1 %t80, true
  br label %L20
L20:
  %t82 = phi i1 [ true, %L18 ], [ %t81, %L19 ]
  br i1 %t82, label %L22, label %L21
L21:
  %t83 = getelementptr inbounds i8, ptr %v89, i64 16
  %t84 = load i32, ptr %t83, align 4
  %t85 = call i32 @"?halved@@YAHW4Few@?$Held@H@@@Z"(i32 %t84)
  %t86 = sub nsw i32 0, 1
  %t87 = icmp ne i32 %t85, %t86
  br label %L22
L22:
  %t88 = phi i1 [ true, %L20 ], [ %t87, %L21 ]
  br i1 %t88, label %L24, label %L23
L23:
  %t89 = getelementptr inbounds i8, ptr %v89, i64 16
  %t90 = load i32, ptr %t89, align 4
  %t91 = call i32 @"?shifted@@YAHW4Few@?$Held@H@@H@Z"(i32 %t90, i32 1)
  %t92 = sub nsw i32 0, 1
  %t93 = icmp ne i32 %t91, %t92
  br label %L24
L24:
  %t94 = phi i1 [ true, %L22 ], [ %t93, %L23 ]
  br i1 %t94, label %L25, label %L26
L25:
  %t95 = load i32, ptr %v90, align 4
  %t96 = or i32 %t95, 16
  store i32 %t96, ptr %v90, align 4
  br label %L26
L26:
  %t97 = call i64 @"?halved_long@@YA_JW4Long@?$Held@H@@@Z"(i64 1099511627776)
  %t98 = sext i32 39 to i64
  %t99 = shl i64 1, %t98
  %t100 = icmp ne i64 %t97, %t99
  br i1 %t100, label %L28, label %L27
L27:
  %t101 = call double @"?floating_long@@YANW4Long@?$Held@H@@@Z"(i64 1099511627776)
  %t102 = fcmp une double %t101, 0x4270000000000000
  br label %L28
L28:
  %t103 = phi i1 [ true, %L26 ], [ %t102, %L27 ]
  br i1 %t103, label %L30, label %L29
L29:
  %t104 = call i64 @"?wide@@YA_JPEAU?$Held@H@@@Z"(ptr %v89)
  %t105 = sext i32 40 to i64
  %t106 = shl i64 1, %t105
  %t107 = icmp ne i64 %t104, %t106
  br label %L30
L30:
  %t108 = phi i1 [ true, %L28 ], [ %t107, %L29 ]
  br i1 %t108, label %L31, label %L32
L31:
  %t109 = load i32, ptr %v90, align 4
  %t110 = or i32 %t109, 32
  store i32 %t110, ptr %v90, align 4
  br label %L32
L32:
  %t111 = call i32 @"?which_of@@YAHPEAU?$Held@H@@@Z"(ptr %v89)
  %t112 = icmp ne i32 %t111, 1131
  br i1 %t112, label %L34, label %L33
L33:
  %t113 = call i32 @"??$sum_of@D@@YAHXZ"()
  %t114 = sub nsw i32 0, 1
  %t115 = icmp ne i32 %t113, %t114
  br label %L34
L34:
  %t116 = phi i1 [ true, %L32 ], [ %t115, %L33 ]
  br i1 %t116, label %L35, label %L36
L35:
  %t117 = load i32, ptr %v90, align 4
  %t118 = or i32 %t117, 64
  store i32 %t118, ptr %v90, align 4
  br label %L36
L36:
  %t119 = load i32, ptr %v90, align 4
  ret i32 %t119
}

define linkonce_odr dso_local i32 @"??$sum_of@D@@YAHXZ"() comdat {
L0:
  %v87 = alloca i32, align 4
  store i32 4294967295, ptr %v87, align 4
  %t0 = load i32, ptr %v87, align 4
  ret i32 %t0
}

$"??$sum_of@D@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

