target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?shared@Base@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v256 = alloca i32, align 4
  %v257 = alloca [1 x i8], align 1
  %v258 = alloca [1 x i8], align 1
  %v259 = alloca [4 x i8], align 4
  %v260 = alloca [4 x i8], align 4
  %v261 = alloca [4 x i8], align 4
  %v262 = alloca [4 x i8], align 4
  %t0 = shl i32 1, 21
  %t1 = sub nsw i32 %t0, 1
  store i32 %t1, ptr %v256, align 4
  %t2 = call i32 @"??$answers@UBase@@@@YAHXZ"()
  %t3 = load i32, ptr %v256, align 4
  %t4 = icmp ne i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L1:
  %t5 = call i32 @"??$answers@VPublic@@@@YAHXZ"()
  %t6 = load i32, ptr %v256, align 4
  %t7 = shl i32 1, 12
  %t8 = xor i32 %t7, -1
  %t9 = and i32 %t6, %t8
  %t10 = icmp ne i32 %t5, %t9
  br label %L2
L2:
  %t11 = phi i1 [ true, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t12 = call i32 @"??$answers@VPrivate@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L6, label %L5
L5:
  %t14 = call i32 @"??$answers@VProtected@@@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 0
  br label %L6
L6:
  %t16 = phi i1 [ true, %L4 ], [ %t15, %L5 ]
  br i1 %t16, label %L8, label %L7
L7:
  %t17 = call i32 @"??$answers@VFurther@@@@YAHXZ"()
  %t18 = icmp ne i32 %t17, 0
  br label %L8
L8:
  %t19 = phi i1 [ true, %L6 ], [ %t18, %L7 ]
  br i1 %t19, label %L9, label %L10
L9:
  ret i32 2
L10:
  %t20 = call i32 @"??$answers@VUsing@@@@YAHXZ"()
  %t21 = shl i32 1, 4
  %t22 = or i32 1, %t21
  %t23 = shl i32 1, 5
  %t24 = or i32 %t22, %t23
  %t25 = shl i32 1, 9
  %t26 = or i32 %t24, %t25
  %t27 = shl i32 1, 15
  %t28 = or i32 %t26, %t27
  %t29 = shl i32 1, 16
  %t30 = or i32 %t28, %t29
  %t31 = shl i32 1, 17
  %t32 = or i32 %t30, %t31
  %t33 = shl i32 1, 18
  %t34 = or i32 %t32, %t33
  %t35 = icmp ne i32 %t20, %t34
  br i1 %t35, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t36 = call i32 @"??$substituted@VPublic@@HH@@YAHH@Z"(i32 0)
  %t37 = icmp ne i32 %t36, 1
  br i1 %t37, label %L14, label %L13
L13:
  %t38 = call i32 @"??$substituted@VUsing@@HH@@YAHH@Z"(i32 0)
  %t39 = icmp ne i32 %t38, 1
  br label %L14
L14:
  %t40 = phi i1 [ true, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L16, label %L15
L15:
  %t41 = call i32 @"??$substituted@VPrivate@@@@YAHJ@Z"(i32 0)
  %t42 = icmp ne i32 %t41, 2
  br label %L16
L16:
  %t43 = phi i1 [ true, %L14 ], [ %t42, %L15 ]
  br i1 %t43, label %L18, label %L17
L17:
  %t44 = call i32 @"??$substituted@VProtected@@@@YAHJ@Z"(i32 0)
  %t45 = icmp ne i32 %t44, 2
  br label %L18
L18:
  %t46 = phi i1 [ true, %L16 ], [ %t45, %L17 ]
  br i1 %t46, label %L19, label %L20
L19:
  ret i32 4
L20:
  %t47 = call i32 @"??$reserves@U?$Held@H@@@@YAHAEAU?$Held@H@@@Z"(ptr %v257)
  %t48 = icmp ne i32 %t47, 1
  br i1 %t48, label %L22, label %L21
L21:
  %t49 = call i32 @"??$reserves@V?$OfTemplate@H@@@@YAHAEAV?$OfTemplate@H@@@Z"(ptr %v258)
  %t50 = icmp ne i32 %t49, 0
  br label %L22
L22:
  %t51 = phi i1 [ true, %L20 ], [ %t50, %L21 ]
  br i1 %t51, label %L23, label %L24
L23:
  ret i32 5
L24:
  %t52 = call i32 @"??$ask@UInside@@@Inside@@SAHAEAU0@@Z"(ptr %v259)
  %t53 = icmp ne i32 %t52, 31
  br i1 %t53, label %L26, label %L25
L25:
  %t54 = call i32 @"??$ask@VPrivate@@@Inside@@SAHAEAVPrivate@@@Z"(ptr %v260)
  %t55 = icmp ne i32 %t54, 0
  br label %L26
L26:
  %t56 = phi i1 [ true, %L24 ], [ %t55, %L25 ]
  br i1 %t56, label %L27, label %L28
L27:
  ret i32 6
L28:
  %t57 = call i32 @"??$ask@UInside@@@Within@Inside@@SAHAEAU1@@Z"(ptr %v259)
  %t58 = icmp ne i32 %t57, 3
  br i1 %t58, label %L30, label %L29
L29:
  %t59 = call i32 @"??$ask@VPrivate@@@Within@Inside@@SAHAEAVPrivate@@@Z"(ptr %v260)
  %t60 = icmp ne i32 %t59, 0
  br label %L30
L30:
  %t61 = phi i1 [ true, %L28 ], [ %t60, %L29 ]
  br i1 %t61, label %L31, label %L32
L31:
  ret i32 7
L32:
  %t62 = call i32 @"??$from_here@UInside@@@@YAHAEAUInside@@@Z"(ptr %v259)
  %t63 = icmp ne i32 %t62, 3
  br i1 %t63, label %L34, label %L33
L33:
  %t64 = call i32 @"??$from_here@VPrivate@@@@YAHAEAVPrivate@@@Z"(ptr %v260)
  %t65 = icmp ne i32 %t64, 0
  br label %L34
L34:
  %t66 = phi i1 [ true, %L32 ], [ %t65, %L33 ]
  br i1 %t66, label %L35, label %L36
L35:
  ret i32 8
L36:
  %t67 = call i32 @"??$ask@UDerives@@@Derives@@SAHAEAU0@@Z"(ptr %v261)
  %t68 = icmp ne i32 %t67, 7
  br i1 %t68, label %L38, label %L37
L37:
  %t69 = call i32 @"??$ask@VProtected@@@Derives@@SAHAEAVProtected@@@Z"(ptr %v262)
  %t70 = icmp ne i32 %t69, 7
  br label %L38
L38:
  %t71 = phi i1 [ true, %L36 ], [ %t70, %L37 ]
  br i1 %t71, label %L39, label %L40
L39:
  ret i32 9
L40:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$answers@UBase@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 true to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 true to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 true to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 true to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 true to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 true to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 true to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 true to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 true to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 true to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 true to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 true to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@UBase@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@VPublic@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 true to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 true to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 true to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 true to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 true to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 true to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 true to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 true to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 true to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 true to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 true to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@VPublic@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@VPrivate@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 false to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 false to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 false to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 false to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 false to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 false to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@VPrivate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@VProtected@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 false to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 false to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 false to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 false to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 false to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 false to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@VProtected@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@VFurther@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 false to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 false to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 false to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 false to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 false to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 false to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@VFurther@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@VUsing@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  %v204 = alloca [21 x i8], align 1
  %v205 = alloca i8, align 1
  store i32 0, ptr %v202, align 4
  store i32 1, ptr %v203, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v204, i8 0, i64 21, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v204, align 1
  %t1 = getelementptr inbounds i8, ptr %v204, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v204, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v204, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v204, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v204, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v204, i64 6
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v204, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v204, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v204, i64 9
  %t18 = zext i1 true to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v204, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v204, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v204, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  %t25 = getelementptr inbounds i8, ptr %v204, i64 13
  %t26 = zext i1 false to i8
  store i8 %t26, ptr %t25, align 1
  %t27 = getelementptr inbounds i8, ptr %v204, i64 14
  %t28 = zext i1 false to i8
  store i8 %t28, ptr %t27, align 1
  %t29 = getelementptr inbounds i8, ptr %v204, i64 15
  %t30 = zext i1 true to i8
  store i8 %t30, ptr %t29, align 1
  %t31 = getelementptr inbounds i8, ptr %v204, i64 16
  %t32 = zext i1 true to i8
  store i8 %t32, ptr %t31, align 1
  %t33 = getelementptr inbounds i8, ptr %v204, i64 17
  %t34 = zext i1 true to i8
  store i8 %t34, ptr %t33, align 1
  %t35 = getelementptr inbounds i8, ptr %v204, i64 18
  %t36 = zext i1 true to i8
  store i8 %t36, ptr %t35, align 1
  %t37 = getelementptr inbounds i8, ptr %v204, i64 19
  %t38 = zext i1 false to i8
  store i8 %t38, ptr %t37, align 1
  %t39 = getelementptr inbounds i8, ptr %v204, i64 20
  %t40 = zext i1 false to i8
  store i8 %t40, ptr %t39, align 1
  store ptr %v204, ptr %m0, align 8
  %t41 = getelementptr inbounds i8, ptr %v204, i64 21
  store ptr %t41, ptr %m1, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = load ptr, ptr %m1, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = load i8, ptr %t45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i8
  store i8 %t48, ptr %v205, align 1
  %t49 = load i8, ptr %v205, align 1
  %t50 = trunc i8 %t49 to i1
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = load i32, ptr %v203, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = or i32 %t52, %t51
  store i32 %t53, ptr %v202, align 4
  br label %L6
L6:
  %t54 = load i32, ptr %v203, align 4
  %t55 = shl i32 %t54, 1
  store i32 %t55, ptr %v203, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 1
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v202, align 4
  ret i32 %t58
}

$"??$answers@VUsing@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$substituted@VPublic@@HH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v209 = alloca i32, align 4
  store i32 %a0, ptr %v209, align 4
  ret i32 1
}

