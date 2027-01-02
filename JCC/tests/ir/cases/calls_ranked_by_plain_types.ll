target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?several@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 1
}

define dso_local i32 @"?several@@YAHD@Z"(i8 %a0) {
L0:
  %v40 = alloca i8, align 1
  store i8 %a0, ptr %v40, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$bit_fields@UChosen@@UPacked@@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 11
  %t2 = call i32 @"??$references@UF@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$lists@UF@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$names@UF@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?text@F@@SAHPEAD@Z"(ptr @.str.0)
  %t11 = add nsw i32 %t9, %t10
  store i32 1, ptr %m0, align 4
  %t12 = call i32 @"?element@F@@SAH$$QEAH@Z"(ptr %m0)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$bit_fields@UChosen@@UPacked@@H@@YAHXZ"() comdat {
L0:
  %v161 = alloca i32, align 4
  store i32 0, ptr %v161, align 4
  %t0 = load i32, ptr %v161, align 4
  %t1 = add nsw i32 %t0, 8
  store i32 %t1, ptr %v161, align 4
  %t2 = load i32, ptr %v161, align 4
  ret i32 %t2
}

$"??$bit_fields@UChosen@@UPacked@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$references@UF@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %v102 = alloca [16 x i8], align 8
  %v103 = alloca [16 x i8], align 8
  %v104 = alloca i32, align 4
  %v105 = alloca ptr, align 8
  %v106 = alloca [1 x i8], align 1
  %v107 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v102, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v102, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 1, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v102, align 1
  %t5 = getelementptr inbounds i8, ptr %v102, i64 8
  %t6 = sext i32 2 to i64
  %t7 = load i64, ptr %t5, align 1
  %t8 = and i64 %t7, -1099511627776
  %t9 = and i64 %t6, 1099511627775
  %t10 = shl i64 %t9, 0
  %t11 = or i64 %t8, %t10
  store i64 %t11, ptr %t5, align 1
  %t12 = getelementptr inbounds i8, ptr %v102, i64 13
  %t13 = sext i32 3 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 -5
  %t15 = load i64, ptr %t14, align 1
  %t16 = and i64 %t15, -1152920405095219201
  %t17 = and i64 %t13, 1048575
  %t18 = shl i64 %t17, 40
  %t19 = or i64 %t16, %t18
  store i64 %t19, ptr %t14, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v103, i8 0, i64 16, i1 false)
  %t20 = load i32, ptr %v103, align 1
  %t21 = and i32 %t20, -8
  %t22 = and i32 4, 7
  %t23 = shl i32 %t22, 0
  %t24 = or i32 %t21, %t23
  store i32 %t24, ptr %v103, align 1
  %t25 = getelementptr inbounds i8, ptr %v103, i64 8
  %t26 = sext i32 5 to i64
  %t27 = load i64, ptr %t25, align 1
  %t28 = and i64 %t27, -1099511627776
  %t29 = and i64 %t26, 1099511627775
  %t30 = shl i64 %t29, 0
  %t31 = or i64 %t28, %t30
  store i64 %t31, ptr %t25, align 1
  %t32 = getelementptr inbounds i8, ptr %v103, i64 13
  %t33 = sext i32 6 to i64
  %t34 = getelementptr inbounds i8, ptr %t32, i64 -5
  %t35 = load i64, ptr %t34, align 1
  %t36 = and i64 %t35, -1152920405095219201
  %t37 = and i64 %t33, 1048575
  %t38 = shl i64 %t37, 40
  %t39 = or i64 %t36, %t38
  store i64 %t39, ptr %t34, align 1
  store i32 3, ptr %v104, align 4
  store ptr %v104, ptr %v105, align 8
  store i32 1, ptr %v107, align 4
  %t40 = load i32, ptr %v107, align 4
  %t41 = mul nsw i32 %t40, 5
  store i32 %t41, ptr %v107, align 4
  %t42 = load i32, ptr %v107, align 4
  %t43 = mul nsw i32 %t42, 5
  %t44 = load i8, ptr %v103, align 1
  %t45 = trunc i8 %t44 to i3
  %t46 = zext i3 %t45 to i32
  %t47 = call i32 @"?bits@F@@SAHJ@Z"(i32 %t46)
  %t48 = add nsw i32 %t43, %t47
  store i32 %t48, ptr %v107, align 4
  %t49 = load i32, ptr %v107, align 4
  %t50 = mul nsw i32 %t49, 5
  %t51 = load ptr, ptr %v105, align 8
  %t52 = call ptr @"??0FromPtr@@QEAA@PEBX@Z"(ptr %m0, ptr %t51)
  %t53 = call i32 @"?made@F@@SAH$$QEAUFromPtr@@@Z"(ptr %m0)
  %t54 = add nsw i32 %t50, %t53
  store i32 %t54, ptr %v107, align 4
  %t55 = load i32, ptr %v107, align 4
  %t56 = mul nsw i32 %t55, 5
  %t57 = load i32, ptr %v104, align 4
  %t58 = call ptr @"??0FromInt@@QEAA@H@Z"(ptr %m1, i32 %t57)
  %t59 = call i32 @"?made@F@@SAH$$QEAUFromInt@@@Z"(ptr %m1)
  %t60 = add nsw i32 %t56, %t59
  store i32 %t60, ptr %v107, align 4
  %t61 = load i32, ptr %v107, align 4
  %t62 = mul nsw i32 %t61, 5
  %t63 = load ptr, ptr %v105, align 8
  %t64 = call ptr @"??0FromPtr@@QEAA@PEBX@Z"(ptr %m2, ptr %t63)
  %t65 = call i32 @"?made@F@@SAH$$QEAUFromPtr@@@Z"(ptr %m2)
  %t66 = add nsw i32 %t62, %t65
  store i32 %t66, ptr %v107, align 4
  %t67 = load i32, ptr %v107, align 4
  %t68 = mul nsw i32 %t67, 5
  store i32 %t68, ptr %v107, align 4
  %t69 = load i32, ptr %v107, align 4
  %t70 = mul nsw i32 %t69, 5
  store i32 %t70, ptr %v107, align 4
  %t71 = load i32, ptr %v107, align 4
  %t72 = mul nsw i32 %t71, 5
  store i32 %t72, ptr %v107, align 4
  %t73 = load i32, ptr %v107, align 4
  %t74 = mul nsw i32 %t73, 5
  store ptr %v104, ptr %m3, align 8
  %t75 = call i32 @"?below@F@@SAH$$QEAPEBH@Z"(ptr %m3)
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v107, align 4
  %t77 = load i32, ptr %v107, align 4
  ret i32 %t77
}

