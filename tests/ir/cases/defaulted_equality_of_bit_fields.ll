target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [32 x i8], align 8
  %v27 = alloca [32 x i8], align 8
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 32, i1 false)
  %t0 = trunc i32 5 to i8
  %t1 = load i8, ptr %v26, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v26, align 1
  %t6 = getelementptr inbounds i8, ptr %v26, i64 4
  %t7 = zext i1 true to i8
  %t8 = load i8, ptr %t6, align 1
  %t9 = and i8 %t8, -2
  %t10 = and i8 %t7, 1
  %t11 = shl i8 %t10, 0
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %t6, align 1
  %t13 = getelementptr inbounds i8, ptr %v26, i64 4
  %t14 = load i8, ptr %t13, align 1
  %t15 = and i8 %t14, -7
  %t16 = and i8 2, 3
  %t17 = shl i8 %t16, 1
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %t13, align 1
  %t19 = getelementptr inbounds i8, ptr %v26, i64 8
  %t20 = sub nsw i32 0, 3
  %t21 = trunc i32 %t20 to i8
  %t22 = load i8, ptr %t19, align 1
  %t23 = and i8 %t22, -32
  %t24 = and i8 %t21, 31
  %t25 = shl i8 %t24, 0
  %t26 = or i8 %t23, %t25
  store i8 %t26, ptr %t19, align 1
  %t27 = getelementptr inbounds i8, ptr %v26, i64 16
  %t28 = sext i32 35 to i64
  %t29 = shl i64 1, %t28
  %t30 = trunc i64 %t29 to i40
  %t31 = load i40, ptr %t27, align 1
  %t32 = and i40 %t31, -1099511627776
  %t33 = and i40 %t30, 1099511627775
  %t34 = shl i40 %t33, 0
  %t35 = or i40 %t32, %t34
  store i40 %t35, ptr %t27, align 1
  %t36 = getelementptr inbounds i8, ptr %v26, i64 24
  store i32 9, ptr %t36, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %v26, i64 32, i1 false)
  %t37 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t37, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t38 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t38, ptr %v28, align 4
  %t39 = getelementptr inbounds i8, ptr %v27, i64 8
  %t40 = trunc i32 3 to i8
  %t41 = load i8, ptr %t39, align 1
  %t42 = and i8 %t41, -32
  %t43 = and i8 %t40, 31
  %t44 = shl i8 %t43, 0
  %t45 = or i8 %t42, %t44
  store i8 %t45, ptr %t39, align 1
  %t46 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t46, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t47 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t48 = load i32, ptr %v28, align 4
  %t49 = add nsw i32 %t48, %t47
  store i32 %t49, ptr %v28, align 4
  %t50 = sub nsw i32 0, 3
  %t51 = getelementptr inbounds i8, ptr %v27, i64 8
  %t52 = trunc i32 %t50 to i8
  %t53 = load i8, ptr %t51, align 1
  %t54 = and i8 %t53, -32
  %t55 = and i8 %t52, 31
  %t56 = shl i8 %t55, 0
  %t57 = or i8 %t54, %t56
  store i8 %t57, ptr %t51, align 1
  %t58 = getelementptr inbounds i8, ptr %v27, i64 16
  %t59 = sext i32 1 to i64
  %t60 = trunc i64 %t59 to i40
  %t61 = load i40, ptr %t58, align 1
  %t62 = and i40 %t61, -1099511627776
  %t63 = and i40 %t60, 1099511627775
  %t64 = shl i40 %t63, 0
  %t65 = or i40 %t62, %t64
  store i40 %t65, ptr %t58, align 1
  %t66 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t66, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t67 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t68 = load i32, ptr %v28, align 4
  %t69 = add nsw i32 %t68, %t67
  store i32 %t69, ptr %v28, align 4
  %t70 = sext i32 35 to i64
  %t71 = shl i64 1, %t70
  %t72 = getelementptr inbounds i8, ptr %v27, i64 16
  %t73 = trunc i64 %t71 to i40
  %t74 = load i40, ptr %t72, align 1
  %t75 = and i40 %t74, -1099511627776
  %t76 = and i40 %t73, 1099511627775
  %t77 = shl i40 %t76, 0
  %t78 = or i40 %t75, %t77
  store i40 %t78, ptr %t72, align 1
  %t79 = getelementptr inbounds i8, ptr %v27, i64 4
  %t80 = zext i1 false to i8
  %t81 = load i8, ptr %t79, align 1
  %t82 = and i8 %t81, -2
  %t83 = and i8 %t80, 1
  %t84 = shl i8 %t83, 0
  %t85 = or i8 %t82, %t84
  store i8 %t85, ptr %t79, align 1
  %t86 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t86, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t87 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t88 = load i32, ptr %v28, align 4
  %t89 = add nsw i32 %t88, %t87
  store i32 %t89, ptr %v28, align 4
  %t90 = getelementptr inbounds i8, ptr %v27, i64 4
  %t91 = zext i1 true to i8
  %t92 = load i8, ptr %t90, align 1
  %t93 = and i8 %t92, -2
  %t94 = and i8 %t91, 1
  %t95 = shl i8 %t94, 0
  %t96 = or i8 %t93, %t95
  store i8 %t96, ptr %t90, align 1
  %t97 = getelementptr inbounds i8, ptr %v27, i64 4
  %t98 = load i8, ptr %t97, align 1
  %t99 = and i8 %t98, -7
  %t100 = and i8 1, 3
  %t101 = shl i8 %t100, 1
  %t102 = or i8 %t99, %t101
  store i8 %t102, ptr %t97, align 1
  %t103 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t103, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t104 = phi i32 [ 10000, %L13 ], [ 0, %L14 ]
  %t105 = load i32, ptr %v28, align 4
  %t106 = add nsw i32 %t105, %t104
  store i32 %t106, ptr %v28, align 4
  %t107 = getelementptr inbounds i8, ptr %v27, i64 4
  %t108 = load i8, ptr %t107, align 1
  %t109 = and i8 %t108, -7
  %t110 = and i8 2, 3
  %t111 = shl i8 %t110, 1
  %t112 = or i8 %t109, %t111
  store i8 %t112, ptr %t107, align 1
  %t113 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t113, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t114 = phi i32 [ 100000, %L16 ], [ 0, %L17 ]
  %t115 = load i32, ptr %v28, align 4
  %t116 = add nsw i32 %t115, %t114
  store i32 %t116, ptr %v28, align 4
  %t117 = load i32, ptr %v28, align 4
  ret i32 %t117
}