$"??$substituted@VPublic@@HH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$substituted@VUsing@@HH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v209 = alloca i32, align 4
  store i32 %a0, ptr %v209, align 4
  ret i32 1
}

$"??$substituted@VUsing@@HH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$substituted@VPrivate@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  ret i32 2
}

$"??$substituted@VPrivate@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$substituted@VProtected@@@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  ret i32 2
}

$"??$substituted@VProtected@@@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$reserves@U?$Held@H@@@@YAHAEAU?$Held@H@@@Z"(ptr %a0) comdat {
L0:
  %v217 = alloca ptr, align 8
  store ptr %a0, ptr %v217, align 8
  %t0 = load ptr, ptr %v217, align 8
  call void @"?reserve@?$Held@H@@QEAAXH@Z"(ptr %t0, i32 1)
  ret i32 1
L1:
  ret i32 0
}

$"??$reserves@U?$Held@H@@@@YAHAEAU?$Held@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$reserves@V?$OfTemplate@H@@@@YAHAEAV?$OfTemplate@H@@@Z"(ptr %a0) comdat {
L0:
  %v217 = alloca ptr, align 8
  store ptr %a0, ptr %v217, align 8
  ret i32 0
}

$"??$reserves@V?$OfTemplate@H@@@@YAHAEAV?$OfTemplate@H@@@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v240 = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v240, align 8
  store ptr %a0, ptr %v241, align 8
  %t0 = load ptr, ptr %v240, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = or i32 %t1, 16
  store i32 %t2, ptr %t0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$ask@UInside@@@Inside@@SAHAEAU0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v227 = alloca ptr, align 8
  %v240 = alloca i32, align 4
  store ptr %a0, ptr %v227, align 8
  store i32 0, ptr %v240, align 4
  %t0 = load i32, ptr %v240, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v240, align 4
  %t2 = load i32, ptr %v240, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v240, align 4
  %t4 = load i32, ptr %v240, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v240, align 4
  %t6 = load i32, ptr %v240, align 4
  %t7 = or i32 %t6, 8
  store i32 %t7, ptr %v240, align 4
  store ptr %v240, ptr %m0, align 8
  %t8 = load ptr, ptr %v227, align 8
  call void @"lambda.1"(ptr %m0, ptr %t8)
  %t9 = load i32, ptr %v240, align 4
  ret i32 %t9
}

