target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?mixed@@YAHXZ"() {
L0:
  %v51 = alloca [16 x i8], align 4
  %v52 = alloca [16 x i8], align 4
  %v53 = alloca [16 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  %t1 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t0)
  %t2 = load i32, ptr %v51, align 1
  %t3 = and i32 %t2, -16
  %t4 = and i32 9, 15
  %t5 = shl i32 %t4, 0
  %t6 = or i32 %t3, %t5
  store i32 %t6, ptr %v51, align 1
  %t7 = load i32, ptr %v51, align 1
  %t8 = and i32 %t7, -8177
  %t9 = and i32 300, 511
  %t10 = shl i32 %t9, 4
  %t11 = or i32 %t8, %t10
  store i32 %t11, ptr %v51, align 1
  %t12 = sub nsw i32 0, 7
  %t13 = getelementptr inbounds i8, ptr %v51, i64 8
  %t14 = load i32, ptr %t13, align 1
  %t15 = and i32 %t14, -64
  %t16 = and i32 %t12, 63
  %t17 = shl i32 %t16, 0
  %t18 = or i32 %t15, %t17
  store i32 %t18, ptr %t13, align 1
  %t19 = getelementptr inbounds i8, ptr %v51, i64 12
  %t20 = zext i1 true to i8
  %t21 = load i8, ptr %t19, align 1
  %t22 = and i8 %t21, -2
  %t23 = and i8 %t20, 1
  %t24 = shl i8 %t23, 0
  %t25 = or i8 %t22, %t24
  store i8 %t25, ptr %t19, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v52, ptr align 4 %v51, i64 2, i1 false)
  %t26 = getelementptr inbounds i8, ptr %v52, i64 4
  %t27 = getelementptr inbounds i8, ptr %v51, i64 4
  %t28 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %t26, ptr %t27)
  %t29 = getelementptr inbounds i8, ptr %v52, i64 8
  %t30 = getelementptr inbounds i8, ptr %v51, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t29, ptr align 4 %t30, i64 5, i1 false)
  %t31 = getelementptr inbounds i8, ptr %v53, i64 4
  %t32 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t31)
  %t33 = load i32, ptr %v53, align 1
  %t34 = and i32 %t33, -16
  %t35 = and i32 1, 15
  %t36 = shl i32 %t35, 0
  %t37 = or i32 %t34, %t36
  store i32 %t37, ptr %v53, align 1
  %t38 = load i32, ptr %v53, align 1
  %t39 = and i32 %t38, -8177
  %t40 = and i32 2, 511
  %t41 = shl i32 %t40, 4
  %t42 = or i32 %t39, %t41
  store i32 %t42, ptr %v53, align 1
  %t43 = getelementptr inbounds i8, ptr %v53, i64 8
  %t44 = load i32, ptr %t43, align 1
  %t45 = and i32 %t44, -64
  %t46 = and i32 3, 63
  %t47 = shl i32 %t46, 0
  %t48 = or i32 %t45, %t47
  store i32 %t48, ptr %t43, align 1
  %t49 = getelementptr inbounds i8, ptr %v53, i64 12
  %t50 = zext i1 false to i8
  %t51 = load i8, ptr %t49, align 1
  %t52 = and i8 %t51, -2
  %t53 = and i8 %t50, 1
  %t54 = shl i8 %t53, 0
  %t55 = or i8 %t52, %t54
  store i8 %t55, ptr %t49, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v52, i64 2, i1 false)
  %t56 = getelementptr inbounds i8, ptr %v53, i64 4
  %t57 = getelementptr inbounds i8, ptr %v52, i64 4
  %t58 = load i32, ptr %t57, align 4
  store i32 %t58, ptr %t56, align 4
  %t59 = getelementptr inbounds i8, ptr %v53, i64 8
  %t60 = getelementptr inbounds i8, ptr %v52, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t59, ptr align 4 %t60, i64 5, i1 false)
  %t61 = load i8, ptr %v52, align 1
  %t62 = trunc i8 %t61 to i4
  %t63 = zext i4 %t62 to i32
  %t64 = load i16, ptr %v52, align 1
  %t65 = lshr i16 %t64, 4
  %t66 = trunc i16 %t65 to i9
  %t67 = zext i9 %t66 to i32
  %t68 = add nsw i32 %t63, %t67
  %t69 = getelementptr inbounds i8, ptr %v52, i64 4
  %t70 = load i32, ptr %t69, align 4
  %t71 = mul nsw i32 %t70, 1000
  %t72 = add nsw i32 %t68, %t71
  %t73 = getelementptr inbounds i8, ptr %v52, i64 8
  %t74 = load i8, ptr %t73, align 1
  %t75 = trunc i8 %t74 to i6
  %t76 = sext i6 %t75 to i32
  %t77 = add nsw i32 %t72, %t76
  %t78 = getelementptr inbounds i8, ptr %v52, i64 12
  %t79 = load i8, ptr %t78, align 1
  %t80 = trunc i8 %t79 to i1
  br i1 %t80, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t81 = phi i32 [ 50, %L1 ], [ 0, %L2 ]
  %t82 = add nsw i32 %t77, %t81
  %t83 = load i16, ptr %v53, align 1
  %t84 = lshr i16 %t83, 4
  %t85 = trunc i16 %t84 to i9
  %t86 = zext i9 %t85 to i32
  %t87 = add nsw i32 %t82, %t86
  %t88 = getelementptr inbounds i8, ptr %v53, i64 8
  %t89 = load i8, ptr %t88, align 1
  %t90 = trunc i8 %t89 to i6
  %t91 = sext i6 %t90 to i32
  %t92 = add nsw i32 %t87, %t91
  ret i32 %t92
}

