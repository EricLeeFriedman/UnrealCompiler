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
  %t27 = load i32, ptr %v36, align 1
  %t28 = and i32 %t27, -8
  %t29 = and i32 5, 7
  %t30 = shl i32 %t29, 0
  %t31 = or i32 %t28, %t30
  store i32 %t31, ptr %v36, align 1
  %t32 = sub nsw i32 0, 3
  %t33 = load i32, ptr %v36, align 1
  %t34 = and i32 %t33, -121
  %t35 = and i32 %t32, 15
  %t36 = shl i32 %t35, 3
  %t37 = or i32 %t34, %t36
  store i32 %t37, ptr %v36, align 1
  %t38 = load i8, ptr %v36, align 1
  %t39 = trunc i8 %t38 to i3
  %t40 = zext i3 %t39 to i32
  %t41 = sext i32 %t40 to i64
  store i64 %t41, ptr %m3, align 8
  store ptr %m3, ptr %v37, align 8
  %t42 = load i32, ptr %v36, align 1
  %t43 = and i32 %t42, -8
  %t44 = and i32 1, 7
  %t45 = shl i32 %t44, 0
  %t46 = or i32 %t43, %t45
  store i32 %t46, ptr %v36, align 1
  %t47 = load ptr, ptr %v37, align 8
  %t48 = load i64, ptr %t47, align 8
  %t49 = sext i32 5 to i64
  %t50 = icmp ne i64 %t48, %t49
  br i1 %t50, label %L10, label %L9
L9:
  %t51 = load i8, ptr %v36, align 1
  %t52 = lshr i8 %t51, 3
  %t53 = trunc i8 %t52 to i4
  %t54 = sext i4 %t53 to i32
  %t55 = sext i32 %t54 to i64
  store i64 %t55, ptr %m4, align 8
  %t56 = load i64, ptr %m4, align 8
  %t57 = sub nsw i32 0, 3
  %t58 = sext i32 %t57 to i64
  %t59 = icmp ne i64 %t56, %t58
  br label %L10
L10:
  %t60 = phi i1 [ true, %L8 ], [ %t59, %L9 ]
  br i1 %t60, label %L11, label %L12
L11:
  %t61 = load i32, ptr %v31, align 4
  %t62 = or i32 %t61, 8
  store i32 %t62, ptr %v31, align 4
  br label %L12
L12:
  store i32 3, ptr %v38, align 4
  store i32 7, ptr %v39, align 4
  %t63 = load i32, ptr %v38, align 4
  store i32 %t63, ptr %m5, align 4
  %t64 = load i32, ptr %m5, align 4
  %t65 = icmp ne i32 %t64, 3
  br i1 %t65, label %L14, label %L13
L13:
  %t66 = load i32, ptr %v39, align 4
  %t67 = icmp ne i32 %t66, 7
  br label %L14
L14:
  %t68 = phi i1 [ true, %L12 ], [ %t67, %L13 ]
  br i1 %t68, label %L15, label %L16
L15:
  %t69 = load i32, ptr %v31, align 4
  %t70 = or i32 %t69, 16
  store i32 %t70, ptr %v31, align 4
  br label %L16
L16:
  store i32 4, ptr %v40, align 4
  %t71 = icmp ne ptr %v40, %v40
  br i1 %t71, label %L17, label %L18
L17:
  %t72 = load i32, ptr %v31, align 4
  %t73 = or i32 %t72, 32
  store i32 %t73, ptr %v31, align 4
  br label %L18
L18:
  %t74 = call i32 @"??$read@AEBHN@@YAHN@Z"(double 0x400C000000000000)
  %t75 = icmp ne i32 %t74, 3
  br i1 %t75, label %L20, label %L19
L19:
  %t76 = call i32 @"??$read@$$QEA_JM@@YAHM@Z"(float 0x4023000000000000)
  %t77 = icmp ne i32 %t76, 9
  br label %L20
L20:
  %t78 = phi i1 [ true, %L18 ], [ %t77, %L19 ]
  br i1 %t78, label %L21, label %L22
L21:
  %t79 = load i32, ptr %v31, align 4
  %t80 = or i32 %t79, 64
  store i32 %t80, ptr %v31, align 4
  br label %L22
L22:
  %t81 = load ptr, ptr @"?from_float@@3AEBHEB", align 8
  %t82 = load i32, ptr %t81, align 4
  %t83 = icmp ne i32 %t82, 2
  br i1 %t83, label %L24, label %L23
L23:
  %t84 = load ptr, ptr @"?from_short@@3AEBHEB", align 8
  %t85 = load i32, ptr %t84, align 4
  %t86 = icmp ne i32 %t85, 4
  br label %L24
L24:
  %t87 = phi i1 [ true, %L22 ], [ %t86, %L23 ]
  br i1 %t87, label %L25, label %L26
L25:
  %t88 = load i32, ptr %v31, align 4
  %t89 = or i32 %t88, 128
  store i32 %t89, ptr %v31, align 4
  br label %L26
L26:
  %t90 = load i32, ptr %v31, align 4
  ret i32 %t90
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

