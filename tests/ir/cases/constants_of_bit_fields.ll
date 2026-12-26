target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?first@@3UBits@@B" = internal constant [40 x i8] c"\05\00\00\00\00\00\00\00\A9\01\00\00\00\00\00\00\0C\00\00\00\07\00\00\00\09\00\00\00\00\00\00\00\06\00\00\00\00\00\00\00", align 8

@"?value0@@3HB" = dso_local constant i32 12085, align 4

@"?value1@@3HB" = dso_local constant i32 9300, align 4

@"?value2@@3HB" = dso_local constant i32 57, align 4

@"?value3@@3HB" = dso_local constant i32 12, align 4

@"?value4@@3HB" = dso_local constant i32 56701, align 4

@"?value5@@3HB" = dso_local constant i32 573, align 4

@"?value6@@3HB" = dso_local constant i32 207, align 4

@"?value7@@3HB" = dso_local constant i32 38, align 4

@"?value8@@3HB" = dso_local constant i32 1, align 4

@"?value9@@3HB" = dso_local constant i32 435, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  store i32 0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load i32, ptr @"?value0@@3HB", align 4
  %t3 = icmp ne i32 %t2, 12085
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v72, align 4
  %t6 = load i32, ptr %v72, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = call i32 @"?reads@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 12085
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v72, align 4
  %t12 = load i32, ptr %v72, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = load i32, ptr @"?value1@@3HB", align 4
  %t15 = icmp ne i32 %t14, 9300
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v72, align 4
  %t18 = load i32, ptr %v72, align 4
  %t19 = mul nsw i32 %t18, 2
  %t20 = call i32 @"?reads_others@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 9300
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  store i32 %t23, ptr %v72, align 4
  %t24 = load i32, ptr %v72, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = load i32, ptr @"?value2@@3HB", align 4
  %t27 = icmp ne i32 %t26, 57
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t25, %t28
  store i32 %t29, ptr %v72, align 4
  %t30 = load i32, ptr %v72, align 4
  %t31 = mul nsw i32 %t30, 2
  %t32 = call i32 @"?as_int@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 57
  %t34 = zext i1 %t33 to i32
  %t35 = add nsw i32 %t31, %t34
  store i32 %t35, ptr %v72, align 4
  %t36 = load i32, ptr %v72, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = load i32, ptr @"?value3@@3HB", align 4
  %t39 = icmp ne i32 %t38, 12
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t37, %t40
  store i32 %t41, ptr %v72, align 4
  %t42 = load i32, ptr %v72, align 4
  %t43 = mul nsw i32 %t42, 2
  %t44 = call i32 @"?steps@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 12
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t43, %t46
  store i32 %t47, ptr %v72, align 4
  %t48 = load i32, ptr %v72, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = load i32, ptr @"?value4@@3HB", align 4
  %t51 = icmp ne i32 %t50, 56701
  %t52 = zext i1 %t51 to i32
  %t53 = add nsw i32 %t49, %t52
  store i32 %t53, ptr %v72, align 4
  %t54 = load i32, ptr %v72, align 4
  %t55 = mul nsw i32 %t54, 2
  %t56 = call i32 @"?steps_past@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 56701
  %t58 = zext i1 %t57 to i32
  %t59 = add nsw i32 %t55, %t58
  store i32 %t59, ptr %v72, align 4
  %t60 = load i32, ptr %v72, align 4
  %t61 = mul nsw i32 %t60, 2
  %t62 = load i32, ptr @"?value5@@3HB", align 4
  %t63 = icmp ne i32 %t62, 573
  %t64 = zext i1 %t63 to i32
  %t65 = add nsw i32 %t61, %t64
  store i32 %t65, ptr %v72, align 4
  %t66 = load i32, ptr %v72, align 4
  %t67 = mul nsw i32 %t66, 2
  %t68 = call i32 @"?compound@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 573
  %t70 = zext i1 %t69 to i32
  %t71 = add nsw i32 %t67, %t70
  store i32 %t71, ptr %v72, align 4
  %t72 = load i32, ptr %v72, align 4
  %t73 = mul nsw i32 %t72, 2
  %t74 = load i32, ptr @"?value6@@3HB", align 4
  %t75 = icmp ne i32 %t74, 207
  %t76 = zext i1 %t75 to i32
  %t77 = add nsw i32 %t73, %t76
  store i32 %t77, ptr %v72, align 4
  %t78 = load i32, ptr %v72, align 4
  %t79 = mul nsw i32 %t78, 2
  %t80 = call i32 @"?then_divided@@YAHXZ"()
  %t81 = icmp ne i32 %t80, 207
  %t82 = zext i1 %t81 to i32
  %t83 = add nsw i32 %t79, %t82
  store i32 %t83, ptr %v72, align 4
  %t84 = load i32, ptr %v72, align 4
  %t85 = mul nsw i32 %t84, 2
  %t86 = load i32, ptr @"?value7@@3HB", align 4
  %t87 = icmp ne i32 %t86, 38
  %t88 = zext i1 %t87 to i32
  %t89 = add nsw i32 %t85, %t88
  store i32 %t89, ptr %v72, align 4
  %t90 = load i32, ptr %v72, align 4
  %t91 = mul nsw i32 %t90, 2
  %t92 = call i32 @"?value_of_assignment@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 38
  %t94 = zext i1 %t93 to i32
  %t95 = add nsw i32 %t91, %t94
  store i32 %t95, ptr %v72, align 4
  %t96 = load i32, ptr %v72, align 4
  %t97 = mul nsw i32 %t96, 2
  %t98 = load i32, ptr @"?value8@@3HB", align 4
  %t99 = icmp ne i32 %t98, 1
  %t100 = zext i1 %t99 to i32
  %t101 = add nsw i32 %t97, %t100
  store i32 %t101, ptr %v72, align 4
  %t102 = load i32, ptr %v72, align 4
  %t103 = mul nsw i32 %t102, 2
  %t104 = call zeroext i1 @"?the_same@@YA_NXZ"()
  %t105 = zext i1 %t104 to i32
  %t106 = icmp ne i32 %t105, 1
  %t107 = zext i1 %t106 to i32
  %t108 = add nsw i32 %t103, %t107
  store i32 %t108, ptr %v72, align 4
  %t109 = load i32, ptr %v72, align 4
  %t110 = mul nsw i32 %t109, 2
  %t111 = load i32, ptr @"?value9@@3HB", align 4
  %t112 = icmp ne i32 %t111, 435
  %t113 = zext i1 %t112 to i32
  %t114 = add nsw i32 %t110, %t113
  store i32 %t114, ptr %v72, align 4
  %t115 = load i32, ptr %v72, align 4
  %t116 = mul nsw i32 %t115, 2
  %t117 = call i32 @"?of_a_base@@YAHXZ"()
  %t118 = icmp ne i32 %t117, 435
  %t119 = zext i1 %t118 to i32
  %t120 = add nsw i32 %t116, %t119
  store i32 %t120, ptr %v72, align 4
  %t121 = load i32, ptr %v72, align 4
  ret i32 %t121
}

