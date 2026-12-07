target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %v93 = alloca i32, align 4
  %v94 = alloca i32, align 4
  %v95 = alloca double, align 8
  %v96 = alloca double, align 8
  %v97 = alloca [4 x i32], align 4
  %v98 = alloca [3 x double], align 8
  %v99 = alloca [8 x i8], align 4
  %v100 = alloca [16 x i8], align 8
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca [20 x i8], align 4
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [8 x i8], align 4
  %v106 = alloca [8 x i8], align 4
  store i32 3, ptr %v93, align 4
  store i32 4, ptr %v94, align 4
  call void @"??$swap_them@H@@YAXAEAH0@Z"(ptr %v93, ptr %v94)
  store double 0x3FF8000000000000, ptr %v95, align 8
  store double 0x4004000000000000, ptr %v96, align 8
  call void @"??$swap_them@N@@YAXAEAN0@Z"(ptr %v95, ptr %v96)
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 16, i1 false)
  store i32 5, ptr %v97, align 4
  %t0 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v97, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v97, i64 12
  store i32 7, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v98, i8 0, i64 24, i1 false)
  store double 0x3FE0000000000000, ptr %v98, align 8
  %t3 = getelementptr inbounds i8, ptr %v98, i64 8
  store double 0x4011000000000000, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v98, i64 16
  store double 0x3FF0000000000000, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v99, i8 0, i64 8, i1 false)
  store i32 10, ptr %v99, align 4
  %t5 = getelementptr inbounds i8, ptr %v99, i64 4
  store i32 20, ptr %t5, align 4
  call void @"?set@?$Pair@N@@QEAAXNN@Z"(ptr %v100, double 0x3FF4000000000000, double 0x4004000000000000)
  call void @"?swapped@?$Pair@H@@QEBA?AU1@XZ"(ptr %v99, ptr sret([8 x i8]) align 4 %v101)
  %t6 = call ptr @"??0?$Buffer@H$03@@QEAA@XZ"(ptr %v102)
  call void @"?push@?$Buffer@H$03@@QEAAXH@Z"(ptr %v102, i32 7)
  call void @"?push@?$Buffer@H$03@@QEAAXH@Z"(ptr %v102, i32 8)
  %t7 = call ptr @"??0?$Buffer@F$01@@QEAA@XZ"(ptr %v103)
  %t8 = trunc i32 300 to i16
  call void @"?push@?$Buffer@F$01@@QEAAXF@Z"(ptr %v103, i16 %t8)
  %t9 = call ptr @"??0?$Wrap@H@@QEAA@H@Z"(ptr %v104, i32 41)
  call void @llvm.memset.p0.i64(ptr align 4 %v105, i8 0, i64 8, i1 false)
  store i32 1, ptr %v105, align 4
  %t10 = getelementptr inbounds i8, ptr %v105, i64 4
  store i32 2, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v106, i8 0, i64 8, i1 false)
  store i32 3, ptr %v106, align 4
  %t11 = getelementptr inbounds i8, ptr %v106, i64 4
  store i32 4, ptr %t11, align 4
  call void @"??$swap_them@UP2@@@@YAXAEAUP2@@0@Z"(ptr %v105, ptr %v106)
  %t12 = call i32 @"??$twice@H@@YAHH@Z"(i32 21)
  %t13 = call double @"??$twice@N@@YANN@Z"(double 0x3FF4000000000000)
  %t14 = fptosi double %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$pick@HN@@YAH_NHN@Z"(i1 zeroext true, i32 5, double 0x4004000000000000)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call double @"??$pick@NH@@YAN_NNH@Z"(i1 zeroext false, double 0x3FF0000000000000, i32 7)
  %t19 = fptosi double %t18 to i32
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v93, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr %v94, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load double, ptr %v95, align 8
  %t27 = fptosi double %t26 to i32
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"??$times@$05@@YAHH@Z"(i32 7)
  %t30 = add nsw i32 %t28, %t29
  %t31 = call i32 @"??$largest@H@@YAHPEBHH@Z"(ptr %v97, i32 4)
  %t32 = add nsw i32 %t30, %t31
  %t33 = call double @"??$largest@N@@YANPEBNH@Z"(ptr %v98, i32 3)
  %t34 = sitofp i32 4 to double
  %t35 = fmul double %t33, %t34
  %t36 = fptosi double %t35 to i32
  %t37 = add nsw i32 %t32, %t36
  %t38 = call i32 @"?sum@?$Pair@H@@QEBAHXZ"(ptr %v99)
  %t39 = add nsw i32 %t37, %t38
  %t40 = call double @"?sum@?$Pair@N@@QEBANXZ"(ptr %v100)
  %t41 = sitofp i32 4 to double
  %t42 = fmul double %t40, %t41
  %t43 = fptosi double %t42 to i32
  %t44 = add nsw i32 %t39, %t43
  %t45 = call i32 @"??$as@H@?$Pair@N@@QEBAHXZ"(ptr %v100)
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"?count@?$Pair@D@@SAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  %t49 = load i32, ptr %v101, align 4
  %t50 = add nsw i32 %t48, %t49
  %t51 = call i32 @"?total@?$Buffer@H$03@@QEBAHXZ"(ptr %v102)
  %t52 = add nsw i32 %t50, %t51
  %t53 = call i32 @"?room@?$Buffer@H$03@@QEBAHXZ"(ptr %v102)
  %t54 = add nsw i32 %t52, %t53
  %t55 = call i16 @"?total@?$Buffer@F$01@@QEBAFXZ"(ptr %v103)
  %t56 = sext i16 %t55 to i32
  %t57 = add nsw i32 %t54, %t56
  %t58 = call i32 @"?room@?$Buffer@F$01@@QEBAHXZ"(ptr %v103)
  %t59 = add nsw i32 %t57, %t58
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v104, i64 4, i1 false)
  %t60 = load i32, ptr %m0, align 4
  %t61 = call i32 @"??$unwrap@H@@YAHU?$Wrap@H@@@Z"(i32 %t60)
  %t62 = add nsw i32 %t59, %t61
  %t63 = sext i32 1 to i64
  %t64 = call ptr @"??0?$Wrap@_J@@QEAA@_J@Z"(ptr %m1, i64 %t63)
  %t65 = load i64, ptr %m1, align 8
  %t66 = call i64 @"??$unwrap@_J@@YA_JU?$Wrap@_J@@@Z"(i64 %t65)
  %t67 = sext i32 %t62 to i64
  %t68 = add nsw i64 %t67, %t66
  %t69 = call zeroext i1 @"??$?MH@@YA_NAEBU?$Pair@H@@0@Z"(ptr %v99, ptr %v101)
  %t70 = zext i1 %t69 to i64
  %t71 = add nsw i64 %t68, %t70
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 50, ptr %m2, align 4
  %t72 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 60, ptr %t72, align 4
  %t73 = call zeroext i1 @"??$?MH@@YA_NAEBU?$Pair@H@@0@Z"(ptr %v101, ptr %m2)
  %t74 = zext i1 %t73 to i64
  %t75 = add nsw i64 %t71, %t74
  %t76 = load i32, ptr %v105, align 4
  %t77 = mul nsw i32 %t76, 100
  %t78 = sext i32 %t77 to i64
  %t79 = add nsw i64 %t75, %t78
  %t80 = getelementptr inbounds i8, ptr %v106, i64 4
  %t81 = load i32, ptr %t80, align 4
  %t82 = sext i32 %t81 to i64
  %t83 = add nsw i64 %t79, %t82
  %t84 = trunc i64 %t83 to i32
  ret i32 %t84
}