define dso_local i32 @"?take@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?read@@YAHAEBUState@@@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = load ptr, ptr %v56, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = lshr i8 %t5, 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t3, %t9
  %t11 = load ptr, ptr %v56, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = lshr i8 %t12, 2
  %t14 = trunc i8 %t13 to i3
  %t15 = zext i3 %t14 to i32
  %t16 = mul nsw i32 %t15, 4
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr %v56, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = lshr i8 %t19, 5
  %t21 = trunc i8 %t20 to i3
  %t22 = zext i3 %t21 to i32
  %t23 = mul nsw i32 %t22, 32
  %t24 = add nsw i32 %t17, %t23
  %t25 = load ptr, ptr %v56, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  %t27 = load i24, ptr %t26, align 1
  %t28 = trunc i24 %t27 to i20
  %t29 = zext i20 %t28 to i32
  %t30 = srem i32 %t29, 1000
  %t31 = add nsw i32 %t24, %t30
  %t32 = load ptr, ptr %v56, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 10
  %t34 = load i16, ptr %t33, align 1
  %t35 = lshr i16 %t34, 4
  %t36 = trunc i16 %t35 to i12
  %t37 = zext i12 %t36 to i32
  %t38 = add nsw i32 %t31, %t37
  %t39 = load ptr, ptr %v56, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 12
  %t41 = load i8, ptr %t40, align 1
  %t42 = trunc i8 %t41 to i5
  %t43 = sext i5 %t42 to i32
  %t44 = mul nsw i32 %t43, 3
  %t45 = add nsw i32 %t38, %t44
  %t46 = load ptr, ptr %v56, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 12
  %t48 = load i16, ptr %t47, align 1
  %t49 = lshr i16 %t48, 5
  %t50 = trunc i16 %t49 to i11
  %t51 = sext i11 %t50 to i32
  %t52 = add nsw i32 %t45, %t51
  %t53 = load ptr, ptr %v56, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 16
  %t55 = load i8, ptr %t54, align 1
  %t56 = trunc i8 %t55 to i1
  br i1 %t56, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t57 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  %t58 = add nsw i32 %t52, %t57
  %t59 = load ptr, ptr %v56, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 16
  %t61 = load i8, ptr %t60, align 1
  %t62 = lshr i8 %t61, 1
  %t63 = trunc i8 %t62 to i2
  %t64 = zext i2 %t63 to i8
  %t65 = zext i8 %t64 to i32
  %t66 = mul nsw i32 %t65, 11
  %t67 = add nsw i32 %t58, %t66
  ret i32 %t67
}

