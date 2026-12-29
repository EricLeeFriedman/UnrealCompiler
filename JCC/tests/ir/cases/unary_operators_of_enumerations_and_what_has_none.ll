target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??D@YA?AUK@@W4A@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 10, %t0
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [3 x i32], align 4
  %v47 = alloca ptr, align 8
  store i32 1, ptr %v44, align 4
  store i32 1, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  store i32 1, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %v46, ptr %v47, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = call i32 @"??D@YA?AUK@@W4A@@@Z"(i32 %t2)
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  %t5 = icmp ne i32 %t4, 11
  br i1 %t5, label %L2, label %L1
L1:
  %t6 = call i32 @"??D@YA?AUK@@W4A@@@Z"(i32 0)
  store i32 %t6, ptr %m1, align 4
  %t7 = load i32, ptr %m1, align 4
  %t8 = icmp ne i32 %t7, 10
  br label %L2
L2:
  %t9 = phi i1 [ true, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L4, label %L3
L3:
  %t10 = call i32 @"??$?DW4B@@@@YA?AUK@@AEBW4B@@@Z"(ptr %v45)
  store i32 %t10, ptr %m2, align 4
  %t11 = load i32, ptr %m2, align 4
  %t12 = icmp ne i32 %t11, 20
  br label %L4
L4:
  %t13 = phi i1 [ true, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L6, label %L5
L5:
  %t14 = load i32, ptr %v46, align 4
  %t15 = icmp ne i32 %t14, 1
  br label %L6
L6:
  %t16 = phi i1 [ true, %L4 ], [ %t15, %L5 ]
  br i1 %t16, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t17 = call i32 @"??$minus@AEAY02H@@YAHAEAY02H@Z"(ptr %v46)
  %t18 = icmp ne i32 %t17, 0
  br i1 %t18, label %L10, label %L9
L9:
  %t19 = call i32 @"??$minus@AEAY01$$CBD@@YAHAEAY01$$CBD@Z"(ptr @.str.0)
  %t20 = icmp ne i32 %t19, 0
  br label %L10
L10:
  %t21 = phi i1 [ true, %L8 ], [ %t20, %L9 ]
  br i1 %t21, label %L12, label %L11
L11:
  %t22 = call i32 @"??$minus@A6AXXZ@@YAHA6AXXZ@Z"(ptr @"?f@@YAXXZ")
  %t23 = icmp ne i32 %t22, 0
  br label %L12
L12:
  %t24 = phi i1 [ true, %L10 ], [ %t23, %L11 ]
  br i1 %t24, label %L14, label %L13
L13:
  %t25 = call i32 @"??$minus@AEAW4A@@@@YAHAEAW4A@@@Z"(ptr %v44)
  %t26 = icmp ne i32 %t25, 0
  br label %L14
L14:
  %t27 = phi i1 [ true, %L12 ], [ %t26, %L13 ]
  br i1 %t27, label %L16, label %L15
L15:
  %t28 = call i32 @"??$minus@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %v45)
  %t29 = icmp ne i32 %t28, 0
  %t30 = xor i1 %t29, true
  br label %L16
L16:
  %t31 = phi i1 [ true, %L14 ], [ %t30, %L15 ]
  br i1 %t31, label %L18, label %L17
L17:
  %t32 = call i32 @"??$minus@AEAPEAH@@YAHAEAPEAH@Z"(ptr %v47)
  %t33 = icmp ne i32 %t32, 0
  br label %L18
L18:
  %t34 = phi i1 [ true, %L16 ], [ %t33, %L17 ]
  br i1 %t34, label %L19, label %L20
L19:
  ret i32 2
L20:
  %t35 = call i32 @"??$flipped@AEAY02H@@YAHAEAY02H@Z"(ptr %v46)
  %t36 = icmp ne i32 %t35, 0
  br i1 %t36, label %L22, label %L21
L21:
  %t37 = call i32 @"??$flipped@AEAY01$$CBD@@YAHAEAY01$$CBD@Z"(ptr @.str.0)
  %t38 = icmp ne i32 %t37, 0
  br label %L22
L22:
  %t39 = phi i1 [ true, %L20 ], [ %t38, %L21 ]
  br i1 %t39, label %L24, label %L23
L23:
  %t40 = call i32 @"??$flipped@A6AXXZ@@YAHA6AXXZ@Z"(ptr @"?f@@YAXXZ")
  %t41 = icmp ne i32 %t40, 0
  br label %L24
L24:
  %t42 = phi i1 [ true, %L22 ], [ %t41, %L23 ]
  br i1 %t42, label %L26, label %L25
L25:
  %t43 = call i32 @"??$flipped@AEAW4A@@@@YAHAEAW4A@@@Z"(ptr %v44)
  %t44 = icmp ne i32 %t43, 0
  br label %L26
L26:
  %t45 = phi i1 [ true, %L24 ], [ %t44, %L25 ]
  br i1 %t45, label %L28, label %L27
L27:
  %t46 = call i32 @"??$flipped@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %v45)
  %t47 = icmp ne i32 %t46, 0
  %t48 = xor i1 %t47, true
  br label %L28
L28:
  %t49 = phi i1 [ true, %L26 ], [ %t48, %L27 ]
  br i1 %t49, label %L30, label %L29
L29:
  %t50 = call i32 @"??$flipped@AEAPEAH@@YAHAEAPEAH@Z"(ptr %v47)
  %t51 = icmp ne i32 %t50, 0
  br label %L30
L30:
  %t52 = phi i1 [ true, %L28 ], [ %t51, %L29 ]
  br i1 %t52, label %L31, label %L32
L31:
  ret i32 3
L32:
  %t53 = call i32 @"??$stepped@AEAY02H@@YAHAEAY02H@Z"(ptr %v46)
  %t54 = icmp ne i32 %t53, 0
  br i1 %t54, label %L34, label %L33
L33:
  %t55 = call i32 @"??$stepped@A6AXXZ@@YAHA6AXXZ@Z"(ptr @"?f@@YAXXZ")
  %t56 = icmp ne i32 %t55, 0
  br label %L34
L34:
  %t57 = phi i1 [ true, %L32 ], [ %t56, %L33 ]
  br i1 %t57, label %L36, label %L35
L35:
  %t58 = call i32 @"??$stepped@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %v45)
  %t59 = icmp ne i32 %t58, 0
  br label %L36
L36:
  %t60 = phi i1 [ true, %L34 ], [ %t59, %L35 ]
  br i1 %t60, label %L38, label %L37
L37:
  %t61 = call i32 @"??$stepped@AEAPEAH@@YAHAEAPEAH@Z"(ptr %v47)
  %t62 = icmp ne i32 %t61, 0
  %t63 = xor i1 %t62, true
  br label %L38
L38:
  %t64 = phi i1 [ true, %L36 ], [ %t63, %L37 ]
  br i1 %t64, label %L39, label %L40
L39:
  ret i32 4
L40:
  %t65 = call i32 @"??$below@AEAY02H@@YAHAEAY02H@Z"(ptr %v46)
  %t66 = icmp ne i32 %t65, 0
  br i1 %t66, label %L42, label %L41
L41:
  %t67 = call i32 @"??$below@A6AXXZ@@YAHA6AXXZ@Z"(ptr @"?f@@YAXXZ")
  %t68 = icmp ne i32 %t67, 0
  br label %L42
L42:
  %t69 = phi i1 [ true, %L40 ], [ %t68, %L41 ]
  br i1 %t69, label %L44, label %L43
L43:
  %t70 = call i32 @"??$below@AEAPEAH@@YAHAEAPEAH@Z"(ptr %v47)
  %t71 = icmp ne i32 %t70, 0
  br label %L44
L44:
  %t72 = phi i1 [ true, %L42 ], [ %t71, %L43 ]
  br i1 %t72, label %L46, label %L45
L45:
  %t73 = call i32 @"??$below@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %v45)
  %t74 = icmp ne i32 %t73, 0
  %t75 = xor i1 %t74, true
  br label %L46
L46:
  %t76 = phi i1 [ true, %L44 ], [ %t75, %L45 ]
  br i1 %t76, label %L48, label %L47
L47:
  %t77 = sext i32 0 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %v46, i64 %t78
  %t80 = call i32 @"??$below@AEAH@@YAHAEAH@Z"(ptr %t79)
  %t81 = icmp ne i32 %t80, 0
  %t82 = xor i1 %t81, true
  br label %L48
L48:
  %t83 = phi i1 [ true, %L46 ], [ %t82, %L47 ]
  br i1 %t83, label %L49, label %L50
L49:
  ret i32 5
L50:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$?DW4B@@@@YA?AUK@@AEBW4B@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 20, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?DW4B@@@@YA?AUK@@AEBW4B@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@AEAY02H@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 0
}

$"??$minus@AEAY02H@@YAHAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@AEAY01$$CBD@@YAHAEAY01$$CBD@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 0
}

