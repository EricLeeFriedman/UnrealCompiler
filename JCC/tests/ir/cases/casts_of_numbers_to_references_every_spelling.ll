target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?$RT1@from_float@@3AEBHEB" = internal global [4 x i8] c"\02\00\00\00", align 4

@"?from_float@@3AEBHEB" = dso_local constant ptr @"?$RT1@from_float@@3AEBHEB", align 8

@"?$RT1@from_short@@3AEBHEB" = internal global [4 x i8] c"\04\00\00\00", align 4

@"?from_short@@3AEBHEB" = dso_local constant ptr @"?$RT1@from_short@@3AEBHEB", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca float, align 4
  %v33 = alloca i16, align 2
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v31, align 4
  store float 0x4004000000000000, ptr %v32, align 4
  %t0 = trunc i32 6 to i16
  store i16 %t0, ptr %v33, align 2
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp ne i32 %t1, 1075838976
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v31, align 4
  %t4 = or i32 %t3, 1
  store i32 %t4, ptr %v31, align 4
  br label %L2
L2:
  %t5 = load float, ptr %v32, align 4
  %t6 = fptosi float %t5 to i32
  store i32 %t6, ptr %m0, align 4
  store ptr %m0, ptr %v34, align 8
  %t7 = sitofp i32 0 to float
  store float %t7, ptr %v32, align 4
  %t8 = load ptr, ptr %v34, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 2
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load i32, ptr %v31, align 4
  %t12 = or i32 %t11, 2
  store i32 %t12, ptr %v31, align 4
  br label %L4
L4:
  %t13 = load i16, ptr %v33, align 2
  %t14 = sext i16 %t13 to i64
  store i64 %t14, ptr %m1, align 8
  store ptr %m1, ptr %v35, align 8
  %t15 = trunc i32 1 to i16
  store i16 %t15, ptr %v33, align 2
  %t16 = load ptr, ptr %v35, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = sext i32 6 to i64
  %t19 = icmp ne i64 %t17, %t18
  br i1 %t19, label %L6, label %L5
L5:
  %t20 = load i16, ptr %v33, align 2
  %t21 = sext i16 %t20 to i32
  store i32 %t21, ptr %m2, align 4
  %t22 = load i32, ptr %m2, align 4
  %t23 = icmp ne i32 %t22, 1
  br label %L6
L6:
  %t24 = phi i1 [ true, %L4 ], [ %t23, %L5 ]
  br i1 %t24, label %L7, label %L8
L7:
  %t25 = load i32, ptr %v31, align 4
  %t26 = or i32 %t25, 4
  store i32 %t26, ptr %v31, align 4
  br label %L8
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  %t27 = trunc i32 5 to i8
  %t28 = load i8, ptr %v36, align 1
  %t29 = and i8 %t28, -8
  %t30 = and i8 %t27, 7
  %t31 = shl i8 %t30, 0
  %t32 = or i8 %t29, %t31
  store i8 %t32, ptr %v36, align 1
  %t33 = sub nsw i32 0, 3
  %t34 = trunc i32 %t33 to i8
  %t35 = load i8, ptr %v36, align 1
  %t36 = and i8 %t35, -121
  %t37 = and i8 %t34, 15
  %t38 = shl i8 %t37, 3
  %t39 = or i8 %t36, %t38
  store i8 %t39, ptr %v36, align 1
  %t40 = load i8, ptr %v36, align 1
  %t41 = trunc i8 %t40 to i3
  %t42 = zext i3 %t41 to i32
  %t43 = sext i32 %t42 to i64
  store i64 %t43, ptr %m3, align 8
  store ptr %m3, ptr %v37, align 8
  %t44 = trunc i32 1 to i8
  %t45 = load i8, ptr %v36, align 1
  %t46 = and i8 %t45, -8
  %t47 = and i8 %t44, 7
  %t48 = shl i8 %t47, 0
  %t49 = or i8 %t46, %t48
  store i8 %t49, ptr %v36, align 1
  %t50 = load ptr, ptr %v37, align 8
  %t51 = load i64, ptr %t50, align 8
  %t52 = sext i32 5 to i64
  %t53 = icmp ne i64 %t51, %t52
  br i1 %t53, label %L10, label %L9
