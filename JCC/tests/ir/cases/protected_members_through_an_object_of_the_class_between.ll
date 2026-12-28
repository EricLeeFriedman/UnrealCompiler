target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v121 = alloca [8 x i8], align 4
  %v122 = alloca [4 x i8], align 4
  %v123 = alloca [8 x i8], align 4
  %v124 = alloca [8 x i8], align 4
  %v125 = alloca [17 x i32], align 4
  %v126 = alloca [17 x i32], align 4
  %v127 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v125, i8 0, i64 68, i1 false)
  %t0 = call i32 @"??$member@UBetween@@@Derived@@QEAAIAEAUBetween@@@Z"(ptr %v123, ptr %v121)
  store i32 %t0, ptr %v125, align 4
  %t1 = getelementptr inbounds i8, ptr %v125, i64 4
  %t2 = call i32 @"??$member@UBeside@@@Derived@@QEAAIAEAUBeside@@@Z"(ptr %v123, ptr %v122)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v125, i64 8
  %t4 = call i32 @"??$member@UDerived@@@Derived@@QEAAIAEAU0@@Z"(ptr %v123, ptr %v123)
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v125, i64 12
  %t6 = call i32 @"??$member@UFurther@@@Derived@@QEAAIAEAUFurther@@@Z"(ptr %v123, ptr %v124)
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v125, i64 16
  %t8 = call i32 @"??$of_class@UBetween@@@Derived@@SAIAEAUBetween@@@Z"(ptr %v121)
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v125, i64 20
  %t10 = call i32 @"??$of_class@UBeside@@@Derived@@SAIAEAUBeside@@@Z"(ptr %v122)
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v125, i64 24
  %t12 = call i32 @"??$of_class@UDerived@@@Derived@@SAIAEAU0@@Z"(ptr %v123)
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v125, i64 28
  %t14 = call i32 @"??$member@UBetween@@@Inside@Derived@@QEAAIAEAUBetween@@@Z"(ptr %m0, ptr %v121)
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v125, i64 32
  %t16 = call i32 @"??$member@UDerived@@@Inside@Derived@@QEAAIAEAU1@@Z"(ptr %m1, ptr %v123)
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v125, i64 36
  %t18 = call i32 @"??$member@UBetween@@@Friend@@QEAAIAEAUBetween@@@Z"(ptr %m2, ptr %v121)
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v125, i64 40
  %t20 = call i32 @"??$member@UDerived@@@Friend@@QEAAIAEAUDerived@@@Z"(ptr %m3, ptr %v123)
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v125, i64 44
  %t22 = call i32 @"??$member@UFurther@@@Friend@@QEAAIAEAUFurther@@@Z"(ptr %m4, ptr %v124)
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v125, i64 48
  %t24 = call i32 @"??$friendly@UBetween@@@@YAIAEAUBetween@@@Z"(ptr %v121)
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v125, i64 52
  %t26 = call i32 @"??$friendly@UDerived@@@@YAIAEAUDerived@@@Z"(ptr %v123)
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v125, i64 56
  %t28 = call i32 @"??$member@UBetween@@@Further@@QEAAIAEAUBetween@@@Z"(ptr %v124, ptr %v121)
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v125, i64 60
  %t30 = call i32 @"??$member@UDerived@@@Further@@QEAAIAEAUDerived@@@Z"(ptr %v124, ptr %v123)
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v125, i64 64
  %t32 = call i32 @"??$member@UFurther@@@Further@@QEAAIAEAU0@@Z"(ptr %v124, ptr %v124)
  store i32 %t32, ptr %t31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 68, i1 false)
  store i32 4165632, ptr %v126, align 4
  %t33 = getelementptr inbounds i8, ptr %v126, i64 4
  store i32 0, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %v126, i64 8
  store i32 4194303, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %v126, i64 12
  store i32 4194303, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %v126, i64 16
  store i32 4191231, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %v126, i64 20
  store i32 0, ptr %t37, align 4
  %t38 = getelementptr inbounds i8, ptr %v126, i64 24
  store i32 4194303, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %v126, i64 28
  store i32 4165632, ptr %t39, align 4
  %t40 = getelementptr inbounds i8, ptr %v126, i64 32
  store i32 4194303, ptr %t40, align 4
  %t41 = getelementptr inbounds i8, ptr %v126, i64 36
  store i32 0, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr %v126, i64 40
  store i32 4194303, ptr %t42, align 4
  %t43 = getelementptr inbounds i8, ptr %v126, i64 44
  store i32 4194303, ptr %t43, align 4
  %t44 = getelementptr inbounds i8, ptr %v126, i64 48
  store i32 0, ptr %t44, align 4
  %t45 = getelementptr inbounds i8, ptr %v126, i64 52
  store i32 4194303, ptr %t45, align 4
  %t46 = getelementptr inbounds i8, ptr %v126, i64 56
  store i32 4165632, ptr %t46, align 4
  %t47 = getelementptr inbounds i8, ptr %v126, i64 60
  store i32 4165632, ptr %t47, align 4
  %t48 = getelementptr inbounds i8, ptr %v126, i64 64
  store i32 4194303, ptr %t48, align 4
  store i32 0, ptr %v127, align 4
  br label %L1