define linkonce_odr dso_local zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i3
  %t4 = zext i3 %t3 to i32
  %t5 = load i8, ptr %t0, align 1
  %t6 = trunc i8 %t5 to i3
  %t7 = zext i3 %t6 to i32
  %t8 = icmp eq i32 %t4, %t7
  br i1 %t8, label %L2, label %L1
L2:
  %t9 = getelementptr inbounds i8, ptr %t1, i64 4
  %t10 = getelementptr inbounds i8, ptr %t0, i64 4
  %t11 = load i8, ptr %t9, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = load i8, ptr %t10, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = icmp eq i1 %t12, %t14
  br i1 %t15, label %L3, label %L1
L3:
  %t16 = getelementptr inbounds i8, ptr %t1, i64 4
  %t17 = getelementptr inbounds i8, ptr %t0, i64 4
  %t18 = load i8, ptr %t16, align 1
  %t19 = lshr i8 %t18, 1
  %t20 = trunc i8 %t19 to i2
  %t21 = zext i2 %t20 to i8
  %t22 = load i8, ptr %t17, align 1
  %t23 = lshr i8 %t22, 1
  %t24 = trunc i8 %t23 to i2
  %t25 = zext i2 %t24 to i8
  %t26 = icmp eq i8 %t21, %t25
  br i1 %t26, label %L4, label %L1
L4:
  %t27 = getelementptr inbounds i8, ptr %t1, i64 8
  %t28 = getelementptr inbounds i8, ptr %t0, i64 8
  %t29 = load i8, ptr %t27, align 1
  %t30 = trunc i8 %t29 to i5
  %t31 = sext i5 %t30 to i32
  %t32 = load i8, ptr %t28, align 1
  %t33 = trunc i8 %t32 to i5
  %t34 = sext i5 %t33 to i32
  %t35 = icmp eq i32 %t31, %t34
  br i1 %t35, label %L5, label %L1
L5:
  %t36 = getelementptr inbounds i8, ptr %t1, i64 16
  %t37 = getelementptr inbounds i8, ptr %t0, i64 16
  %t38 = load i40, ptr %t36, align 1
  %t39 = zext i40 %t38 to i64
  %t40 = load i40, ptr %t37, align 1
  %t41 = zext i40 %t40 to i64
  %t42 = icmp eq i64 %t39, %t41
  br i1 %t42, label %L6, label %L1
L6:
  %t43 = getelementptr inbounds i8, ptr %t1, i64 24
  %t44 = getelementptr inbounds i8, ptr %t0, i64 24
  %t45 = load i32, ptr %t43, align 4
  %t46 = load i32, ptr %t44, align 4
  %t47 = icmp eq i32 %t45, %t46
  br i1 %t47, label %L7, label %L1
L7:
  ret i1 true
L1:
  ret i1 false
}

$"??8Flags@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

