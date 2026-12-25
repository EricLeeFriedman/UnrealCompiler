target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?l@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?ge@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = icmp ne i32 0, 0
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = icmp ne i32 0, 0
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  br i1 %t2, label %L4, label %L3
L3:
  %t3 = icmp ne i32 1, 1
  br label %L4
L4:
  %t4 = phi i1 [ true, %L2 ], [ %t3, %L3 ]
  br i1 %t4, label %L6, label %L5
L5:
  %t5 = icmp ne i32 0, 0
  br label %L6
L6:
  %t6 = phi i1 [ true, %L4 ], [ %t5, %L5 ]
  br i1 %t6, label %L8, label %L7
L7:
  %t7 = icmp ne i32 0, 0
  br label %L8
L8:
  %t8 = phi i1 [ true, %L6 ], [ %t7, %L7 ]
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = icmp ne i32 0, 0
  br label %L10
L10:
  %t10 = phi i1 [ true, %L8 ], [ %t9, %L9 ]
  br i1 %t10, label %L11, label %L12
L11:
  ret i32 1
L12:
  %t11 = icmp ne i32 0, 0
  br i1 %t11, label %L14, label %L13
L13:
  %t12 = icmp ne i32 0, 0
  br label %L14
L14:
  %t13 = phi i1 [ true, %L12 ], [ %t12, %L13 ]
  br i1 %t13, label %L16, label %L15
L15:
  %t14 = icmp ne i32 1, 1
  br label %L16
L16:
  %t15 = phi i1 [ true, %L14 ], [ %t14, %L15 ]
  br i1 %t15, label %L18, label %L17
L17:
  %t16 = icmp ne i32 1, 1
  br label %L18
L18:
  %t17 = phi i1 [ true, %L16 ], [ %t16, %L17 ]
  br i1 %t17, label %L20, label %L19
L19:
  %t18 = icmp ne i32 1, 1
  br label %L20
L20:
  %t19 = phi i1 [ true, %L18 ], [ %t18, %L19 ]
  br i1 %t19, label %L22, label %L21
L21:
  %t20 = icmp ne i32 1, 1
  br label %L22
L22:
  %t21 = phi i1 [ true, %L20 ], [ %t20, %L21 ]
  br i1 %t21, label %L23, label %L24
L23:
  ret i32 2
L24:
  %t22 = icmp ne i32 1, 1
  br i1 %t22, label %L26, label %L25
L25:
  %t23 = icmp ne i32 1, 1
  br label %L26
L26:
  %t24 = phi i1 [ true, %L24 ], [ %t23, %L25 ]
  br i1 %t24, label %L28, label %L27
L27:
  %t25 = icmp ne i32 0, 0
  br label %L28
L28:
  %t26 = phi i1 [ true, %L26 ], [ %t25, %L27 ]
  br i1 %t26, label %L30, label %L29
L29:
  %t27 = icmp ne i32 0, 0
  br label %L30
L30:
  %t28 = phi i1 [ true, %L28 ], [ %t27, %L29 ]
  br i1 %t28, label %L32, label %L31
L31:
  %t29 = icmp ne i32 1, 1
  br label %L32
L32:
  %t30 = phi i1 [ true, %L30 ], [ %t29, %L31 ]
  br i1 %t30, label %L34, label %L33
L33:
  %t31 = icmp ne i32 0, 0
  br label %L34
L34:
  %t32 = phi i1 [ true, %L32 ], [ %t31, %L33 ]
  br i1 %t32, label %L35, label %L36
L35:
  ret i32 3
L36:
  %t33 = icmp ne i32 0, 0
  br i1 %t33, label %L38, label %L37
L37:
  %t34 = icmp ne i32 0, 0
  br label %L38
L38:
  %t35 = phi i1 [ true, %L36 ], [ %t34, %L37 ]
  br i1 %t35, label %L40, label %L39
L39:
  %t36 = icmp ne i32 0, 0
  br label %L40
L40:
  %t37 = phi i1 [ true, %L38 ], [ %t36, %L39 ]
  br i1 %t37, label %L42, label %L41
L41:
  %t38 = icmp ne i32 1, 1
  br label %L42
L42:
  %t39 = phi i1 [ true, %L40 ], [ %t38, %L41 ]
  br i1 %t39, label %L44, label %L43
L43:
  %t40 = icmp ne i32 1, 1
  br label %L44
L44:
  %t41 = phi i1 [ true, %L42 ], [ %t40, %L43 ]
  br i1 %t41, label %L46, label %L45
L45:
  %t42 = icmp ne i32 0, 0
  br label %L46
L46:
  %t43 = phi i1 [ true, %L44 ], [ %t42, %L45 ]
  br i1 %t43, label %L47, label %L48
L47:
  ret i32 4
L48:
  %t44 = icmp ne i32 0, 0
  br i1 %t44, label %L50, label %L49
L49:
  %t45 = icmp ne i32 0, 0
  br label %L50
L50:
  %t46 = phi i1 [ true, %L48 ], [ %t45, %L49 ]
  br i1 %t46, label %L52, label %L51
L51:
  %t47 = icmp ne i32 0, 0
  br label %L52
L52:
  %t48 = phi i1 [ true, %L50 ], [ %t47, %L51 ]
  br i1 %t48, label %L54, label %L53
L53:
  %t49 = icmp ne i32 0, 0
  br label %L54
L54:
  %t50 = phi i1 [ true, %L52 ], [ %t49, %L53 ]
  br i1 %t50, label %L56, label %L55
L55:
  %t51 = icmp ne i32 0, 0
  br label %L56
L56:
  %t52 = phi i1 [ true, %L54 ], [ %t51, %L55 ]
  br i1 %t52, label %L58, label %L57
L57:
  %t53 = icmp ne i32 0, 0
  br label %L58
L58:
  %t54 = phi i1 [ true, %L56 ], [ %t53, %L57 ]
  br i1 %t54, label %L59, label %L60
L59:
  ret i32 5
L60:
  %t55 = icmp ne i32 0, 0
  br i1 %t55, label %L62, label %L61
L61:
  %t56 = icmp ne i32 1, 1
  br label %L62
L62:
  %t57 = phi i1 [ true, %L60 ], [ %t56, %L61 ]
  br i1 %t57, label %L64, label %L63
L63:
  %t58 = icmp ne i32 1, 1
  br label %L64
L64:
  %t59 = phi i1 [ true, %L62 ], [ %t58, %L63 ]
  br i1 %t59, label %L66, label %L65
L65:
  %t60 = icmp ne i32 0, 0
  br label %L66
L66:
  %t61 = phi i1 [ true, %L64 ], [ %t60, %L65 ]
  br i1 %t61, label %L67, label %L68
L67:
  ret i32 6
L68:
  ret i32 0
}