define linkonce_odr dso_local i32 @"?reads@@YAHXZ"() comdat {
L0:
  %v39 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v39, i64 16
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i4
  %t3 = zext i4 %t2 to i32
  %t4 = mul nsw i32 %t3, 1000
  %t5 = getelementptr inbounds i8, ptr %v39, i64 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i5
  %t8 = zext i5 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = getelementptr inbounds i8, ptr %v39, i64 8
  %t12 = load i16, ptr %t11, align 1
  %t13 = lshr i16 %t12, 5
  %t14 = trunc i16 %t13 to i4
  %t15 = sext i4 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr %v39, i64 32
  %t18 = load i8, ptr %t17, align 1
  %t19 = trunc i8 %t18 to i3
  %t20 = sext i3 %t19 to i32
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

$"?reads@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?reads_others@@YAHXZ"() comdat {
L0:
  %v41 = alloca [4 x i8], align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v41, i8 0, i64 4, i1 false)
  %t0 = trunc i32 9 to i8
  %t1 = load i8, ptr %v41, align 1
  %t2 = and i8 %t1, -16
  %t3 = and i8 %t0, 15
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v41, align 1
  %t6 = getelementptr inbounds i8, ptr %v41, i64 2
  %t7 = trunc i32 300 to i16
  %t8 = load i16, ptr %t6, align 1
  %t9 = and i16 %t8, -512
  %t10 = and i16 %t7, 511
  %t11 = shl i16 %t10, 0
  %t12 = or i16 %t9, %t11
  store i16 %t12, ptr %t6, align 1
  %t13 = load i8, ptr %v41, align 1
  %t14 = trunc i8 %t13 to i4
  %t15 = zext i4 %t14 to i8
  %t16 = zext i8 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = getelementptr inbounds i8, ptr %v41, i64 2
  %t19 = load i16, ptr %t18, align 1
  %t20 = trunc i16 %t19 to i9
  %t21 = zext i9 %t20 to i32
  %t22 = add nsw i32 %t17, %t21
  ret i32 %t22
}

