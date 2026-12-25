target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v3@@3PEQF3@@HEQ1@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

@"?p10@@3PEAPEQF10@@HEA" = dso_local global ptr null, align 8

@"?b16@@3_NA" = dso_local global i8 1, align 1

@"?v18@@3PEAU?$V18@UF18@@@@EA" = dso_local global ptr null, align 8

@"?q23@@3P6AXPEQF23@@H@ZEA" = dso_local global ptr null, align 8

@"?l24@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

@"?v@n27@@3PEQF27@@HEQ2@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

define dso_local i32 @"?g6@@YAHPEQF6@@H@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = trunc i64 12 to i32
  ret i32 %t0
}

define dso_local void @"?g9@@YAPEQF9@@HXZ"(ptr sret([12 x i8]) align 4 %ret) {
L0:
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %ret, align 4
  ret void
}

define dso_local void @"?f15@@YAXXZ"() {
L0:
  %v79 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %v79, align 4
  ret void
}

define dso_local i32 @"?c19@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t19@UF19@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c33@@YAHZZ"(...) {
L0:
  ret i32 0
}

define dso_local i32 @"?g33@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"?c33@@YAHZZ"({ i32, i32, i32 } { i32 0, i32 0, i32 -1 })
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L2
L2:
  %t0 = phi i1 [ false, %L0 ], [ true, %L1 ]
  br i1 %t0, label %L3, label %L4
L3:
  br label %L4
L4:
  %t1 = phi i1 [ false, %L2 ], [ true, %L3 ]
  br i1 %t1, label %L5, label %L6
L5:
  br label %L6
L6:
  %t2 = phi i1 [ false, %L4 ], [ true, %L5 ]
  br i1 %t2, label %L7, label %L8
L7:
  br label %L8
L8:
  %t3 = phi i1 [ false, %L6 ], [ true, %L7 ]
  br i1 %t3, label %L9, label %L10
L9:
  br label %L10
L10:
  %t4 = phi i1 [ false, %L8 ], [ true, %L9 ]
  br i1 %t4, label %L11, label %L12
L11:
  br label %L12
L12:
  %t5 = phi i1 [ false, %L10 ], [ true, %L11 ]
  br i1 %t5, label %L13, label %L14
L13:
  br label %L14
L14:
  %t6 = phi i1 [ false, %L12 ], [ true, %L13 ]
  br i1 %t6, label %L15, label %L16
L15:
  br label %L16
L16:
  %t7 = phi i1 [ false, %L14 ], [ true, %L15 ]
  br i1 %t7, label %L17, label %L18
L17:
  br label %L18
L18:
  %t8 = phi i1 [ false, %L16 ], [ true, %L17 ]
  br i1 %t8, label %L19, label %L20
L19:
  br label %L20
L20:
  %t9 = phi i1 [ false, %L18 ], [ true, %L19 ]
  br i1 %t9, label %L21, label %L22
L21:
  br label %L22
L22:
  %t10 = phi i1 [ false, %L20 ], [ true, %L21 ]
  br i1 %t10, label %L23, label %L24
L23:
  br label %L24
L24:
  %t11 = phi i1 [ false, %L22 ], [ true, %L23 ]
  br i1 %t11, label %L25, label %L26
L25:
  br label %L26
L26:
  %t12 = phi i1 [ false, %L24 ], [ true, %L25 ]
  br i1 %t12, label %L27, label %L28
L27:
  br label %L28
L28:
  %t13 = phi i1 [ false, %L26 ], [ true, %L27 ]
  br i1 %t13, label %L29, label %L30
L29:
  br label %L30
L30:
  %t14 = phi i1 [ false, %L28 ], [ true, %L29 ]
  br i1 %t14, label %L31, label %L32
L31:
  br label %L32
L32:
  %t15 = phi i1 [ false, %L30 ], [ true, %L31 ]
  br i1 %t15, label %L33, label %L34
L33:
  br label %L34
L34:
  %t16 = phi i1 [ false, %L32 ], [ true, %L33 ]
  br i1 %t16, label %L35, label %L36
