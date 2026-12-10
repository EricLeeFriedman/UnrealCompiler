target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v81, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = load ptr, ptr %v81, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v81 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v81, align 8
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = load ptr, ptr %v81, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  store i32 0, ptr %v80, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = shl i32 1, 0
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 0, %L2 ]
  %t2 = load i32, ptr %v80, align 4
  %t3 = or i32 %t2, %t1
  store i32 %t3, ptr %v80, align 4
  br i1 true, label %L4, label %L5
L4:
  %t4 = shl i32 1, 1
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ %t4, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v80, align 4
  %t7 = or i32 %t6, %t5
  store i32 %t7, ptr %v80, align 4
  br i1 true, label %L7, label %L8
L7:
  %t8 = shl i32 1, 2
  br label %L9
L8:
  br label %L9
L9:
  %t9 = phi i32 [ %t8, %L7 ], [ 0, %L8 ]
  %t10 = load i32, ptr %v80, align 4
  %t11 = or i32 %t10, %t9
  store i32 %t11, ptr %v80, align 4
  br i1 false, label %L10, label %L11
L10:
  %t12 = shl i32 1, 3
  br label %L12
L11:
  br label %L12
L12:
  %t13 = phi i32 [ %t12, %L10 ], [ 0, %L11 ]
  %t14 = load i32, ptr %v80, align 4
  %t15 = or i32 %t14, %t13
  store i32 %t15, ptr %v80, align 4
  br i1 true, label %L13, label %L14
L13:
  %t16 = shl i32 1, 4
  br label %L15
L14:
  br label %L15
L15:
  %t17 = phi i32 [ %t16, %L13 ], [ 0, %L14 ]
  %t18 = load i32, ptr %v80, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v80, align 4
  br i1 false, label %L16, label %L17
L16:
  %t20 = shl i32 1, 5
  br label %L18
L17:
  br label %L18
L18:
  %t21 = phi i32 [ %t20, %L16 ], [ 0, %L17 ]
  %t22 = load i32, ptr %v80, align 4
  %t23 = or i32 %t22, %t21
  store i32 %t23, ptr %v80, align 4
  br i1 true, label %L19, label %L20
L19:
  %t24 = shl i32 1, 6
  br label %L21
L20:
  br label %L21
L21:
  %t25 = phi i32 [ %t24, %L19 ], [ 0, %L20 ]
  %t26 = load i32, ptr %v80, align 4
  %t27 = or i32 %t26, %t25
  store i32 %t27, ptr %v80, align 4
  br i1 true, label %L22, label %L23
L22:
  %t28 = shl i32 1, 7
  br label %L24
L23:
  br label %L24
L24:
  %t29 = phi i32 [ %t28, %L22 ], [ 0, %L23 ]
  %t30 = load i32, ptr %v80, align 4
  %t31 = or i32 %t30, %t29
  store i32 %t31, ptr %v80, align 4
  br i1 false, label %L25, label %L26
L25:
  %t32 = shl i32 1, 8
  br label %L27
L26:
  br label %L27
L27:
  %t33 = phi i32 [ %t32, %L25 ], [ 0, %L26 ]
  %t34 = load i32, ptr %v80, align 4
  %t35 = or i32 %t34, %t33
  store i32 %t35, ptr %v80, align 4
  br i1 true, label %L28, label %L29
L28:
  %t36 = shl i32 1, 23
  br label %L30
L29:
  br label %L30
L30:
  %t37 = phi i32 [ %t36, %L28 ], [ 0, %L29 ]
  %t38 = load i32, ptr %v80, align 4
  %t39 = or i32 %t38, %t37
  store i32 %t39, ptr %v80, align 4
  br i1 false, label %L31, label %L32
L31:
  %t40 = shl i32 1, 24
  br label %L33
L32:
  br label %L33
L33:
  %t41 = phi i32 [ %t40, %L31 ], [ 0, %L32 ]
  %t42 = load i32, ptr %v80, align 4
  %t43 = or i32 %t42, %t41
  store i32 %t43, ptr %v80, align 4
  br i1 false, label %L34, label %L35
L34:
  %t44 = shl i32 1, 9
  br label %L36
L35:
  br label %L36
