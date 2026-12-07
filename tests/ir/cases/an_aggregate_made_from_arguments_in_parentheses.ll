target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?area@@YAHURect@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v39, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v39, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 12
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %v39, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sub nsw i32 %t8, %t11
  %t13 = mul nsw i32 %t5, %t12
  ret i32 %t13
}

define dso_local i32 @"?run_packs@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v61 = alloca [24 x i8], align 1
  %v62 = alloca ptr, align 8
  %v63 = alloca [8 x i8], align 4
  %v64 = alloca [16 x i8], align 4
  store i32 6, ptr %m0, align 4
  %t0 = call ptr @"??$Emplace@UNamed@@AEAY01$$CBDH@@YAPEAUNamed@@PEAXAEAY01$$CBD$$QEAH@Z"(ptr %v61, ptr @.str.0, ptr %m0)
  store ptr %t0, ptr %v62, align 8
  %t1 = call i64 @"??$Make@UPair@@HJ@@YA?AUPair@@HJ@Z"(i32 3, i32 4)
  store i64 %t1, ptr %v63, align 4
  call void @"??$Make@URect@@JJJJ@@YA?AURect@@JJJJ@Z"(ptr sret([16 x i8]) align 4 %v64, i32 0, i32 0, i32 3, i32 3)
  %t2 = load ptr, ptr %v62, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v62, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = load double, ptr %t6, align 8
  %t8 = sitofp i32 2 to double
  %t9 = fmul double %t7, %t8
  %t10 = fptosi double %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t4, %t11
  %t13 = load i32, ptr %v63, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v63, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v64, i64 16, i1 false)
  %t20 = call i32 @"?area@@YAHURect@@@Z"(ptr %m1)
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca [2 x [16 x i8]], align 4
  %v69 = alloca [16 x i8], align 4
  %v70 = alloca [24 x i8], align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [12 x i8], align 4
  %v74 = alloca [16 x i8], align 1
  %v75 = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store i32 1, ptr %v66, align 4
  store i32 2, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %v69, align 4
  %t1 = getelementptr inbounds i8, ptr %v69, i64 4
  %t2 = load i32, ptr %v67, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v69, i64 8
  %t4 = load i32, ptr %v66, align 4
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v69, i64 12
  %t7 = load i32, ptr %v67, align 4
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  store i32 0, ptr %m0, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 2, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 3, ptr %t11, align 4
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %v68, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t14, ptr align 4 %m0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 24, i1 false)
  store ptr @.str.1, ptr %v70, align 8
  %t15 = getelementptr inbounds i8, ptr %v70, i64 8
  store i32 3, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v70, i64 16
  store double 0x4004000000000000, ptr %t16, align 8
  %t17 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 8 %t17, i8 0, i64 24, i1 false)
  store ptr @.str.2, ptr %t17, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  store i32 4, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %t17, i64 16
  store double 0x3FF0000000000000, ptr %t19, align 8
  store ptr %t17, ptr %v71, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 5, ptr %v72, align 4
  %t20 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 6, ptr %t20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  store i32 7, ptr %v73, align 4
  %t21 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 8, ptr %t21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 16, i1 false)
  store i32 1, ptr %v74, align 4
  %t22 = getelementptr inbounds i8, ptr %v74, i64 4
  store i32 1, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v74, i64 8
  store i32 2, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v74, i64 12
  store i32 2, ptr %t24, align 4
  store ptr %v74, ptr %v75, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v69, i64 16, i1 false)
  %t25 = call i32 @"?area@@YAHURect@@@Z"(ptr %m1)
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 16
  %t28 = getelementptr inbounds i8, ptr %v68, i64 %t27
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t28, i64 16, i1 false)
  %t29 = call i32 @"?area@@YAHURect@@@Z"(ptr %m2)
  %t30 = mul nsw i32 %t29, 100
  %t31 = add nsw i32 %t25, %t30
  %t32 = getelementptr inbounds i8, ptr %v70, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t31, %t34
  %t36 = getelementptr inbounds i8, ptr %v70, i64 16
  %t37 = load double, ptr %t36, align 8
  %t38 = sitofp i32 2 to double
  %t39 = fmul double %t37, %t38
  %t40 = fptosi double %t39 to i32
  %t41 = mul nsw i32 %t40, 10000
  %t42 = add nsw i32 %t35, %t41
  %t43 = load ptr, ptr %v71, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 %t45, 100000
  %t47 = add nsw i32 %t42, %t46
  %t48 = load i32, ptr %v72, align 4
  %t49 = add nsw i32 %t47, %t48
  %t50 = getelementptr inbounds i8, ptr %v72, i64 4
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t49, %t51
  %t53 = load i32, ptr %v73, align 4
  %t54 = add nsw i32 %t52, %t53
  %t55 = getelementptr inbounds i8, ptr %v73, i64 4
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t54, %t56
  %t58 = getelementptr inbounds i8, ptr %v73, i64 8
  %t59 = load i32, ptr %t58, align 4
  %t60 = add nsw i32 %t57, %t59
  %t61 = load ptr, ptr %v75, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t61, i64 16, i1 false)
  %t62 = call i32 @"?area@@YAHURect@@@Z"(ptr %m3)
  %t63 = add nsw i32 %t60, %t62
  store i32 %t63, ptr %v76, align 4
  %t64 = load ptr, ptr %v71, align 8
  %t65 = icmp ne ptr %t64, null
  br i1 %t65, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t64, i64 24)
  br label %L2
L2:
  %t66 = load i32, ptr %v76, align 4
  %t67 = call i32 @"?run_packs@@YAHXZ"()
  %t68 = srem i32 %t67, 1000
  %t69 = add nsw i32 %t66, %t68
  ret i32 %t69
}

define linkonce_odr dso_local ptr @"??$Emplace@UNamed@@AEAY01$$CBDH@@YAPEAUNamed@@PEAXAEAY01$$CBD$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v78, align 8
  store ptr %a2, ptr %v79, align 8
  %t0 = load ptr, ptr %v47, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 24, i1 false)
  %t1 = load ptr, ptr %v78, align 8
  %t2 = call ptr @"??$Fwd@AEAY01$$CBD@@YAAEAY01$$CBDAEAY01$$CBD@Z"(ptr %t1)
  store ptr %t2, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = load ptr, ptr %v79, align 8
  %t5 = call ptr @"??$Fwd@H@@YA$$QEAHAEAH@Z"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 16
  store double 0x4004000000000000, ptr %t7, align 8
  ret ptr %t0
}

$"??$Emplace@UNamed@@AEAY01$$CBDH@@YAPEAUNamed@@PEAXAEAY01$$CBD$$QEAH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Make@UPair@@HJ@@YA?AUPair@@HJ@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v79, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$Make@UPair@@HJ@@YA?AUPair@@HJ@Z" = comdat any

define linkonce_odr dso_local void @"??$Make@URect@@JJJJ@@YA?AURect@@JJJJ@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i32 %a2, ptr %v80, align 4
  store i32 %a3, ptr %v81, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v78, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v79, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = load i32, ptr %v80, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 12
  %t6 = load i32, ptr %v81, align 4
  store i32 %t6, ptr %t5, align 4
  ret void
}

$"??$Make@URect@@JJJJ@@YA?AURect@@JJJJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@AEAY01$$CBD@@YAAEAY01$$CBDAEAY01$$CBD@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  ret ptr %t0
}

$"??$Fwd@AEAY01$$CBD@@YAAEAY01$$CBDAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  ret ptr %t0
}

$"??$Fwd@H@@YA$$QEAHAEAH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"z\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