L9:
  %t54 = load i8, ptr %v36, align 1
  %t55 = lshr i8 %t54, 3
  %t56 = trunc i8 %t55 to i4
  %t57 = sext i4 %t56 to i32
  %t58 = sext i32 %t57 to i64
  store i64 %t58, ptr %m4, align 8
  %t59 = load i64, ptr %m4, align 8
  %t60 = sub nsw i32 0, 3
  %t61 = sext i32 %t60 to i64
  %t62 = icmp ne i64 %t59, %t61
  br label %L10
L10:
  %t63 = phi i1 [ true, %L8 ], [ %t62, %L9 ]
  br i1 %t63, label %L11, label %L12
L11:
  %t64 = load i32, ptr %v31, align 4
  %t65 = or i32 %t64, 8
  store i32 %t65, ptr %v31, align 4
  br label %L12
L12:
  store i32 3, ptr %v38, align 4
  store i32 7, ptr %v39, align 4
  %t66 = load i32, ptr %v38, align 4
  store i32 %t66, ptr %m5, align 4
  %t67 = load i32, ptr %m5, align 4
  %t68 = icmp ne i32 %t67, 3
  br i1 %t68, label %L14, label %L13
L13:
  %t69 = load i32, ptr %v39, align 4
  %t70 = icmp ne i32 %t69, 7
  br label %L14
L14:
  %t71 = phi i1 [ true, %L12 ], [ %t70, %L13 ]
  br i1 %t71, label %L15, label %L16
L15:
  %t72 = load i32, ptr %v31, align 4
  %t73 = or i32 %t72, 16
  store i32 %t73, ptr %v31, align 4
  br label %L16
L16:
  store i32 4, ptr %v40, align 4
  %t74 = icmp ne ptr %v40, %v40
  br i1 %t74, label %L17, label %L18
L17:
  %t75 = load i32, ptr %v31, align 4
  %t76 = or i32 %t75, 32
  store i32 %t76, ptr %v31, align 4
  br label %L18
L18:
  %t77 = call i32 @"??$read@AEBHN@@YAHN@Z"(double 0x400C000000000000)
  %t78 = icmp ne i32 %t77, 3
  br i1 %t78, label %L20, label %L19
L19:
  %t79 = call i32 @"??$read@$$QEA_JM@@YAHM@Z"(float 0x4023000000000000)
  %t80 = icmp ne i32 %t79, 9
  br label %L20
L20:
  %t81 = phi i1 [ true, %L18 ], [ %t80, %L19 ]
  br i1 %t81, label %L21, label %L22
L21:
  %t82 = load i32, ptr %v31, align 4
  %t83 = or i32 %t82, 64
  store i32 %t83, ptr %v31, align 4
  br label %L22
L22:
  %t84 = load ptr, ptr @"?from_float@@3AEBHEB", align 8
  %t85 = load i32, ptr %t84, align 4
  %t86 = icmp ne i32 %t85, 2
  br i1 %t86, label %L24, label %L23
L23:
  %t87 = load ptr, ptr @"?from_short@@3AEBHEB", align 8
  %t88 = load i32, ptr %t87, align 4
  %t89 = icmp ne i32 %t88, 4
  br label %L24
L24:
  %t90 = phi i1 [ true, %L22 ], [ %t89, %L23 ]
  br i1 %t90, label %L25, label %L26
L25:
  %t91 = load i32, ptr %v31, align 4
  %t92 = or i32 %t91, 128
  store i32 %t92, ptr %v31, align 4
  br label %L26
L26:
  %t93 = load i32, ptr %v31, align 4
  ret i32 %t93
}

define linkonce_odr dso_local i32 @"??$read@AEBHN@@YAHN@Z"(double %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca double, align 8
  %v29 = alloca ptr, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = fptosi double %t0 to i32
  store i32 %t1, ptr %m0, align 4
  store ptr %m0, ptr %v29, align 8
  store double 0.0, ptr %v26, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$read@AEBHN@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$read@$$QEA_JM@@YAHM@Z"(float %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v26 = alloca float, align 4
  %v29 = alloca ptr, align 8
  store float %a0, ptr %v26, align 4
  %t0 = load float, ptr %v26, align 4
  %t1 = fptosi float %t0 to i64
  store i64 %t1, ptr %m0, align 8
  store ptr %m0, ptr %v29, align 8
  store float 0.0, ptr %v26, align 4
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$read@$$QEA_JM@@YAHM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