L36:
  %t45 = phi i32 [ %t44, %L34 ], [ 0, %L35 ]
  %t46 = load i32, ptr %v80, align 4
  %t47 = or i32 %t46, %t45
  store i32 %t47, ptr %v80, align 4
  br i1 true, label %L37, label %L38
L37:
  %t48 = shl i32 1, 10
  br label %L39
L38:
  br label %L39
L39:
  %t49 = phi i32 [ %t48, %L37 ], [ 0, %L38 ]
  %t50 = load i32, ptr %v80, align 4
  %t51 = or i32 %t50, %t49
  store i32 %t51, ptr %v80, align 4
  br i1 true, label %L40, label %L41
L40:
  %t52 = shl i32 1, 11
  br label %L42
L41:
  br label %L42
L42:
  %t53 = phi i32 [ %t52, %L40 ], [ 0, %L41 ]
  %t54 = load i32, ptr %v80, align 4
  %t55 = or i32 %t54, %t53
  store i32 %t55, ptr %v80, align 4
  br i1 false, label %L43, label %L44
L43:
  %t56 = shl i32 1, 12
  br label %L45
L44:
  br label %L45
L45:
  %t57 = phi i32 [ %t56, %L43 ], [ 0, %L44 ]
  %t58 = load i32, ptr %v80, align 4
  %t59 = or i32 %t58, %t57
  store i32 %t59, ptr %v80, align 4
  br i1 true, label %L46, label %L47
L46:
  %t60 = shl i32 1, 13
  br label %L48
L47:
  br label %L48
L48:
  %t61 = phi i32 [ %t60, %L46 ], [ 0, %L47 ]
  %t62 = load i32, ptr %v80, align 4
  %t63 = or i32 %t62, %t61
  store i32 %t63, ptr %v80, align 4
  br i1 false, label %L49, label %L50
L49:
  %t64 = shl i32 1, 14
  br label %L51
L50:
  br label %L51
L51:
  %t65 = phi i32 [ %t64, %L49 ], [ 0, %L50 ]
  %t66 = load i32, ptr %v80, align 4
  %t67 = or i32 %t66, %t65
  store i32 %t67, ptr %v80, align 4
  br i1 true, label %L52, label %L53
L52:
  %t68 = shl i32 1, 15
  br label %L54
L53:
  br label %L54
L54:
  %t69 = phi i32 [ %t68, %L52 ], [ 0, %L53 ]
  %t70 = load i32, ptr %v80, align 4
  %t71 = or i32 %t70, %t69
  store i32 %t71, ptr %v80, align 4
  br i1 false, label %L55, label %L56
L55:
  %t72 = shl i32 1, 16
  br label %L57
L56:
  br label %L57
L57:
  %t73 = phi i32 [ %t72, %L55 ], [ 0, %L56 ]
  %t74 = load i32, ptr %v80, align 4
  %t75 = or i32 %t74, %t73
  store i32 %t75, ptr %v80, align 4
  store i32 3, ptr %v81, align 4
  store ptr %v81, ptr %m0, align 8
  %t76 = call i32 @"??$closure_bits@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m0)
  %t77 = shl i32 %t76, 17
  %t78 = load i32, ptr %v80, align 4
  %t79 = or i32 %t78, %t77
  store i32 %t79, ptr %v80, align 4
  store ptr %v81, ptr %m1, align 8
  %t80 = call i32 @"??$closure_bits@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %m1)
  %t81 = shl i32 %t80, 20
  %t82 = load i32, ptr %v80, align 4
  %t83 = or i32 %t82, %t81
  store i32 %t83, ptr %v80, align 4
  %t84 = load i32, ptr %v80, align 4
  ret i32 %t84
}

define linkonce_odr dso_local i32 @"??$closure_bits@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  %t3 = sext i32 8 to i64
  %t4 = icmp eq i64 8, %t3
  br i1 %t4, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t5 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$closure_bits@V<lambda_1>@?0??run@@YAHXZ@@@YAHAEBV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$closure_bits@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  %t3 = sext i32 8 to i64
  %t4 = icmp eq i64 8, %t3
  br i1 %t4, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t5 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$closure_bits@V<lambda_2>@?0??run@@YAHXZ@@@YAHAEBV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