$"??$references@UF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$lists@UF@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v111 = alloca [16 x i8], align 8
  %v112 = alloca i32, align 4
  %v113 = alloca double, align 8
  %v114 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v111, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v111, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 1, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v111, align 1
  %t5 = getelementptr inbounds i8, ptr %v111, i64 8
  %t6 = sext i32 2 to i64
  %t7 = load i64, ptr %t5, align 1
  %t8 = and i64 %t7, -1099511627776
  %t9 = and i64 %t6, 1099511627775
  %t10 = shl i64 %t9, 0
  %t11 = or i64 %t8, %t10
  store i64 %t11, ptr %t5, align 1
  %t12 = getelementptr inbounds i8, ptr %v111, i64 13
  %t13 = sext i32 3 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 -5
  %t15 = load i64, ptr %t14, align 1
  %t16 = and i64 %t15, -1152920405095219201
  %t17 = and i64 %t13, 1048575
  %t18 = shl i64 %t17, 40
  %t19 = or i64 %t16, %t18
  store i64 %t19, ptr %t14, align 1
  store i32 3, ptr %v112, align 4
  %t20 = sitofp i32 2 to double
  store double %t20, ptr %v113, align 8
  store i32 1, ptr %v114, align 4
  %t21 = load i32, ptr %v114, align 4
  %t22 = mul nsw i32 %t21, 5
  %t23 = fptrunc double 0x3FF8000000000000 to float
  %t24 = call i32 @"?real@F@@SAHM@Z"(float %t23)
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v114, align 4
  %t26 = load i32, ptr %v114, align 4
  %t27 = mul nsw i32 %t26, 5
  store i32 %t27, ptr %v114, align 4
  %t28 = load i32, ptr %v114, align 4
  %t29 = mul nsw i32 %t28, 5
  store i32 %t29, ptr %v114, align 4
  %t30 = load i32, ptr %v114, align 4
  %t31 = mul nsw i32 %t30, 5
  store i32 %t31, ptr %v114, align 4
  %t32 = load i32, ptr %v114, align 4
  %t33 = mul nsw i32 %t32, 5
  %t34 = getelementptr inbounds i8, ptr %v111, i64 13
  %t35 = load i24, ptr %t34, align 1
  %t36 = trunc i24 %t35 to i20
  %t37 = zext i20 %t36 to i32
  %t38 = call i32 @"?narrow@F@@SAHH@Z"(i32 %t37)
  %t39 = add nsw i32 %t33, %t38
  store i32 %t39, ptr %v114, align 4
  %t40 = load i32, ptr %v114, align 4
  %t41 = mul nsw i32 %t40, 5
  %t42 = load i8, ptr %v111, align 1
  %t43 = trunc i8 %t42 to i3
  %t44 = zext i3 %t43 to i32
  %t45 = call i32 @"?narrow@F@@SAHH@Z"(i32 %t44)
  %t46 = add nsw i32 %t41, %t45
  store i32 %t46, ptr %v114, align 4
  %t47 = load i32, ptr %v114, align 4
  %t48 = mul nsw i32 %t47, 5
  store i32 %t48, ptr %v114, align 4
  %t49 = load i32, ptr %v114, align 4
  %t50 = mul nsw i32 %t49, 5
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t51 = load i32, ptr %v112, align 4
  store i32 %t51, ptr %m0, align 4
  %t52 = call i32 @"?refs@F@@SAH$$QEAUOther@@@Z"(ptr %m0)
  %t53 = add nsw i32 %t50, %t52
  store i32 %t53, ptr %v114, align 4
  %t54 = load i32, ptr %v114, align 4
  %t55 = mul nsw i32 %t54, 5
  store i32 0, ptr %m1, align 4
  %t56 = call i32 @"?element@F@@SAH$$QEAH@Z"(ptr %m1)
  %t57 = add nsw i32 %t55, %t56
  store i32 %t57, ptr %v114, align 4
  %t58 = load i32, ptr %v114, align 4
  %t59 = mul nsw i32 %t58, 5
  store i32 %t59, ptr %v114, align 4
  %t60 = load i32, ptr %v114, align 4
  %t61 = mul nsw i32 %t60, 5
  %t62 = load i32, ptr %v112, align 4
  %t63 = call i32 @"?deduced@F@@SAHH@Z"(i32 %t62)
  %t64 = add nsw i32 %t61, %t63
  store i32 %t64, ptr %v114, align 4
  %t65 = load i32, ptr %v114, align 4
  ret i32 %t65
}