L1:
  %t49 = load i32, ptr %v127, align 4
  %t50 = icmp slt i32 %t49, 17
  br i1 %t50, label %L2, label %L4
L2:
  %t51 = load i32, ptr %v127, align 4
  %t52 = sext i32 %t51 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %v125, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = load i32, ptr %v127, align 4
  %t57 = sext i32 %t56 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %v126, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = icmp ne i32 %t55, %t60
  br i1 %t61, label %L5, label %L6
L5:
  %t62 = load i32, ptr %v127, align 4
  %t63 = add nsw i32 %t62, 1
  ret i32 %t63
L6:
  br label %L3
L3:
  %t64 = load i32, ptr %v127, align 4
  %t65 = add nsw i32 %t64, 1
  store i32 %t65, ptr %v127, align 4
  br label %L1
L4:
  br i1 false, label %L8, label %L7
L7:
  %t66 = xor i1 true, true
  br label %L8
L8:
  %t67 = phi i1 [ true, %L4 ], [ %t66, %L7 ]
  br i1 %t67, label %L10, label %L9
L9:
  %t68 = sext i32 1 to i64
  %t69 = icmp ne i64 1, %t68
  br label %L10
L10:
  %t70 = phi i1 [ true, %L8 ], [ %t69, %L9 ]
  br i1 %t70, label %L12, label %L11
L11:
  br label %L12
L12:
  %t71 = phi i1 [ true, %L10 ], [ false, %L11 ]
  br i1 %t71, label %L14, label %L13
L13:
  %t72 = call zeroext i1 @"?in_member@?$Derives@UPlain@@@@QEAA_NXZ"(ptr %m5)
  %t73 = xor i1 %t72, true
  br label %L14
L14:
  %t74 = phi i1 [ true, %L12 ], [ %t73, %L13 ]
  br i1 %t74, label %L15, label %L16
L15:
  ret i32 20
L16:
  br i1 true, label %L17, label %L18
L17:
  %t75 = xor i1 false, true
  br label %L18
L18:
  %t76 = phi i1 [ false, %L16 ], [ %t75, %L17 ]
  br i1 %t76, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t77 = phi i32 [ 0, %L19 ], [ 21, %L20 ]
  ret i32 %t77
}

define linkonce_odr dso_local i32 @"??$member@UBetween@@@Derived@@QEAAIAEAUBetween@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UBetween@@@Derived@@QEAAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UBeside@@@Derived@@QEAAIAEAUBeside@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 false, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 false, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 false, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 false, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 false, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 false, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 false, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 false, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UBeside@@@Derived@@QEAAIAEAUBeside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UDerived@@@Derived@@QEAAIAEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UDerived@@@Derived@@QEAAIAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UFurther@@@Derived@@QEAAIAEAUFurther@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UFurther@@@Derived@@QEAAIAEAUFurther@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_class@UBetween@@@Derived@@SAIAEAUBetween@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$of_class@UBetween@@@Derived@@SAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_class@UBeside@@@Derived@@SAIAEAUBeside@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 false, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 false, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 false, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 false, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 false, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 false, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 false, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 false, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$of_class@UBeside@@@Derived@@SAIAEAUBeside@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_class@UDerived@@@Derived@@SAIAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$of_class@UDerived@@@Derived@@SAIAEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UBetween@@@Inside@Derived@@QEAAIAEAUBetween@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UBetween@@@Inside@Derived@@QEAAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UDerived@@@Inside@Derived@@QEAAIAEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UDerived@@@Inside@Derived@@QEAAIAEAU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UBetween@@@Friend@@QEAAIAEAUBetween@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 false, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 false, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 false, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 false, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 false, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 false, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 false, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 false, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UBetween@@@Friend@@QEAAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UDerived@@@Friend@@QEAAIAEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UDerived@@@Friend@@QEAAIAEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UFurther@@@Friend@@QEAAIAEAUFurther@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UFurther@@@Friend@@QEAAIAEAUFurther@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$friendly@UBetween@@@@YAIAEAUBetween@@@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 false, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 false, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 false, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 false, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 false, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 false, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 false, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 false, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$friendly@UBetween@@@@YAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$friendly@UDerived@@@@YAIAEAUDerived@@@Z"(ptr %a0) comdat {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$friendly@UDerived@@@@YAIAEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UBetween@@@Further@@QEAAIAEAUBetween@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UBetween@@@Further@@QEAAIAEAUBetween@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UDerived@@@Further@@QEAAIAEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 false, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 false, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 false, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 false, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 false, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 false, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 false, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 false, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 false, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 false, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 false, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 false, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UDerived@@@Further@@QEAAIAEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UFurther@@@Further@@QEAAIAEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  br i1 true, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  %t2 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ %t2, %L4 ], [ 0, %L5 ]
  %t4 = or i32 %t1, %t3
  br i1 true, label %L7, label %L8