define linkonce_odr dso_local void @"??$swap_them@H@@YAXAEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v27, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v23, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v27, align 4
  %t6 = load ptr, ptr %v24, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$swap_them@H@@YAXAEAH0@Z" = comdat any

define linkonce_odr dso_local void @"??$swap_them@N@@YAXAEAN0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v27 = alloca double, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v27, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = load ptr, ptr %v23, align 8
  store double %t3, ptr %t4, align 8
  %t5 = load double, ptr %v27, align 8
  %t6 = load ptr, ptr %v24, align 8
  store double %t5, ptr %t6, align 8
  ret void
}

$"??$swap_them@N@@YAXAEAN0@Z" = comdat any

define linkonce_odr dso_local void @"?set@?$Pair@N@@QEAAXNN@Z"(ptr %this, double %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca double, align 8
  %v47 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v46, align 8
  store double %a1, ptr %v47, align 8
  %t0 = load double, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store double %t0, ptr %t1, align 8
  %t2 = load double, ptr %v47, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store double %t2, ptr %t4, align 8
  ret void
}

$"?set@?$Pair@N@@QEAAXNN@Z" = comdat any

define linkonce_odr dso_local void @"?swapped@?$Pair@H@@QEBA?AU1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v56, align 4
  %t3 = getelementptr inbounds i8, ptr %v56, i64 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v56, i64 8, i1 false)
  ret void
}