$"?reads_others@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?as_int@@YAHXZ"() comdat {
L0:
  %v43 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = load i8, ptr %v43, align 1
  %t1 = trunc i8 %t0 to i3
  %t2 = zext i3 %t1 to i32
  %t3 = sub nsw i32 %t2, 6
  %t4 = icmp slt i32 %t3, 0
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 32
  %t7 = getelementptr inbounds i8, ptr %v43, i64 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = trunc i8 %t8 to i5
  %t10 = zext i5 %t9 to i32
  %t11 = sub nsw i32 %t10, 10
  %t12 = icmp slt i32 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 16
  %t15 = add nsw i32 %t6, %t14
  %t16 = getelementptr inbounds i8, ptr %v43, i64 16
  %t17 = load i8, ptr %t16, align 1
  %t18 = trunc i8 %t17 to i4
  %t19 = zext i4 %t18 to i32
  %t20 = sub nsw i32 %t19, 13
  %t21 = icmp slt i32 %t20, 0
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 8
  %t24 = add nsw i32 %t15, %t23
  %t25 = getelementptr inbounds i8, ptr %v43, i64 20
  %t26 = load i32, ptr %t25, align 1
  %t27 = sub i32 %t26, 10
  %t28 = icmp ult i32 %t27, 0
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 4
  %t31 = add nsw i32 %t24, %t30
  %t32 = getelementptr inbounds i8, ptr %v43, i64 24
  %t33 = load i40, ptr %t32, align 1
  %t34 = zext i40 %t33 to i64
  %t35 = sext i32 10 to i64
  %t36 = sub i64 %t34, %t35
  %t37 = sext i32 0 to i64
  %t38 = icmp ult i64 %t36, %t37
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 %t39, 2
  %t41 = add nsw i32 %t31, %t40
  %t42 = load i8, ptr %v43, align 1
  %t43 = trunc i8 %t42 to i3
  %t44 = zext i3 %t43 to i32
  %t45 = xor i32 %t44, -1
  %t46 = icmp slt i32 %t45, 0
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t41, %t47
  ret i32 %t48
}