L7:
  %t5 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi i32 [ %t5, %L7 ], [ 0, %L8 ]
  %t7 = or i32 %t4, %t6
  br i1 true, label %L10, label %L11
L10:
  %t8 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t9 = phi i32 [ %t8, %L10 ], [ 0, %L11 ]
  %t10 = or i32 %t7, %t9
  br i1 true, label %L13, label %L14
L13:
  %t11 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t12 = phi i32 [ %t11, %L13 ], [ 0, %L14 ]
  %t13 = or i32 %t10, %t12
  br i1 true, label %L16, label %L17
L16:
  %t14 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t15 = phi i32 [ %t14, %L16 ], [ 0, %L17 ]
  %t16 = or i32 %t13, %t15
  br i1 true, label %L19, label %L20
L19:
  %t17 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ %t17, %L19 ], [ 0, %L20 ]
  %t19 = or i32 %t16, %t18
  br i1 true, label %L22, label %L23
L22:
  %t20 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t21 = phi i32 [ %t20, %L22 ], [ 0, %L23 ]
  %t22 = or i32 %t19, %t21
  br i1 true, label %L25, label %L26
L25:
  %t23 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t24 = phi i32 [ %t23, %L25 ], [ 0, %L26 ]
  %t25 = or i32 %t22, %t24
  br i1 true, label %L28, label %L29
L28:
  %t26 = shl i32 1, 9
  br label %L30
L29:
  br label %L30
L30:
  %t27 = phi i32 [ %t26, %L28 ], [ 0, %L29 ]
  %t28 = or i32 %t25, %t27
  br i1 true, label %L31, label %L32
L31:
  %t29 = shl i32 1, 10
  br label %L33
L32:
  br label %L33
L33:
  %t30 = phi i32 [ %t29, %L31 ], [ 0, %L32 ]
  %t31 = or i32 %t28, %t30
  br i1 true, label %L34, label %L35
L34:
  %t32 = shl i32 1, 11
  br label %L36
L35:
  br label %L36
L36:
  %t33 = phi i32 [ %t32, %L34 ], [ 0, %L35 ]
  %t34 = or i32 %t31, %t33
  br i1 true, label %L37, label %L38
L37:
  %t35 = shl i32 1, 12
  br label %L39
L38:
  br label %L39
L39:
  %t36 = phi i32 [ %t35, %L37 ], [ 0, %L38 ]
  %t37 = or i32 %t34, %t36
  br i1 true, label %L40, label %L41
L40:
  %t38 = shl i32 1, 13
  br label %L42
L41:
  br label %L42
L42:
  %t39 = phi i32 [ %t38, %L40 ], [ 0, %L41 ]
  %t40 = or i32 %t37, %t39
  br i1 true, label %L43, label %L44
L43:
  %t41 = shl i32 1, 14
  br label %L45
L44:
  br label %L45
L45:
  %t42 = phi i32 [ %t41, %L43 ], [ 0, %L44 ]
  %t43 = or i32 %t40, %t42
  br i1 true, label %L46, label %L47
L46:
  %t44 = shl i32 1, 15
  br label %L48
L47:
  br label %L48
L48:
  %t45 = phi i32 [ %t44, %L46 ], [ 0, %L47 ]
  %t46 = or i32 %t43, %t45
  br i1 true, label %L49, label %L50
L49:
  %t47 = shl i32 1, 16
  br label %L51
L50:
  br label %L51
L51:
  %t48 = phi i32 [ %t47, %L49 ], [ 0, %L50 ]
  %t49 = or i32 %t46, %t48
  br i1 true, label %L52, label %L53
L52:
  %t50 = shl i32 1, 17
  br label %L54
L53:
  br label %L54
L54:
  %t51 = phi i32 [ %t50, %L52 ], [ 0, %L53 ]
  %t52 = or i32 %t49, %t51
  br i1 true, label %L55, label %L56
L55:
  %t53 = shl i32 1, 18
  br label %L57
L56:
  br label %L57
L57:
  %t54 = phi i32 [ %t53, %L55 ], [ 0, %L56 ]
  %t55 = or i32 %t52, %t54
  br i1 true, label %L58, label %L59
L58:
  %t56 = shl i32 1, 19
  br label %L60
L59:
  br label %L60
L60:
  %t57 = phi i32 [ %t56, %L58 ], [ 0, %L59 ]
  %t58 = or i32 %t55, %t57
  br i1 true, label %L61, label %L62
L61:
  %t59 = shl i32 1, 20
  br label %L63
L62:
  br label %L63
L63:
  %t60 = phi i32 [ %t59, %L61 ], [ 0, %L62 ]
  %t61 = or i32 %t58, %t60
  br i1 true, label %L64, label %L65
L64:
  %t62 = shl i32 1, 21
  br label %L66
L65:
  br label %L66
L66:
  %t63 = phi i32 [ %t62, %L64 ], [ 0, %L65 ]
  %t64 = or i32 %t61, %t63
  ret i32 %t64
}

$"??$member@UFurther@@@Further@@QEAAIAEAU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?in_member@?$Derives@UPlain@@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?in_member@?$Derives@UPlain@@@@QEAA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