$"?swapped@?$Pair@H@@QEBA?AU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Buffer@H$03@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Buffer@H$03@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@?$Buffer@H$03@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  store i32 %t0, ptr %t8, align 4
  ret void
}

$"?push@?$Buffer@H$03@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Buffer@F$01@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Buffer@F$01@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@?$Buffer@F$01@@QEAAXF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v65, align 2
  %t0 = load i16, ptr %v65, align 2
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  store i16 %t0, ptr %t8, align 2
  ret void
}

$"?push@?$Buffer@F$01@@QEAAXF@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Wrap@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v76, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Wrap@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$swap_them@UP2@@@@YAXAEAUP2@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t1, i64 8, i1 false)
  %t3 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v27, i64 8, i1 false)
  ret void
}

$"??$swap_them@UP2@@@@YAXAEAUP2@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$twice@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local double @"??$twice@N@@YANN@Z"(double %a0) comdat {
L0:
  %v12 = alloca double, align 8
  store double %a0, ptr %v12, align 8
  %t0 = load double, ptr %v12, align 8
  %t1 = load double, ptr %v12, align 8
  %t2 = fadd double %t0, %t1
  ret double %t2
}

$"??$twice@N@@YANN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@HN@@YAH_NHN@Z"(i1 zeroext %a0, i32 %a1, double %a2) comdat {
L0:
  %v17 = alloca i8, align 1
  %v18 = alloca i32, align 4
  %v19 = alloca double, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v17, align 1
  store i32 %a1, ptr %v18, align 4
  store double %a2, ptr %v19, align 8
  %t1 = load i8, ptr %v17, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v18, align 4
  br label %L3
L2:
  %t4 = load double, ptr %v19, align 8
  %t5 = fptosi double %t4 to i32
  br label %L3
L3:
  %t6 = phi i32 [ %t3, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

$"??$pick@HN@@YAH_NHN@Z" = comdat any

define linkonce_odr dso_local double @"??$pick@NH@@YAN_NNH@Z"(i1 zeroext %a0, double %a1, i32 %a2) comdat {
L0:
  %v17 = alloca i8, align 1
  %v18 = alloca double, align 8
  %v19 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v17, align 1
  store double %a1, ptr %v18, align 8
  store i32 %a2, ptr %v19, align 4
  %t1 = load i8, ptr %v17, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load double, ptr %v18, align 8
  br label %L3
L2:
  %t4 = load i32, ptr %v19, align 4
  %t5 = sitofp i32 %t4 to double
  br label %L3
L3:
  %t6 = phi double [ %t3, %L1 ], [ %t5, %L2 ]
  ret double %t6
}

$"??$pick@NH@@YAN_NNH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$times@$05@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 6
  ret i32 %t1
}

$"??$times@$05@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$largest@H@@YAHPEBHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v37, align 4
  store i32 1, ptr %v38, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v38, align 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = icmp slt i32 %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load i32, ptr %v37, align 4
  %t9 = load ptr, ptr %v33, align 8
  %t10 = load i32, ptr %v38, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp slt i32 %t8, %t14
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v33, align 8
  %t17 = load i32, ptr %v38, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  store i32 %t21, ptr %v37, align 4
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v38, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v38, align 4
  br label %L1
L4:
  %t24 = load i32, ptr %v37, align 4
  ret i32 %t24
}