$"?as_int@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?steps@@YAHXZ"() comdat {
L0:
  %v45 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v45, i64 16
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i4
  %t3 = zext i4 %t2 to i32
  %t4 = add nsw i32 %t3, 1
  %t5 = trunc i32 %t4 to i8
  %t6 = load i8, ptr %t0, align 1
  %t7 = and i8 %t6, -16
  %t8 = and i8 %t5, 15
  %t9 = shl i8 %t8, 0
  %t10 = or i8 %t7, %t9
  store i8 %t10, ptr %t0, align 1
  %t11 = getelementptr inbounds i8, ptr %v45, i64 16
  %t12 = load i8, ptr %t11, align 1
  %t13 = trunc i8 %t12 to i4
  %t14 = zext i4 %t13 to i32
  %t15 = add nsw i32 %t14, 1
  %t16 = trunc i32 %t15 to i8
  %t17 = load i8, ptr %t11, align 1
  %t18 = and i8 %t17, -16
  %t19 = and i8 %t16, 15
  %t20 = shl i8 %t19, 0
  %t21 = or i8 %t18, %t20
  store i8 %t21, ptr %t11, align 1
  %t22 = getelementptr inbounds i8, ptr %v45, i64 16
  %t23 = load i8, ptr %t22, align 1
  %t24 = trunc i8 %t23 to i4
  %t25 = zext i4 %t24 to i32
  %t26 = add nsw i32 %t25, 1
  %t27 = trunc i32 %t26 to i8
  %t28 = load i8, ptr %t22, align 1
  %t29 = and i8 %t28, -16
  %t30 = and i8 %t27, 15
  %t31 = shl i8 %t30, 0
  %t32 = or i8 %t29, %t31
  store i8 %t32, ptr %t22, align 1
  %t33 = getelementptr inbounds i8, ptr %v45, i64 16
  %t34 = load i8, ptr %t33, align 1
  %t35 = trunc i8 %t34 to i4
  %t36 = zext i4 %t35 to i32
  %t37 = add nsw i32 %t36, 1
  %t38 = trunc i32 %t37 to i8
  %t39 = load i8, ptr %t33, align 1
  %t40 = and i8 %t39, -16
  %t41 = and i8 %t38, 15
  %t42 = shl i8 %t41, 0
  %t43 = or i8 %t40, %t42
  store i8 %t43, ptr %t33, align 1
  %t44 = getelementptr inbounds i8, ptr %v45, i64 16
  %t45 = load i8, ptr %t44, align 1
  %t46 = trunc i8 %t45 to i4
  %t47 = zext i4 %t46 to i32
  %t48 = mul nsw i32 %t47, 10
  %t49 = load i8, ptr %v45, align 1
  %t50 = trunc i8 %t49 to i3
  %t51 = zext i3 %t50 to i32
  %t52 = add nsw i32 %t51, 1
  %t53 = trunc i32 %t52 to i8
  %t54 = load i8, ptr %v45, align 1
  %t55 = and i8 %t54, -8
  %t56 = and i8 %t53, 7
  %t57 = shl i8 %t56, 0
  %t58 = or i8 %t55, %t57
  store i8 %t58, ptr %v45, align 1
  %t59 = add i32 %t48, %t51
  %t60 = load i8, ptr %v45, align 1
  %t61 = trunc i8 %t60 to i3
  %t62 = zext i3 %t61 to i32
  %t63 = add nsw i32 %t62, 1
  %t64 = trunc i32 %t63 to i8
  %t65 = load i8, ptr %v45, align 1
  %t66 = and i8 %t65, -8
  %t67 = and i8 %t64, 7
  %t68 = shl i8 %t67, 0
  %t69 = or i8 %t66, %t68
  store i8 %t69, ptr %v45, align 1
  %t70 = load i8, ptr %v45, align 1
  %t71 = trunc i8 %t70 to i3
  %t72 = zext i3 %t71 to i32
  %t73 = add i32 %t59, %t72
  ret i32 %t73
}