$"??$ask@UInside@@@Inside@@SAHAEAU0@@Z" = comdat any

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v240 = alloca ptr, align 8
  %v241 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v240, align 8
  store ptr %a0, ptr %v241, align 8
  ret void
}

define linkonce_odr dso_local i32 @"??$ask@VPrivate@@@Inside@@SAHAEAVPrivate@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v227 = alloca ptr, align 8
  %v240 = alloca i32, align 4
  store ptr %a0, ptr %v227, align 8
  store i32 0, ptr %v240, align 4
  store ptr %v240, ptr %m0, align 8
  %t0 = load ptr, ptr %v227, align 8
  call void @"lambda.3"(ptr %m0, ptr %t0)
  %t1 = load i32, ptr %v240, align 4
  ret i32 %t1
}

$"??$ask@VPrivate@@@Inside@@SAHAEAVPrivate@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UInside@@@Within@Inside@@SAHAEAU1@@Z"(ptr %a0) comdat {
L0:
  %v233 = alloca ptr, align 8
  %v242 = alloca i32, align 4
  store ptr %a0, ptr %v233, align 8
  store i32 0, ptr %v242, align 4
  %t0 = load i32, ptr %v242, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v242, align 4
  %t2 = load i32, ptr %v242, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v242, align 4
  %t4 = load i32, ptr %v242, align 4
  ret i32 %t4
}