$"??$largest@H@@YAHPEBHH@Z" = comdat any

define linkonce_odr dso_local double @"??$largest@N@@YANPEBNH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v37 = alloca double, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  store double %t4, ptr %v37, align 8
  store i32 1, ptr %v38, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v38, align 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = icmp slt i32 %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load double, ptr %v37, align 8
  %t9 = load ptr, ptr %v33, align 8
  %t10 = load i32, ptr %v38, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load double, ptr %t13, align 8
  %t15 = fcmp olt double %t8, %t14
  br i1 %t15, label %L5, label %L6
L5:
  %t16 = load ptr, ptr %v33, align 8
  %t17 = load i32, ptr %v38, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  %t21 = load double, ptr %t20, align 8
  store double %t21, ptr %v37, align 8
  br label %L6
L6:
  br label %L3
L3:
  %t22 = load i32, ptr %v38, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v38, align 4
  br label %L1
L4:
  %t24 = load double, ptr %v37, align 8
  ret double %t24
}

$"??$largest@N@@YANPEBNH@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Pair@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@?$Pair@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local double @"?sum@?$Pair@N@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fadd double %t1, %t4
  ret double %t5
}

$"?sum@?$Pair@N@@QEBANXZ" = comdat any

define linkonce_odr dso_local i32 @"??$as@H@?$Pair@N@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"??$as@H@?$Pair@N@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?count@?$Pair@D@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?count@?$Pair@D@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?total@?$Buffer@H$03@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v69, align 4
  store i32 0, ptr %v70, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v70, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v70, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr %v69, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v69, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v70, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v70, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v69, align 4
  ret i32 %t15
}

$"?total@?$Buffer@H$03@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?room@?$Buffer@H$03@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 4, %t2
  ret i32 %t3
}

$"?room@?$Buffer@H$03@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i16 @"?total@?$Buffer@F$01@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i16, align 2
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i16 0, ptr %v69, align 2
  store i32 0, ptr %v70, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v70, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v70, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 2
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i16, ptr %t9, align 2
  %t11 = load i16, ptr %v69, align 2
  %t12 = sext i16 %t11 to i32
  %t13 = sext i16 %t10 to i32
  %t14 = add nsw i32 %t12, %t13
  %t15 = trunc i32 %t14 to i16
  store i16 %t15, ptr %v69, align 2
  br label %L3
L3:
  %t16 = load i32, ptr %v70, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v70, align 4
  br label %L1
L4:
  %t18 = load i16, ptr %v69, align 2
  ret i16 %t18
}

$"?total@?$Buffer@F$01@@QEBAFXZ" = comdat any

define linkonce_odr dso_local i32 @"?room@?$Buffer@F$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 2, %t2
  ret i32 %t3
}

$"?room@?$Buffer@F$01@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$unwrap@H@@YAHU?$Wrap@H@@@Z"(i32 %a0) comdat {
L0:
  %v80 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v80, align 4
  %t0 = call i32 @"?get@?$Wrap@H@@QEBAHXZ"(ptr %v80)
  ret i32 %t0
}

$"??$unwrap@H@@YAHU?$Wrap@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Wrap@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v76, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Wrap@_J@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local i64 @"??$unwrap@_J@@YA_JU?$Wrap@_J@@@Z"(i64 %a0) comdat {
L0:
  %v80 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v80, align 8
  %t0 = call i64 @"?get@?$Wrap@_J@@QEBA_JXZ"(ptr %v80)
  ret i64 %t0
}

$"??$unwrap@_J@@YA_JU?$Wrap@_J@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?MH@@YA_NAEBU?$Pair@H@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  store ptr %a1, ptr %v85, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = call i32 @"?sum@?$Pair@H@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v85, align 8
  %t3 = call i32 @"?sum@?$Pair@H@@QEBAHXZ"(ptr %t2)
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??$?MH@@YA_NAEBU?$Pair@H@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Wrap@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Wrap@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?get@?$Wrap@_J@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?get@?$Wrap@_J@@QEBA_JXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

