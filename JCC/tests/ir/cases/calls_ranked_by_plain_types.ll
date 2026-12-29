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
  %t0 = trunc i32 1 to i8
  %t1 = load i8, ptr %v102, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v102, align 1
  %t6 = getelementptr inbounds i8, ptr %v102, i64 8
  %t7 = sext i32 2 to i64
  %t8 = trunc i64 %t7 to i40
  %t9 = load i40, ptr %t6, align 1
  %t10 = and i40 %t9, -1099511627776
  %t11 = and i40 %t8, 1099511627775
  %t12 = shl i40 %t11, 0
  %t13 = or i40 %t10, %t12
  store i40 %t13, ptr %t6, align 1
  %t14 = getelementptr inbounds i8, ptr %v102, i64 13
  %t15 = sext i32 3 to i64
  %t16 = trunc i64 %t15 to i24
  %t17 = load i24, ptr %t14, align 1
  %t18 = and i24 %t17, -1048576
  %t19 = and i24 %t16, 1048575
  %t20 = shl i24 %t19, 0
  %t21 = or i24 %t18, %t20
  store i24 %t21, ptr %t14, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v103, i8 0, i64 16, i1 false)
  %t22 = trunc i32 4 to i8
  %t23 = load i8, ptr %v103, align 1
  %t24 = and i8 %t23, -8
  %t25 = and i8 %t22, 7
  %t26 = shl i8 %t25, 0
  %t27 = or i8 %t24, %t26
  store i8 %t27, ptr %v103, align 1
  %t28 = getelementptr inbounds i8, ptr %v103, i64 8
  %t29 = sext i32 5 to i64
  %t30 = trunc i64 %t29 to i40
  %t31 = load i40, ptr %t28, align 1
  %t32 = and i40 %t31, -1099511627776
  %t33 = and i40 %t30, 1099511627775
  %t34 = shl i40 %t33, 0
  %t35 = or i40 %t32, %t34
  store i40 %t35, ptr %t28, align 1
  %t36 = getelementptr inbounds i8, ptr %v103, i64 13
  %t37 = sext i32 6 to i64
  %t38 = trunc i64 %t37 to i24
  %t39 = load i24, ptr %t36, align 1
  %t40 = and i24 %t39, -1048576
  %t41 = and i24 %t38, 1048575
  %t42 = shl i24 %t41, 0
  %t43 = or i24 %t40, %t42
  store i24 %t43, ptr %t36, align 1
  store i32 3, ptr %v104, align 4
  store ptr %v104, ptr %v105, align 8
  store i32 1, ptr %v107, align 4
  %t44 = load i32, ptr %v107, align 4
  %t45 = mul nsw i32 %t44, 5
  store i32 %t45, ptr %v107, align 4
  %t46 = load i32, ptr %v107, align 4
  %t47 = mul nsw i32 %t46, 5
  %t48 = load i8, ptr %v103, align 1
  %t49 = trunc i8 %t48 to i3
  %t50 = zext i3 %t49 to i32
  %t51 = call i32 @"?bits@F@@SAHJ@Z"(i32 %t50)
  %t52 = add nsw i32 %t47, %t51
  store i32 %t52, ptr %v107, align 4
  %t53 = load i32, ptr %v107, align 4
  %t54 = mul nsw i32 %t53, 5
  %t55 = load ptr, ptr %v105, align 8
  %t56 = call ptr @"??0FromPtr@@QEAA@PEBX@Z"(ptr %m0, ptr %t55)
  %t57 = call i32 @"?made@F@@SAH$$QEAUFromPtr@@@Z"(ptr %m0)
  %t58 = add nsw i32 %t54, %t57
  store i32 %t58, ptr %v107, align 4
  %t59 = load i32, ptr %v107, align 4
  %t60 = mul nsw i32 %t59, 5
  %t61 = load i32, ptr %v104, align 4
  %t62 = call ptr @"??0FromInt@@QEAA@H@Z"(ptr %m1, i32 %t61)
  %t63 = call i32 @"?made@F@@SAH$$QEAUFromInt@@@Z"(ptr %m1)
  %t64 = add nsw i32 %t60, %t63
  store i32 %t64, ptr %v107, align 4
  %t65 = load i32, ptr %v107, align 4
  %t66 = mul nsw i32 %t65, 5
  %t67 = load ptr, ptr %v105, align 8
  %t68 = call ptr @"??0FromPtr@@QEAA@PEBX@Z"(ptr %m2, ptr %t67)
  %t69 = call i32 @"?made@F@@SAH$$QEAUFromPtr@@@Z"(ptr %m2)
  %t70 = add nsw i32 %t66, %t69
  store i32 %t70, ptr %v107, align 4
  %t71 = load i32, ptr %v107, align 4
  %t72 = mul nsw i32 %t71, 5
  store i32 %t72, ptr %v107, align 4
  %t73 = load i32, ptr %v107, align 4
  %t74 = mul nsw i32 %t73, 5
  store i32 %t74, ptr %v107, align 4
  %t75 = load i32, ptr %v107, align 4
  %t76 = mul nsw i32 %t75, 5
  store i32 %t76, ptr %v107, align 4
  %t77 = load i32, ptr %v107, align 4
  %t78 = mul nsw i32 %t77, 5
  store ptr %v104, ptr %m3, align 8
  %t79 = call i32 @"?below@F@@SAH$$QEAPEBH@Z"(ptr %m3)
  %t80 = add nsw i32 %t78, %t79
  store i32 %t80, ptr %v107, align 4
  %t81 = load i32, ptr %v107, align 4
  ret i32 %t81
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
  %t0 = trunc i32 1 to i8
  %t1 = load i8, ptr %v111, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v111, align 1
  %t6 = getelementptr inbounds i8, ptr %v111, i64 8
  %t7 = sext i32 2 to i64
  %t8 = trunc i64 %t7 to i40
  %t9 = load i40, ptr %t6, align 1
  %t10 = and i40 %t9, -1099511627776
  %t11 = and i40 %t8, 1099511627775
  %t12 = shl i40 %t11, 0
  %t13 = or i40 %t10, %t12
  store i40 %t13, ptr %t6, align 1
  %t14 = getelementptr inbounds i8, ptr %v111, i64 13
  %t15 = sext i32 3 to i64
  %t16 = trunc i64 %t15 to i24
  %t17 = load i24, ptr %t14, align 1
  %t18 = and i24 %t17, -1048576
  %t19 = and i24 %t16, 1048575
  %t20 = shl i24 %t19, 0
  %t21 = or i24 %t18, %t20
  store i24 %t21, ptr %t14, align 1
  store i32 3, ptr %v112, align 4
  %t22 = sitofp i32 2 to double
  store double %t22, ptr %v113, align 8
  store i32 1, ptr %v114, align 4
  %t23 = load i32, ptr %v114, align 4
  %t24 = mul nsw i32 %t23, 5
  %t25 = fptrunc double 0x3FF8000000000000 to float
  %t26 = call i32 @"?real@F@@SAHM@Z"(float %t25)
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v114, align 4
  %t28 = load i32, ptr %v114, align 4
  %t29 = mul nsw i32 %t28, 5
  store i32 %t29, ptr %v114, align 4
  %t30 = load i32, ptr %v114, align 4
  %t31 = mul nsw i32 %t30, 5
  store i32 %t31, ptr %v114, align 4
  %t32 = load i32, ptr %v114, align 4
  %t33 = mul nsw i32 %t32, 5
  store i32 %t33, ptr %v114, align 4
  %t34 = load i32, ptr %v114, align 4
  %t35 = mul nsw i32 %t34, 5
  %t36 = getelementptr inbounds i8, ptr %v111, i64 13
  %t37 = load i24, ptr %t36, align 1
  %t38 = trunc i24 %t37 to i20
  %t39 = zext i20 %t38 to i32
  %t40 = call i32 @"?narrow@F@@SAHH@Z"(i32 %t39)
  %t41 = add nsw i32 %t35, %t40
  store i32 %t41, ptr %v114, align 4
  %t42 = load i32, ptr %v114, align 4
  %t43 = mul nsw i32 %t42, 5
  %t44 = load i8, ptr %v111, align 1
  %t45 = trunc i8 %t44 to i3
  %t46 = zext i3 %t45 to i32
  %t47 = call i32 @"?narrow@F@@SAHH@Z"(i32 %t46)
  %t48 = add nsw i32 %t43, %t47
  store i32 %t48, ptr %v114, align 4
  %t49 = load i32, ptr %v114, align 4
  %t50 = mul nsw i32 %t49, 5
  store i32 %t50, ptr %v114, align 4
  %t51 = load i32, ptr %v114, align 4
  %t52 = mul nsw i32 %t51, 5
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t53 = load i32, ptr %v112, align 4
  store i32 %t53, ptr %m0, align 4
  %t54 = call i32 @"?refs@F@@SAH$$QEAUOther@@@Z"(ptr %m0)
  %t55 = add nsw i32 %t52, %t54
  store i32 %t55, ptr %v114, align 4
  %t56 = load i32, ptr %v114, align 4
  %t57 = mul nsw i32 %t56, 5
  store i32 0, ptr %m1, align 4
  %t58 = call i32 @"?element@F@@SAH$$QEAH@Z"(ptr %m1)
  %t59 = add nsw i32 %t57, %t58
  store i32 %t59, ptr %v114, align 4
  %t60 = load i32, ptr %v114, align 4
  %t61 = mul nsw i32 %t60, 5
  store i32 %t61, ptr %v114, align 4
  %t62 = load i32, ptr %v114, align 4
  %t63 = mul nsw i32 %t62, 5
  %t64 = load i32, ptr %v112, align 4
  %t65 = call i32 @"?deduced@F@@SAHH@Z"(i32 %t64)
  %t66 = add nsw i32 %t63, %t65
  store i32 %t66, ptr %v114, align 4
  %t67 = load i32, ptr %v114, align 4
  ret i32 %t67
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