define dso_local i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i40, ptr %t1, align 1
  %t3 = zext i40 %t2 to i64
  %t4 = sext i32 100000 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = load ptr, ptr %v58, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 29
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i3
  %t10 = zext i3 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 %t5, %t12
  %t14 = load ptr, ptr %v58, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 29
  %t16 = load i24, ptr %t15, align 1
  %t17 = lshr i24 %t16, 3
  %t18 = trunc i24 %t17 to i21
  %t19 = sext i21 %t18 to i32
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 %t13, %t20
  ret i64 %t21
}

define dso_local void @"?write@@YAXAEAUState@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %a0, ptr %v60, align 8
  store i32 %a1, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = and i32 %t0, 1
  %t2 = load ptr, ptr %v60, align 8
  %t3 = trunc i32 %t1 to i8
  %t4 = load i8, ptr %t2, align 1
  %t5 = and i8 %t4, -2
  %t6 = and i8 %t3, 1
  %t7 = shl i8 %t6, 0
  %t8 = or i8 %t5, %t7
  store i8 %t8, ptr %t2, align 1
  %t9 = load ptr, ptr %v60, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = icmp ne i32 %t12, 0
  %t14 = xor i1 %t13, true
  %t15 = load ptr, ptr %v60, align 8
  %t16 = zext i1 %t14 to i8
  %t17 = load i8, ptr %t15, align 1
  %t18 = and i8 %t17, -3
  %t19 = and i8 %t16, 1
  %t20 = shl i8 %t19, 1
  %t21 = or i8 %t18, %t20
  store i8 %t21, ptr %t15, align 1
  %t22 = load i32, ptr %v61, align 4
  %t23 = load ptr, ptr %v60, align 8
  %t24 = trunc i32 %t22 to i8
  %t25 = load i8, ptr %t23, align 1
  %t26 = and i8 %t25, -29
  %t27 = and i8 %t24, 7
  %t28 = shl i8 %t27, 2
  %t29 = or i8 %t26, %t28
  store i8 %t29, ptr %t23, align 1
  %t30 = load ptr, ptr %v60, align 8
  %t31 = trunc i32 5 to i8
  %t32 = load i8, ptr %t30, align 1
  %t33 = and i8 %t32, -225
  %t34 = and i8 %t31, 7
  %t35 = shl i8 %t34, 5
  %t36 = or i8 %t33, %t35
  store i8 %t36, ptr %t30, align 1
  %t37 = load i32, ptr %v61, align 4
  %t38 = add nsw i32 703710, %t37
  %t39 = load ptr, ptr %v60, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 8
  %t41 = load i32, ptr %t40, align 1
  %t42 = and i32 %t41, -1048576
  %t43 = and i32 %t38, 1048575
  %t44 = shl i32 %t43, 0
  %t45 = or i32 %t42, %t44
  store i32 %t45, ptr %t40, align 1
  %t46 = load ptr, ptr %v60, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 10
  %t48 = getelementptr inbounds i8, ptr %t47, i64 -2
  %t49 = load i32, ptr %t48, align 1
  %t50 = and i32 %t49, -4293918721
  %t51 = and i32 4095, 4095
  %t52 = shl i32 %t51, 20
  %t53 = or i32 %t50, %t52
  store i32 %t53, ptr %t48, align 1
  %t54 = load i32, ptr %v61, align 4
  %t55 = sub nsw i32 0, %t54
  %t56 = load ptr, ptr %v60, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 12
  %t58 = load i32, ptr %t57, align 1
  %t59 = and i32 %t58, -32
  %t60 = and i32 %t55, 31
  %t61 = shl i32 %t60, 0
  %t62 = or i32 %t59, %t61
  store i32 %t62, ptr %t57, align 1
  %t63 = sub nsw i32 0, 1000
  %t64 = load ptr, ptr %v60, align 8
  %t65 = getelementptr inbounds i8, ptr %t64, i64 12
  %t66 = load i32, ptr %t65, align 1
  %t67 = and i32 %t66, -65505
  %t68 = and i32 %t63, 2047
  %t69 = shl i32 %t68, 5
  %t70 = or i32 %t67, %t69
  store i32 %t70, ptr %t65, align 1
  %t71 = load i32, ptr %v61, align 4
  %t72 = icmp sgt i32 %t71, 2
  %t73 = load ptr, ptr %v60, align 8
  %t74 = getelementptr inbounds i8, ptr %t73, i64 16
  %t75 = zext i1 %t72 to i8
  %t76 = load i8, ptr %t74, align 1
  %t77 = and i8 %t76, -2
  %t78 = and i8 %t75, 1
  %t79 = shl i8 %t78, 0
  %t80 = or i8 %t77, %t79
  store i8 %t80, ptr %t74, align 1
  %t81 = load ptr, ptr %v60, align 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 16
  %t83 = load i8, ptr %t82, align 1
  %t84 = and i8 %t83, -7
  %t85 = and i8 2, 3
  %t86 = shl i8 %t85, 1
  %t87 = or i8 %t84, %t86
  store i8 %t87, ptr %t82, align 1
  %t88 = load i32, ptr %v61, align 4
  %t89 = sext i32 %t88 to i64
  %t90 = sub i64 1099511627775, %t89
  %t91 = load ptr, ptr %v60, align 8
  %t92 = getelementptr inbounds i8, ptr %t91, i64 24
  %t93 = load i64, ptr %t92, align 1
  %t94 = and i64 %t93, -1099511627776
  %t95 = and i64 %t90, 1099511627775
  %t96 = shl i64 %t95, 0
  %t97 = or i64 %t94, %t96
  store i64 %t97, ptr %t92, align 1
  %t98 = load ptr, ptr %v60, align 8
  %t99 = getelementptr inbounds i8, ptr %t98, i64 29
  %t100 = sext i32 9 to i64
  %t101 = getelementptr inbounds i8, ptr %t99, i64 -5
  %t102 = load i64, ptr %t101, align 1
  %t103 = and i64 %t102, -7696581394433
  %t104 = and i64 %t100, 7
  %t105 = shl i64 %t104, 40
  %t106 = or i64 %t103, %t105
  store i64 %t106, ptr %t101, align 1
  %t107 = sub nsw i32 0, 123456
  %t108 = load ptr, ptr %v60, align 8
  %t109 = getelementptr inbounds i8, ptr %t108, i64 29
  %t110 = sext i32 %t107 to i64
  %t111 = getelementptr inbounds i8, ptr %t109, i64 -5
  %t112 = load i64, ptr %t111, align 1
  %t113 = and i64 %t112, 8796093022207
  %t114 = and i64 %t110, 2097151
  %t115 = shl i64 %t114, 43
  %t116 = or i64 %t113, %t115
  store i64 %t116, ptr %t111, align 1
  ret void
}