$"??$minus@AEAY01$$CBD@@YAHAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@A6AXXZ@@YAHA6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 0
}

$"??$minus@A6AXXZ@@YAHA6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@AEAW4A@@@@YAHAEAW4A@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 0
}

$"??$minus@AEAW4A@@@@YAHAEAW4A@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 1
}

$"??$minus@AEAW4B@@@@YAHAEAW4B@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$minus@AEAPEAH@@YAHAEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 0
}

$"??$minus@AEAPEAH@@YAHAEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@AEAY02H@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 0
}

$"??$flipped@AEAY02H@@YAHAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@AEAY01$$CBD@@YAHAEAY01$$CBD@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 0
}

$"??$flipped@AEAY01$$CBD@@YAHAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@A6AXXZ@@YAHA6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 0
}

$"??$flipped@A6AXXZ@@YAHA6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@AEAW4A@@@@YAHAEAW4A@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 0
}

$"??$flipped@AEAW4A@@@@YAHAEAW4A@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 1
}

$"??$flipped@AEAW4B@@@@YAHAEAW4B@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$flipped@AEAPEAH@@YAHAEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 0
}

$"??$flipped@AEAPEAH@@YAHAEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stepped@AEAY02H@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 0
}

$"??$stepped@AEAY02H@@YAHAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stepped@A6AXXZ@@YAHA6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 0
}

$"??$stepped@A6AXXZ@@YAHA6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stepped@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 0
}

$"??$stepped@AEAW4B@@@@YAHAEAW4B@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$stepped@AEAPEAH@@YAHAEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

$"??$stepped@AEAPEAH@@YAHAEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$below@AEAY02H@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 0
}

$"??$below@AEAY02H@@YAHAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$below@A6AXXZ@@YAHA6AXXZ@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 0
}

$"??$below@A6AXXZ@@YAHA6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$below@AEAPEAH@@YAHAEAPEAH@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 0
}

$"??$below@AEAPEAH@@YAHAEAPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$below@AEAW4B@@@@YAHAEAW4B@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 1
}

$"??$below@AEAW4B@@@@YAHAEAW4B@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$below@AEAH@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 1
}

$"??$below@AEAH@@YAHAEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