$"?steps@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?steps_past@@YAHXZ"() comdat {
L0:
  %v47 = alloca [40 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  store i32 0, ptr %v48, align 4
  store i32 0, ptr %v49, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v49, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v48, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i8, ptr %v47, align 1
  %t5 = trunc i8 %t4 to i3
  %t6 = zext i3 %t5 to i32
  %t7 = add nsw i32 %t6, 1
  %t8 = trunc i32 %t7 to i8
  %t9 = load i8, ptr %v47, align 1
  %t10 = and i8 %t9, -8
  %t11 = and i8 %t8, 7
  %t12 = shl i8 %t11, 0
  %t13 = or i8 %t10, %t12
  store i8 %t13, ptr %v47, align 1
  %t14 = add i32 %t3, %t6
  store i32 %t14, ptr %v48, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v49, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v49, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v48, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load i8, ptr %v47, align 1
  %t20 = trunc i8 %t19 to i3
  %t21 = zext i3 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  ret i32 %t22
}

$"?steps_past@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?compound@@YAHXZ"() comdat {
L0:
  %v51 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v51, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v51, i64 16
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i4
  %t3 = zext i4 %t2 to i32
  %t4 = add nsw i32 %t3, 9
  %t5 = trunc i32 %t4 to i8
  %t6 = load i8, ptr %t0, align 1
  %t7 = and i8 %t6, -16
  %t8 = and i8 %t5, 15
  %t9 = shl i8 %t8, 0
  %t10 = or i8 %t7, %t9
  store i8 %t10, ptr %t0, align 1
  %t11 = load i8, ptr %v51, align 1
  %t12 = trunc i8 %t11 to i3
  %t13 = zext i3 %t12 to i32
  %t14 = sub nsw i32 %t13, 6
  %t15 = trunc i32 %t14 to i8
  %t16 = load i8, ptr %v51, align 1
  %t17 = and i8 %t16, -8
  %t18 = and i8 %t15, 7
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %v51, align 1
  %t21 = getelementptr inbounds i8, ptr %v51, i64 32
  %t22 = load i8, ptr %t21, align 1
  %t23 = trunc i8 %t22 to i3
  %t24 = sext i3 %t23 to i32
  %t25 = add nsw i32 %t24, 5
  %t26 = trunc i32 %t25 to i8
  %t27 = load i8, ptr %t21, align 1
  %t28 = and i8 %t27, -8
  %t29 = and i8 %t26, 7
  %t30 = shl i8 %t29, 0
  %t31 = or i8 %t28, %t30
  store i8 %t31, ptr %t21, align 1
  %t32 = getelementptr inbounds i8, ptr %v51, i64 16
  %t33 = load i8, ptr %t32, align 1
  %t34 = trunc i8 %t33 to i4
  %t35 = zext i4 %t34 to i32
  %t36 = mul nsw i32 %t35, 100
  %t37 = load i8, ptr %v51, align 1
  %t38 = trunc i8 %t37 to i3
  %t39 = zext i3 %t38 to i32
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t36, %t40
  %t42 = getelementptr inbounds i8, ptr %v51, i64 32
  %t43 = load i8, ptr %t42, align 1
  %t44 = trunc i8 %t43 to i3
  %t45 = sext i3 %t44 to i32
  %t46 = add nsw i32 %t41, %t45
  ret i32 %t46
}

$"?compound@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?then_divided@@YAHXZ"() comdat {
L0:
  %v53 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = load i8, ptr %v53, align 1
  %t1 = trunc i8 %t0 to i3
  %t2 = zext i3 %t1 to i32
  %t3 = add nsw i32 %t2, 7
  %t4 = trunc i32 %t3 to i8
  %t5 = load i8, ptr %v53, align 1
  %t6 = and i8 %t5, -8
  %t7 = and i8 %t4, 7
  %t8 = shl i8 %t7, 0
  %t9 = or i8 %t6, %t8
  store i8 %t9, ptr %v53, align 1
  %t10 = load i8, ptr %v53, align 1
  %t11 = trunc i8 %t10 to i3
  %t12 = zext i3 %t11 to i32
  %t13 = sdiv i32 %t12, 2
  %t14 = trunc i32 %t13 to i8
  %t15 = load i8, ptr %v53, align 1
  %t16 = and i8 %t15, -8
  %t17 = and i8 %t14, 7
  %t18 = shl i8 %t17, 0
  %t19 = or i8 %t16, %t18
  store i8 %t19, ptr %v53, align 1
  %t20 = getelementptr inbounds i8, ptr %v53, i64 16
  %t21 = load i8, ptr %t20, align 1
  %t22 = trunc i8 %t21 to i4
  %t23 = zext i4 %t22 to i32
  %t24 = mul nsw i32 %t23, 3
  %t25 = trunc i32 %t24 to i8
  %t26 = load i8, ptr %t20, align 1
  %t27 = and i8 %t26, -16
  %t28 = and i8 %t25, 15
  %t29 = shl i8 %t28, 0
  %t30 = or i8 %t27, %t29
  store i8 %t30, ptr %t20, align 1
  %t31 = getelementptr inbounds i8, ptr %v53, i64 16
  %t32 = load i8, ptr %t31, align 1
  %t33 = trunc i8 %t32 to i4
  %t34 = zext i4 %t33 to i32
  %t35 = sdiv i32 %t34, 3
  %t36 = trunc i32 %t35 to i8
  %t37 = load i8, ptr %t31, align 1
  %t38 = and i8 %t37, -16
  %t39 = and i8 %t36, 15
  %t40 = shl i8 %t39, 0
  %t41 = or i8 %t38, %t40
  store i8 %t41, ptr %t31, align 1
  %t42 = getelementptr inbounds i8, ptr %v53, i64 8
  %t43 = sext i32 9 to i64
  %t44 = trunc i64 %t43 to i16
  %t45 = load i16, ptr %t42, align 1
  %t46 = and i16 %t45, -481
  %t47 = and i16 %t44, 15
  %t48 = shl i16 %t47, 5
  %t49 = or i16 %t46, %t48
  store i16 %t49, ptr %t42, align 1
  %t50 = getelementptr inbounds i8, ptr %v53, i64 8
  %t51 = load i16, ptr %t50, align 1
  %t52 = lshr i16 %t51, 5
  %t53 = trunc i16 %t52 to i4
  %t54 = sext i4 %t53 to i32
  %t55 = sdiv i32 %t54, 2
  %t56 = sext i32 %t55 to i64
  %t57 = trunc i64 %t56 to i16
  %t58 = load i16, ptr %t50, align 1
  %t59 = and i16 %t58, -481
  %t60 = and i16 %t57, 15
  %t61 = shl i16 %t60, 5
  %t62 = or i16 %t59, %t61
  store i16 %t62, ptr %t50, align 1
  %t63 = load i8, ptr %v53, align 1
  %t64 = trunc i8 %t63 to i3
  %t65 = zext i3 %t64 to i32
  %t66 = mul nsw i32 %t65, 100
  %t67 = getelementptr inbounds i8, ptr %v53, i64 16
  %t68 = load i8, ptr %t67, align 1
  %t69 = trunc i8 %t68 to i4
  %t70 = zext i4 %t69 to i32
  %t71 = mul nsw i32 %t70, 10
  %t72 = add nsw i32 %t66, %t71
  %t73 = getelementptr inbounds i8, ptr %v53, i64 8
  %t74 = load i16, ptr %t73, align 1
  %t75 = lshr i16 %t74, 5
  %t76 = trunc i16 %t75 to i4
  %t77 = sext i4 %t76 to i32
  %t78 = add nsw i32 %t72, %t77
  ret i32 %t78
}

$"?then_divided@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?value_of_assignment@@YAHXZ"() comdat {
L0:
  %v55 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v55, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v55, i64 16
  %t1 = trunc i32 20 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -16
  %t4 = and i8 %t1, 15
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  %t7 = load i8, ptr %t0, align 1
  %t8 = trunc i8 %t7 to i4
  %t9 = zext i4 %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v55, i64 32
  %t12 = trunc i32 6 to i8
  %t13 = load i8, ptr %t11, align 1
  %t14 = and i8 %t13, -8
  %t15 = and i8 %t12, 7
  %t16 = shl i8 %t15, 0
  %t17 = or i8 %t14, %t16
  store i8 %t17, ptr %t11, align 1
  %t18 = load i8, ptr %t11, align 1
  %t19 = trunc i8 %t18 to i3
  %t20 = sext i3 %t19 to i32
  %t21 = add nsw i32 %t10, %t20
  ret i32 %t21
}

$"?value_of_assignment@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?the_same@@YA_NXZ"() comdat {
L0:
  %v57 = alloca [40 x i8], align 8
  %v58 = alloca [40 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 @"?first@@3UBits@@B", i64 40, i1 false)
  %t0 = trunc i32 13 to i8
  %t1 = load i8, ptr %v57, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v57, align 1
  %t6 = call zeroext i1 @"??8Bits@@QEBA_NAEBU0@@Z"(ptr %v57, ptr %v58)
  ret i1 %t6
}

$"?the_same@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?of_a_base@@YAHXZ"() comdat {
L0:
  %v60 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %v60, i32 4)
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = getelementptr inbounds i8, ptr %v60, i64 4
  %t4 = load i16, ptr %t3, align 2
  %t5 = sext i16 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = getelementptr inbounds i8, ptr %v60, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?of_a_base@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Bits@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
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
  %t9 = getelementptr inbounds i8, ptr %t1, i64 8
  %t10 = getelementptr inbounds i8, ptr %t0, i64 8
  %t11 = load i8, ptr %t9, align 1
  %t12 = trunc i8 %t11 to i5
  %t13 = zext i5 %t12 to i32
  %t14 = load i8, ptr %t10, align 1
  %t15 = trunc i8 %t14 to i5
  %t16 = zext i5 %t15 to i32
  %t17 = icmp eq i32 %t13, %t16
  br i1 %t17, label %L3, label %L1
L3:
  %t18 = getelementptr inbounds i8, ptr %t1, i64 8
  %t19 = getelementptr inbounds i8, ptr %t0, i64 8
  %t20 = load i16, ptr %t18, align 1
  %t21 = lshr i16 %t20, 5
  %t22 = trunc i16 %t21 to i4
  %t23 = sext i4 %t22 to i32
  %t24 = load i16, ptr %t19, align 1
  %t25 = lshr i16 %t24, 5
  %t26 = trunc i16 %t25 to i4
  %t27 = sext i4 %t26 to i32
  %t28 = icmp eq i32 %t23, %t27
  br i1 %t28, label %L4, label %L1
L4:
  %t29 = getelementptr inbounds i8, ptr %t1, i64 16
  %t30 = getelementptr inbounds i8, ptr %t0, i64 16
  %t31 = load i8, ptr %t29, align 1
  %t32 = trunc i8 %t31 to i4
  %t33 = zext i4 %t32 to i32
  %t34 = load i8, ptr %t30, align 1
  %t35 = trunc i8 %t34 to i4
  %t36 = zext i4 %t35 to i32
  %t37 = icmp eq i32 %t33, %t36
  br i1 %t37, label %L5, label %L1
L5:
  %t38 = getelementptr inbounds i8, ptr %t1, i64 20
  %t39 = getelementptr inbounds i8, ptr %t0, i64 20
  %t40 = load i32, ptr %t38, align 1
  %t41 = load i32, ptr %t39, align 1
  %t42 = icmp eq i32 %t40, %t41
  br i1 %t42, label %L6, label %L1
L6:
  %t43 = getelementptr inbounds i8, ptr %t1, i64 24
  %t44 = getelementptr inbounds i8, ptr %t0, i64 24
  %t45 = load i40, ptr %t43, align 1
  %t46 = zext i40 %t45 to i64
  %t47 = load i40, ptr %t44, align 1
  %t48 = zext i40 %t47 to i64
  %t49 = icmp eq i64 %t46, %t48
  br i1 %t49, label %L7, label %L1
L7:
  %t50 = getelementptr inbounds i8, ptr %t1, i64 32
  %t51 = getelementptr inbounds i8, ptr %t0, i64 32
  %t52 = load i8, ptr %t50, align 1
  %t53 = trunc i8 %t52 to i3
  %t54 = sext i3 %t53 to i32
  %t55 = load i8, ptr %t51, align 1
  %t56 = trunc i8 %t55 to i3
  %t57 = sext i3 %t56 to i32
  %t58 = icmp eq i32 %t54, %t57
  br i1 %t58, label %L8, label %L1
L8:
  ret i1 true
L1:
  ret i1 false
}

$"??8Bits@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v35, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = trunc i32 3 to i16
  store i16 %t3, ptr %t2, align 2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %v35, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Derived@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