define dso_local i32 @"?change@@YAHAEAUState@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 2
  %t3 = trunc i8 %t2 to i3
  %t4 = zext i3 %t3 to i32
  %t5 = add nsw i32 %t4, 3
  %t6 = trunc i32 %t5 to i8
  %t7 = load i8, ptr %t0, align 1
  %t8 = and i8 %t7, -29
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 2
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %t0, align 1
  %t12 = load ptr, ptr %v63, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i24, ptr %t13, align 1
  %t15 = trunc i24 %t14 to i20
  %t16 = zext i20 %t15 to i32
  %t17 = sub nsw i32 %t16, 5
  %t18 = load i32, ptr %t13, align 1
  %t19 = and i32 %t18, -1048576
  %t20 = and i32 %t17, 1048575
  %t21 = shl i32 %t20, 0
  %t22 = or i32 %t19, %t21
  store i32 %t22, ptr %t13, align 1
  %t23 = load ptr, ptr %v63, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 12
  %t25 = load i8, ptr %t24, align 1
  %t26 = trunc i8 %t25 to i5
  %t27 = sext i5 %t26 to i32
  %t28 = add nsw i32 %t27, 1
  %t29 = load i32, ptr %t24, align 1
  %t30 = and i32 %t29, -32
  %t31 = and i32 %t28, 31
  %t32 = shl i32 %t31, 0
  %t33 = or i32 %t30, %t32
  store i32 %t33, ptr %t24, align 1
  %t34 = load ptr, ptr %v63, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 12
  %t36 = load i16, ptr %t35, align 1
  %t37 = lshr i16 %t36, 5
  %t38 = trunc i16 %t37 to i11
  %t39 = sext i11 %t38 to i32
  %t40 = add nsw i32 %t39, 1
  %t41 = load i32, ptr %t35, align 1
  %t42 = and i32 %t41, -65505
  %t43 = and i32 %t40, 2047
  %t44 = shl i32 %t43, 5
  %t45 = or i32 %t42, %t44
  store i32 %t45, ptr %t35, align 1
  %t46 = load ptr, ptr %v63, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 10
  %t48 = load i16, ptr %t47, align 1
  %t49 = lshr i16 %t48, 4
  %t50 = trunc i16 %t49 to i12
  %t51 = zext i12 %t50 to i32
  %t52 = ashr i32 %t51, 2
  %t53 = getelementptr inbounds i8, ptr %t47, i64 -2
  %t54 = load i32, ptr %t53, align 1
  %t55 = and i32 %t54, -4293918721
  %t56 = and i32 %t52, 4095
  %t57 = shl i32 %t56, 20
  %t58 = or i32 %t55, %t57
  store i32 %t58, ptr %t53, align 1
  %t59 = load ptr, ptr %v63, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 24
  %t61 = load i40, ptr %t60, align 1
  %t62 = zext i40 %t61 to i64
  %t63 = sext i32 1 to i64
  %t64 = or i64 %t62, %t63
  %t65 = load i64, ptr %t60, align 1
  %t66 = and i64 %t65, -1099511627776
  %t67 = and i64 %t64, 1099511627775
  %t68 = shl i64 %t67, 0
  %t69 = or i64 %t66, %t68
  store i64 %t69, ptr %t60, align 1
  %t70 = load ptr, ptr %v63, align 8
  %t71 = getelementptr inbounds i8, ptr %t70, i64 29
  %t72 = load i24, ptr %t71, align 1
  %t73 = lshr i24 %t72, 3
  %t74 = trunc i24 %t73 to i21
  %t75 = sext i21 %t74 to i32
  %t76 = mul nsw i32 %t75, 2
  %t77 = sext i32 %t76 to i64
  %t78 = getelementptr inbounds i8, ptr %t71, i64 -5
  %t79 = load i64, ptr %t78, align 1
  %t80 = and i64 %t79, 8796093022207
  %t81 = and i64 %t77, 2097151
  %t82 = shl i64 %t81, 43
  %t83 = or i64 %t80, %t82
  store i64 %t83, ptr %t78, align 1
  %t84 = load ptr, ptr %v63, align 8
  %t85 = trunc i32 2 to i8
  %t86 = load i8, ptr %t84, align 1
  %t87 = and i8 %t86, -225
  %t88 = and i8 %t85, 7
  %t89 = shl i8 %t88, 5
  %t90 = or i8 %t87, %t89
  store i8 %t90, ptr %t84, align 1
  %t91 = load i8, ptr %t84, align 1
  %t92 = lshr i8 %t91, 5
  %t93 = trunc i8 %t92 to i3
  %t94 = zext i3 %t93 to i32
  %t95 = load ptr, ptr %v63, align 8
  %t96 = load i8, ptr %t95, align 1
  %t97 = lshr i8 %t96, 5
  %t98 = trunc i8 %t97 to i3
  %t99 = zext i3 %t98 to i32
  %t100 = add nsw i32 %t94, %t99
  ret i32 %t100
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v66 = alloca [32 x i8], align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 1000, ptr %t0, align 4
  call void @"?write@@YAXAEAUState@@H@Z"(ptr %v66, i32 3)
  %t1 = call i32 @"?read@@YAHAEBUState@@@Z"(ptr %v66)
  %t2 = call i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %v66)
  %t3 = sext i32 100000 to i64
  %t4 = srem i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr %v67, align 4
  %t7 = call i32 @"?change@@YAHAEAUState@@@Z"(ptr %v66)
  store i32 %t7, ptr %v68, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v69, ptr align 8 %v66, i64 32, i1 false)
  call void @"?set_mode@State@@QEAAXH@Z"(ptr %v69, i32 6)
  %t8 = load i32, ptr %v67, align 4
  %t9 = load i32, ptr %v68, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?read@@YAHAEBUState@@@Z"(ptr %v66)
  %t12 = srem i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i64 @"?read_big@@YA_JPEBUState@@@Z"(ptr %v66)
  %t15 = sext i32 9973 to i64
  %t16 = srem i64 %t14, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = getelementptr inbounds i8, ptr %v66, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?get_mode@State@@QEBAHXZ"(ptr %v69)
  %t23 = add nsw i32 %t21, %t22
  %t24 = call zeroext i1 @"?is_loading@State@@QEBA_NXZ"(ptr %v69)
  br i1 %t24, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t25 = phi i32 [ 3, %L1 ], [ 0, %L2 ]
  %t26 = add nsw i32 %t23, %t25
  %t27 = call zeroext i1 @"?is_saving@State@@QEBA_NXZ"(ptr %v69)
  br i1 %t27, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t28 = phi i32 [ 5, %L4 ], [ 0, %L5 ]
  %t29 = add nsw i32 %t26, %t28
  %t30 = getelementptr inbounds i8, ptr %v66, i64 12
  %t31 = load i8, ptr %t30, align 1
  %t32 = trunc i8 %t31 to i5
  %t33 = sext i5 %t32 to i32
  store i32 %t33, ptr %m0, align 4
  %t34 = call i32 @"?take@@YAHAEBH@Z"(ptr %m0)
  %t35 = add nsw i32 %t29, %t34
  %t36 = getelementptr inbounds i8, ptr %v66, i64 8
  %t37 = load i24, ptr %t36, align 1
  %t38 = trunc i24 %t37 to i20
  %t39 = zext i20 %t38 to i32
  store i32 %t39, ptr %m1, align 4
  %t40 = call i32 @"?take@@YAHAEBH@Z"(ptr %m1)
  %t41 = add nsw i32 %t35, %t40
  %t42 = call i32 @"?mixed@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  ret i32 %t43
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?set_mode@State@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 %t0 to i8
  %t3 = load i8, ptr %t1, align 1
  %t4 = and i8 %t3, -29
  %t5 = and i8 %t2, 7
  %t6 = shl i8 %t5, 2
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr %t1, align 1
  ret void
}

$"?set_mode@State@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get_mode@State@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 2
  %t3 = trunc i8 %t2 to i3
  %t4 = zext i3 %t3 to i32
  ret i32 %t4
}

$"?get_mode@State@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?is_loading@State@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"?is_loading@State@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?is_saving@State@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = lshr i8 %t1, 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  ret i1 %t5
}

$"?is_saving@State@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