$"??$ask@UInside@@@Within@Inside@@SAHAEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@VPrivate@@@Within@Inside@@SAHAEAVPrivate@@@Z"(ptr %a0) comdat {
L0:
  %v233 = alloca ptr, align 8
  %v242 = alloca i32, align 4
  store ptr %a0, ptr %v233, align 8
  store i32 0, ptr %v242, align 4
  %t0 = load i32, ptr %v242, align 4
  ret i32 %t0
}

$"??$ask@VPrivate@@@Within@Inside@@SAHAEAVPrivate@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from_here@UInside@@@@YAHAEAUInside@@@Z"(ptr %a0) comdat {
L0:
  %v244 = alloca ptr, align 8
  %v247 = alloca i32, align 4
  store ptr %a0, ptr %v244, align 8
  store i32 0, ptr %v247, align 4
  %t0 = load i32, ptr %v247, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v247, align 4
  %t2 = load i32, ptr %v247, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v247, align 4
  %t4 = load i32, ptr %v247, align 4
  ret i32 %t4
}

$"??$from_here@UInside@@@@YAHAEAUInside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from_here@VPrivate@@@@YAHAEAVPrivate@@@Z"(ptr %a0) comdat {
L0:
  %v244 = alloca ptr, align 8
  %v247 = alloca i32, align 4
  store ptr %a0, ptr %v244, align 8
  store i32 0, ptr %v247, align 4
  %t0 = load i32, ptr %v247, align 4
  ret i32 %t0
}

$"??$from_here@VPrivate@@@@YAHAEAVPrivate@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@UDerives@@@Derives@@SAHAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v251 = alloca ptr, align 8
  %v254 = alloca i32, align 4
  store ptr %a0, ptr %v251, align 8
  store i32 0, ptr %v254, align 4
  %t0 = load i32, ptr %v254, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v254, align 4
  %t2 = load i32, ptr %v254, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v254, align 4
  %t4 = load i32, ptr %v254, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v254, align 4
  %t6 = load i32, ptr %v254, align 4
  ret i32 %t6
}

$"??$ask@UDerives@@@Derives@@SAHAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@VProtected@@@Derives@@SAHAEAVProtected@@@Z"(ptr %a0) comdat {
L0:
  %v251 = alloca ptr, align 8
  %v254 = alloca i32, align 4
  store ptr %a0, ptr %v251, align 8
  store i32 0, ptr %v254, align 4
  %t0 = load i32, ptr %v254, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v254, align 4
  %t2 = load i32, ptr %v254, align 4
  %t3 = or i32 %t2, 2
  store i32 %t3, ptr %v254, align 4
  %t4 = load i32, ptr %v254, align 4
  %t5 = or i32 %t4, 4
  store i32 %t5, ptr %v254, align 4
  %t6 = load i32, ptr %v254, align 4
  ret i32 %t6
}

$"??$ask@VProtected@@@Derives@@SAHAEAVProtected@@@Z" = comdat any

define linkonce_odr dso_local void @"?reserve@?$Held@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  ret void
}

$"?reserve@?$Held@H@@QEAAXH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

