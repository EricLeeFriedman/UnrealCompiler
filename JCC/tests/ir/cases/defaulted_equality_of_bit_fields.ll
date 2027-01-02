target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [32 x i8], align 8
  %v27 = alloca [32 x i8], align 8
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 32, i1 false)
  %t0 = load i32, ptr %v26, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 5, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v26, align 1
  %t5 = getelementptr inbounds i8, ptr %v26, i64 4
  %t6 = zext i1 true to i8
  %t7 = load i8, ptr %t5, align 1
  %t8 = and i8 %t7, -2
  %t9 = and i8 %t6, 1
  %t10 = shl i8 %t9, 0
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %t5, align 1
  %t12 = getelementptr inbounds i8, ptr %v26, i64 4
  %t13 = load i8, ptr %t12, align 1
  %t14 = and i8 %t13, -7
  %t15 = and i8 2, 3
  %t16 = shl i8 %t15, 1
  %t17 = or i8 %t14, %t16
  store i8 %t17, ptr %t12, align 1
  %t18 = getelementptr inbounds i8, ptr %v26, i64 8
  %t19 = sub nsw i32 0, 3
  %t20 = load i32, ptr %t18, align 1
  %t21 = and i32 %t20, -32
  %t22 = and i32 %t19, 31
  %t23 = shl i32 %t22, 0
  %t24 = or i32 %t21, %t23
  store i32 %t24, ptr %t18, align 1
  %t25 = getelementptr inbounds i8, ptr %v26, i64 16
  %t26 = sext i32 35 to i64
  %t27 = shl i64 1, %t26
  %t28 = load i64, ptr %t25, align 1
  %t29 = and i64 %t28, -1099511627776
  %t30 = and i64 %t27, 1099511627775
  %t31 = shl i64 %t30, 0
  %t32 = or i64 %t29, %t31
  store i64 %t32, ptr %t25, align 1
  %t33 = getelementptr inbounds i8, ptr %v26, i64 24
  store i32 9, ptr %t33, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %v26, i64 32, i1 false)
  %t34 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t34, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t35 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t35, ptr %v28, align 4
  %t36 = getelementptr inbounds i8, ptr %v27, i64 8
  %t37 = load i32, ptr %t36, align 1
  %t38 = and i32 %t37, -32
  %t39 = and i32 3, 31
  %t40 = shl i32 %t39, 0
  %t41 = or i32 %t38, %t40
  store i32 %t41, ptr %t36, align 1
  %t42 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t42, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t43 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t44 = load i32, ptr %v28, align 4
  %t45 = add nsw i32 %t44, %t43
  store i32 %t45, ptr %v28, align 4
  %t46 = sub nsw i32 0, 3
  %t47 = getelementptr inbounds i8, ptr %v27, i64 8
  %t48 = load i32, ptr %t47, align 1
  %t49 = and i32 %t48, -32
  %t50 = and i32 %t46, 31
  %t51 = shl i32 %t50, 0
  %t52 = or i32 %t49, %t51
  store i32 %t52, ptr %t47, align 1
  %t53 = getelementptr inbounds i8, ptr %v27, i64 16
  %t54 = sext i32 1 to i64
  %t55 = load i64, ptr %t53, align 1
  %t56 = and i64 %t55, -1099511627776
  %t57 = and i64 %t54, 1099511627775
  %t58 = shl i64 %t57, 0
  %t59 = or i64 %t56, %t58
  store i64 %t59, ptr %t53, align 1
  %t60 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t60, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t61 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t62 = load i32, ptr %v28, align 4
  %t63 = add nsw i32 %t62, %t61
  store i32 %t63, ptr %v28, align 4
  %t64 = sext i32 35 to i64
  %t65 = shl i64 1, %t64
  %t66 = getelementptr inbounds i8, ptr %v27, i64 16
  %t67 = load i64, ptr %t66, align 1
  %t68 = and i64 %t67, -1099511627776
  %t69 = and i64 %t65, 1099511627775
  %t70 = shl i64 %t69, 0
  %t71 = or i64 %t68, %t70
  store i64 %t71, ptr %t66, align 1
  %t72 = getelementptr inbounds i8, ptr %v27, i64 4
  %t73 = zext i1 false to i8
  %t74 = load i8, ptr %t72, align 1
  %t75 = and i8 %t74, -2
  %t76 = and i8 %t73, 1
  %t77 = shl i8 %t76, 0
  %t78 = or i8 %t75, %t77
  store i8 %t78, ptr %t72, align 1
  %t79 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t79, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t80 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t81 = load i32, ptr %v28, align 4
  %t82 = add nsw i32 %t81, %t80
  store i32 %t82, ptr %v28, align 4
  %t83 = getelementptr inbounds i8, ptr %v27, i64 4
  %t84 = zext i1 true to i8
  %t85 = load i8, ptr %t83, align 1
  %t86 = and i8 %t85, -2
  %t87 = and i8 %t84, 1
  %t88 = shl i8 %t87, 0
  %t89 = or i8 %t86, %t88
  store i8 %t89, ptr %t83, align 1
  %t90 = getelementptr inbounds i8, ptr %v27, i64 4
  %t91 = load i8, ptr %t90, align 1
  %t92 = and i8 %t91, -7
  %t93 = and i8 1, 3
  %t94 = shl i8 %t93, 1
  %t95 = or i8 %t92, %t94
  store i8 %t95, ptr %t90, align 1
  %t96 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t96, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t97 = phi i32 [ 10000, %L13 ], [ 0, %L14 ]
  %t98 = load i32, ptr %v28, align 4
  %t99 = add nsw i32 %t98, %t97
  store i32 %t99, ptr %v28, align 4
  %t100 = getelementptr inbounds i8, ptr %v27, i64 4
  %t101 = load i8, ptr %t100, align 1
  %t102 = and i8 %t101, -7
  %t103 = and i8 2, 3
  %t104 = shl i8 %t103, 1
  %t105 = or i8 %t102, %t104
  store i8 %t105, ptr %t100, align 1
  %t106 = call zeroext i1 @"??8Flags@@QEBA_NAEBU0@@Z"(ptr %v26, ptr %v27)
  br i1 %t106, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t107 = phi i32 [ 100000, %L16 ], [ 0, %L17 ]
  %t108 = load i32, ptr %v28, align 4
  %t109 = add nsw i32 %t108, %t107
  store i32 %t109, ptr %v28, align 4
  %t110 = load i32, ptr %v28, align 4
  ret i32 %t110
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