L35:
  br label %L36
L36:
  %t17 = phi i1 [ false, %L34 ], [ true, %L35 ]
  br i1 %t17, label %L37, label %L38
L37:
  br label %L38
L38:
  %t18 = phi i1 [ false, %L36 ], [ true, %L37 ]
  br i1 %t18, label %L39, label %L40
L39:
  br label %L40
L40:
  %t19 = phi i1 [ false, %L38 ], [ true, %L39 ]
  %t20 = xor i1 %t19, true
  br i1 %t20, label %L41, label %L42
L41:
  ret i32 1
L42:
  br i1 true, label %L43, label %L44
L43:
  br label %L44
L44:
  %t21 = phi i1 [ false, %L42 ], [ true, %L43 ]
  br i1 %t21, label %L45, label %L46
L45:
  br label %L46
L46:
  %t22 = phi i1 [ false, %L44 ], [ true, %L45 ]
  br i1 %t22, label %L47, label %L48
L47:
  br label %L48
L48:
  %t23 = phi i1 [ false, %L46 ], [ true, %L47 ]
  br i1 %t23, label %L49, label %L50
L49:
  br label %L50
L50:
  %t24 = phi i1 [ false, %L48 ], [ true, %L49 ]
  br i1 %t24, label %L51, label %L52
L51:
  br label %L52
L52:
  %t25 = phi i1 [ false, %L50 ], [ true, %L51 ]
  br i1 %t25, label %L53, label %L54
L53:
  br label %L54
L54:
  %t26 = phi i1 [ false, %L52 ], [ true, %L53 ]
  br i1 %t26, label %L55, label %L56
L55:
  br label %L56
L56:
  %t27 = phi i1 [ false, %L54 ], [ true, %L55 ]
  br i1 %t27, label %L57, label %L58
L57:
  br label %L58
L58:
  %t28 = phi i1 [ false, %L56 ], [ true, %L57 ]
  br i1 %t28, label %L59, label %L60
L59:
  br label %L60
L60:
  %t29 = phi i1 [ false, %L58 ], [ true, %L59 ]
  br i1 %t29, label %L61, label %L62
L61:
  br label %L62
L62:
  %t30 = phi i1 [ false, %L60 ], [ true, %L61 ]
  %t31 = xor i1 %t30, true
  br i1 %t31, label %L63, label %L64
L63:
  ret i32 2
L64:
  %t32 = sext i32 40 to i64
  %t33 = icmp eq i64 40, %t32
  br i1 %t33, label %L65, label %L66
L65:
  %t34 = sext i32 24 to i64
  %t35 = icmp eq i64 24, %t34
  br label %L66
L66:
  %t36 = phi i1 [ false, %L64 ], [ %t35, %L65 ]
  br i1 %t36, label %L67, label %L68
L67:
  %t37 = sext i32 24 to i64
  %t38 = icmp eq i64 24, %t37
  br label %L68
L68:
  %t39 = phi i1 [ false, %L66 ], [ %t38, %L67 ]
  br i1 %t39, label %L69, label %L70
L69:
  %t40 = sext i32 12 to i64
  %t41 = icmp eq i64 12, %t40
  br label %L70
L70:
  %t42 = phi i1 [ false, %L68 ], [ %t41, %L69 ]
  br i1 %t42, label %L71, label %L72
L71:
  br label %L73
L72:
  br label %L73
L73:
  %t43 = phi i32 [ 0, %L71 ], [ 3, %L72 ]
  ret i32 %t43
}

define linkonce_odr dso_local i32 @"??$t19@UF19@@@@YAHXZ"() comdat {
L0:
  %v99 = alloca i32, align 4
  store i32 -1, ptr %v99, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$t19@UF19@@@@YAHXZ" = comdat any

@"?v4@@3PEQF4@@HEQ1@" = external dso_local global i32, align 4

@"?zz@@3PEQF2@@HEQ1@" = external dso_local global i32, align 4