$"??$lists@UF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@UF@@@@YAHXZ"() comdat {
L0:
  %v118 = alloca i32, align 4
  store i32 1, ptr %v118, align 4
  %t0 = load i32, ptr %v118, align 4
  %t1 = mul nsw i32 %t0, 5
  store i32 %t1, ptr %v118, align 4
  %t2 = load i32, ptr %v118, align 4
  %t3 = mul nsw i32 %t2, 5
  store i32 %t3, ptr %v118, align 4
  %t4 = load i32, ptr %v118, align 4
  %t5 = mul nsw i32 %t4, 5
  store i32 %t5, ptr %v118, align 4
  %t6 = load i32, ptr %v118, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = call i32 @"?function@F@@SAHA6AHH@Z@Z"(ptr @"?several@@YAHH@Z")
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v118, align 4
  %t10 = load i32, ptr %v118, align 4
  %t11 = mul nsw i32 %t10, 5
  store i32 %t11, ptr %v118, align 4
  %t12 = load i32, ptr %v118, align 4
  %t13 = mul nsw i32 %t12, 5
  store i32 %t13, ptr %v118, align 4
  %t14 = load i32, ptr %v118, align 4
  ret i32 %t14
}

$"??$names@UF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?text@F@@SAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  ret i32 1
}

$"?text@F@@SAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"?element@F@@SAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  ret i32 2
}

$"?element@F@@SAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?bits@F@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  ret i32 2
}

$"?bits@F@@SAHJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FromPtr@@QEAA@PEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FromPtr@@QEAA@PEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"?made@F@@SAH$$QEAUFromPtr@@@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  ret i32 1
}

$"?made@F@@SAH$$QEAUFromPtr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FromInt@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FromInt@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?made@F@@SAH$$QEAUFromInt@@@Z"(ptr %a0) comdat {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  ret i32 3
}

$"?made@F@@SAH$$QEAUFromInt@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?below@F@@SAH$$QEAPEBH@Z"(ptr %a0) comdat {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  ret i32 1
}

$"?below@F@@SAH$$QEAPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"?real@F@@SAHM@Z"(float %a0) comdat {
L0:
  %v59 = alloca float, align 4
  store float %a0, ptr %v59, align 4
  ret i32 1
}

$"?real@F@@SAHM@Z" = comdat any

define linkonce_odr dso_local i32 @"?narrow@F@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  ret i32 1
}

$"?narrow@F@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?refs@F@@SAH$$QEAUOther@@@Z"(ptr %a0) comdat {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  ret i32 2
}

$"?refs@F@@SAH$$QEAUOther@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?deduced@F@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  ret i32 2
}

$"?deduced@F@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?function@F@@SAHA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  ret i32 1
}

$"?function@F@@SAHA6AHH@Z@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

