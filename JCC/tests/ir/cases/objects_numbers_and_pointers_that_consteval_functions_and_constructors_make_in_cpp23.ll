target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?total@@3IA" = comdat any

@"?total@@3IA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"?glob@n0@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?take@n0@@YAHUS@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %a0, ptr %v64, align 8
  store i32 %a1, ptr %v65, align 4
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v65, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %m2 = alloca [40 x i8], align 8
  %m3 = alloca [40 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v72 = alloca [40 x i8], align 8
  %v73 = alloca [40 x i8], align 8
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca ptr, align 8
  %v76 = alloca [2 x [40 x i8]], align 8
  %v78 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v72, ptr align 8 @.const.0, i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v72, i64 24
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v72, i64 24
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v72, i64 24
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v72, i64 16
  %t16 = load double, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %v72, i64 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = load i32, ptr %v72, align 4
  call void @"??$say@HDNHHH@@YAXPEBDHDNHHH@Z"(ptr @.str.1, i32 %t22, i8 %t21, double %t16, i32 %t14, i32 %t9, i32 %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 @.const.1, i64 40, i1 false)
  %t23 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 @.const.2, i64 40, i1 false)
  %t24 = call i32 @"?take@n0@@YAHUS@1@H@Z"(ptr %m1, i32 %t23)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t24)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 @.const.3, i64 40, i1 false)
  %t25 = getelementptr inbounds i8, ptr %m2, i64 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = sext i32 1 to i64
  %t28 = getelementptr inbounds i8, ptr %t26, i64 %t27
  %t29 = load i8, ptr %t28, align 1
  call void @"??$say@D@@YAXPEBDD@Z"(ptr @.str.3, i8 %t29)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 @.const.4, i64 40, i1 false)
  call void @"??$id@US@n0@@@n0@@YA?AUS@0@U10@@Z"(ptr sret([40 x i8]) align 8 %v73, ptr %m3)
  %t30 = load i32, ptr %v73, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t30)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 @.const.5, i64 8, i1 false)
  %t31 = load ptr, ptr %m4, align 8
  %t32 = sext i32 0 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  call void @"??$say@NMD@@YAXPEBDNMD@Z"(ptr @.str.3, double 0x40AF440000000000, float 0x4074F00000000000, i8 %t34)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v74, ptr align 4 @.const.6, i64 4, i1 false)
  %t35 = load i32, ptr %v74, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t35)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 @.const.7, i64 4, i1 false)
  %t36 = load i32, ptr %m5, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t36)
  call void @"??1D@n0@@QEAA@XZ"(ptr %m5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 @.const.8, i64 4, i1 false)
  store ptr %m6, ptr %v75, align 8
  %t37 = load ptr, ptr %v75, align 8
  %t38 = load i32, ptr %t37, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t38)
  %t39 = call i32 @"?w@@YAHH@Z"(i32 1)
  %t40 = call ptr @"?nul@n0@@YAPEAHH@Z"(i32 %t39)
  %t41 = icmp eq ptr %t40, null
  %t42 = zext i8 4 to i32
  call void @"??$say@H_N_J_N@@YAXPEBDH_N_J1@Z"(ptr @.str.5, i32 %t42, i1 zeroext false, i64 10010000000000, i1 zeroext %t41)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 @.const.9, i64 8, i1 false)
  %t43 = load ptr, ptr %m8, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %t43, align 4
  %t46 = load i32, ptr @"?glob@n0@@3HA", align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t46)
  %t47 = sext i32 0 to i64
  %t48 = getelementptr inbounds i8, ptr %v72, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t49)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 @.const.10, i64 8, i1 false)
  %t50 = load ptr, ptr %m9, align 8
  %t51 = icmp ne ptr %t50, null
  call void @"??$say@_N@@YAXPEBD_N@Z"(ptr @.str.3, i1 zeroext %t51)
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 80, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v76, ptr align 8 @.const.11, i64 40, i1 false)
  %t52 = getelementptr inbounds i8, ptr %v76, i64 40
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t52, ptr align 8 @.const.12, i64 40, i1 false)
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 40
  %t55 = getelementptr inbounds i8, ptr %v76, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 40
  %t59 = getelementptr inbounds i8, ptr %v76, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.6, i32 %t60, i32 %t56)
  %t61 = load i32, ptr @"static.77.0", align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t61)
  %t62 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t62, ptr align 4 @.const.14, i64 4, i1 false)
  store ptr %t62, ptr %v78, align 8
  %t63 = load ptr, ptr %v78, align 8
  %t64 = load i32, ptr %t63, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t64)
  %t65 = load ptr, ptr %v78, align 8
  %t66 = icmp ne ptr %t65, null
  br i1 %t66, label %L1, label %L2
L1:
  call void @"??1D@n0@@QEAA@XZ"(ptr %t65)
  call void @"??3@YAXPEAX_K@Z"(ptr %t65, i64 4)
  br label %L2
L2:
  %t67 = load i32, ptr @"?total@@3IA", align 4
  %t68 = and i32 %t67, 2147483647
  call void @"??1D@n0@@QEAA@XZ"(ptr %m6)
  call void @"??1D@n0@@QEAA@XZ"(ptr %v74)
  ret i32 %t68
}

define dso_local i32 @"?show@n1@@YAHUF@1@@Z"(ptr %a0) {
L0:
  %v119 = alloca ptr, align 8
  store ptr %a0, ptr %v119, align 8
  %t0 = load ptr, ptr %v119, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v119, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  call void @"??$say@DH@@YAXPEBDDH@Z"(ptr @.str.3, i8 %t7, i32 %t2)
  ret i32 0
}

define dso_local i32 @"?by@n1@@YAHAEBUB@1@U21@@Z"(ptr %a0, i64 %a1) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v121, align 8
  store i64 %a1, ptr %v122, align 4
  %t0 = load ptr, ptr %v121, align 8
  %t1 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %t0)
  %t2 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %v122)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %v126 = alloca [8 x i8], align 4
  %v127 = alloca [16 x i8], align 4
  %v128 = alloca ptr, align 8
  %v129 = alloca [2 x [8 x i8]], align 4
  %v130 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr @"static.125.1073741825", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, @"static.125.1073741825"
  %t3 = load i32, ptr @"static.125.1073741825", align 4
  call void @"??$say@H_N@@YAXPEBDH_N@Z"(ptr @.str.6, i32 %t3, i1 zeroext %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @.const.16, i64 8, i1 false)
  %t4 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @.const.17, i64 8, i1 false)
  %t5 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %m1)
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.6, i32 %t5, i32 %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v126, ptr align 4 @.const.18, i64 8, i1 false)
  %t6 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %v126)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @.const.19, i64 8, i1 false)
  %t7 = load i64, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 @.const.20, i64 8, i1 false)
  %t8 = call i32 @"?by@n1@@YAHAEBUB@1@U21@@Z"(ptr %m3, i64 %t7)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t8)
  %t9 = call ptr @"??0C@n1@@QEAA@H@Z"(ptr %m4, i32 1)
  %t10 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %m4)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t10)
  %t11 = call ptr @"??0M@n1@@QEAA@XZ"(ptr %v127)
  %t12 = getelementptr inbounds i8, ptr %v127, i64 8
  %t13 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %t12)
  %t14 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %v127)
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.6, i32 %t14, i32 %t13)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 @.const.21, i64 16, i1 false)
  %t15 = call i32 @"?show@n1@@YAHUF@1@@Z"(ptr %m5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 @.const.22, i64 16, i1 false)
  %t16 = call i32 @"?show@n1@@YAHUF@1@@Z"(ptr %m6)
  %t17 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t17, ptr align 4 @.const.23, i64 8, i1 false)
  store ptr %t17, ptr %v128, align 8
  %t18 = load ptr, ptr %v128, align 8
  %t19 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %t18)
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t19)
  %t20 = load ptr, ptr %v128, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t20, i64 8)
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v129, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v129, ptr align 4 @.const.24, i64 8, i1 false)
  %t22 = getelementptr inbounds i8, ptr %v129, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t22, ptr align 4 @.const.25, i64 8, i1 false)
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %v129, i64 %t24
  %t26 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %t25)
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %v129, i64 %t28
  %t30 = call i32 @"?get@B@n1@@QEBAHXZ"(ptr %t29)
  call void @"??$say@HH@@YAXPEBDHH@Z"(ptr @.str.6, i32 %t30, i32 %t26)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v130, ptr align 4 @.const.26, i64 4, i1 false)
  %t31 = load i32, ptr %v130, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.2, i32 %t31)
  %t32 = load i32, ptr @"?total@@3IA", align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run@n0@@YAHXZ"()
  %t1 = call i32 @"?run@n1@@YAHXZ"()
  %t2 = xor i32 %t0, %t1
  %t3 = and i32 %t2, 2147483647
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$say@HDNHHH@@YAXPEBDHDNHHH@Z"(ptr %a0, i32 %a1, i8 %a2, double %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v134 = alloca i8, align 1
  %v135 = alloca double, align 8
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  %v138 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v133, align 4
  store i8 %a2, ptr %v134, align 1
  store double %a3, ptr %v135, align 8
  store i32 %a4, ptr %v136, align 4
  store i32 %a5, ptr %v137, align 4
  store i32 %a6, ptr %v138, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v133, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i8, ptr %v134, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add i32 %t5, %t7
  store i32 %t8, ptr @"?total@@3IA", align 4
  %t9 = load i32, ptr @"?total@@3IA", align 4
  %t10 = mul i32 %t9, 31
  %t11 = load double, ptr %v135, align 8
  %t12 = fptosi double %t11 to i32
  %t13 = add i32 %t10, %t12
  store i32 %t13, ptr @"?total@@3IA", align 4
  %t14 = load i32, ptr @"?total@@3IA", align 4
  %t15 = mul i32 %t14, 31
  %t16 = load i32, ptr %v136, align 4
  %t17 = add i32 %t15, %t16
  store i32 %t17, ptr @"?total@@3IA", align 4
  %t18 = load i32, ptr @"?total@@3IA", align 4
  %t19 = mul i32 %t18, 31
  %t20 = load i32, ptr %v137, align 4
  %t21 = add i32 %t19, %t20
  store i32 %t21, ptr @"?total@@3IA", align 4
  %t22 = load i32, ptr @"?total@@3IA", align 4
  %t23 = mul i32 %t22, 31
  %t24 = load i32, ptr %v138, align 4
  %t25 = add i32 %t23, %t24
  store i32 %t25, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HDNHHH@@YAXPEBDHDNHHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@H@@YAXPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v133, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v133, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@H@@YAXPEBDH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@D@@YAXPEBDD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i8, align 1
  store ptr %a0, ptr %v13, align 8
  store i8 %a1, ptr %v133, align 1
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i8, ptr %v133, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@D@@YAXPEBDD@Z" = comdat any

define linkonce_odr dso_local void @"??$id@US@n0@@@n0@@YA?AUS@0@U10@@Z"(ptr sret([40 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 40, i1 false)
  ret void
}

$"??$id@US@n0@@@n0@@YA?AUS@0@U10@@Z" = comdat any

define linkonce_odr dso_local void @"??$say@NMD@@YAXPEBDNMD@Z"(ptr %a0, double %a1, float %a2, i8 %a3) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca double, align 8
  %v134 = alloca float, align 4
  %v135 = alloca i8, align 1
  store ptr %a0, ptr %v13, align 8
  store double %a1, ptr %v133, align 8
  store float %a2, ptr %v134, align 4
  store i8 %a3, ptr %v135, align 1
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load double, ptr %v133, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?total@@3IA", align 4
  %t5 = load i32, ptr @"?total@@3IA", align 4
  %t6 = mul i32 %t5, 31
  %t7 = load float, ptr %v134, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = add i32 %t6, %t8
  store i32 %t9, ptr @"?total@@3IA", align 4
  %t10 = load i32, ptr @"?total@@3IA", align 4
  %t11 = mul i32 %t10, 31
  %t12 = load i8, ptr %v135, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = add i32 %t11, %t13
  store i32 %t14, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@NMD@@YAXPEBDNMD@Z" = comdat any

define linkonce_odr dso_local void @"??1D@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"??$say@H@@YAXPEBDH@Z"(ptr @.str.9, i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?w@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 2000
  ret i32 %t1
}

$"?w@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?nul@n0@@YAPEAHH@Z"(i32 %a0) comdat {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  ret ptr null
}

$"?nul@n0@@YAPEAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@H_N_J_N@@YAXPEBDH_N_J1@Z"(ptr %a0, i32 %a1, i1 zeroext %a2, i64 %a3, i1 zeroext %a4) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v134 = alloca i8, align 1
  %v135 = alloca i64, align 8
  %v136 = alloca i8, align 1
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v133, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v134, align 1
  store i64 %a3, ptr %v135, align 8
  %t1 = zext i1 %a4 to i8
  store i8 %t1, ptr %v136, align 1
  %t2 = load i32, ptr @"?total@@3IA", align 4
  %t3 = mul i32 %t2, 31
  %t4 = load i32, ptr %v133, align 4
  %t5 = add i32 %t3, %t4
  store i32 %t5, ptr @"?total@@3IA", align 4
  %t6 = load i32, ptr @"?total@@3IA", align 4
  %t7 = mul i32 %t6, 31
  %t8 = load i8, ptr %v134, align 1
  %t9 = trunc i8 %t8 to i1
  %t10 = zext i1 %t9 to i32
  %t11 = add i32 %t7, %t10
  store i32 %t11, ptr @"?total@@3IA", align 4
  %t12 = load i32, ptr @"?total@@3IA", align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i64, ptr %v135, align 8
  %t15 = trunc i64 %t14 to i32
  %t16 = add i32 %t13, %t15
  store i32 %t16, ptr @"?total@@3IA", align 4
  %t17 = load i32, ptr @"?total@@3IA", align 4
  %t18 = mul i32 %t17, 31
  %t19 = load i8, ptr %v136, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = add i32 %t18, %t21
  store i32 %t22, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@H_N_J_N@@YAXPEBDH_N_J1@Z" = comdat any

define linkonce_odr dso_local void @"??$say@_N@@YAXPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i8, align 1
  store ptr %a0, ptr %v13, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v133, align 1
  %t1 = load i32, ptr @"?total@@3IA", align 4
  %t2 = mul i32 %t1, 31
  %t3 = load i8, ptr %v133, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i32
  %t6 = add i32 %t2, %t5
  store i32 %t6, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@_N@@YAXPEBD_N@Z" = comdat any

define linkonce_odr dso_local void @"??$say@HH@@YAXPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v134 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v133, align 4
  store i32 %a2, ptr %v134, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v133, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?total@@3IA", align 4
  %t4 = load i32, ptr @"?total@@3IA", align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr %v134, align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@HH@@YAXPEBDHH@Z" = comdat any

define linkonce_odr dso_local void @"??$say@DH@@YAXPEBDDH@Z"(ptr %a0, i8 %a1, i32 %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i8, align 1
  %v134 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i8 %a1, ptr %v133, align 1
  store i32 %a2, ptr %v134, align 4
  %t0 = load i32, ptr @"?total@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i8, ptr %v133, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?total@@3IA", align 4
  %t5 = load i32, ptr @"?total@@3IA", align 4
  %t6 = mul i32 %t5, 31
  %t7 = load i32, ptr %v134, align 4
  %t8 = add i32 %t6, %t7
  store i32 %t8, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@DH@@YAXPEBDDH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@B@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?get@B@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??$say@H_N@@YAXPEBDH_N@Z"(ptr %a0, i32 %a1, i1 zeroext %a2) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v134 = alloca i8, align 1
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v133, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v134, align 1
  %t1 = load i32, ptr @"?total@@3IA", align 4
  %t2 = mul i32 %t1, 31
  %t3 = load i32, ptr %v133, align 4
  %t4 = add i32 %t2, %t3
  store i32 %t4, ptr @"?total@@3IA", align 4
  %t5 = load i32, ptr @"?total@@3IA", align 4
  %t6 = mul i32 %t5, 31
  %t7 = load i8, ptr %v134, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i32
  %t10 = add i32 %t6, %t9
  store i32 %t10, ptr @"?total@@3IA", align 4
  ret void
}

$"??$say@H_N@@YAXPEBDH_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 @.const.27, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v99, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@n1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 @.const.28, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 @.const.29, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@n1@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [5 x i8] c"text\00", align 1

@.str.1 = private unnamed_addr constant [19 x i8] c"%d %s %f %d %d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.4 = private unnamed_addr constant [6 x i8] c"small\00", align 1

@.str.5 = private unnamed_addr constant [15 x i8] c"%d %d %lld %d\0A\00", align 1

@.str.6 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"de\00", align 1

@.str.9 = private unnamed_addr constant [5 x i8] c"~%d\0A\00", align 1

@.const.0 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\E9\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00D\8F@\E9\03\00\00\D1\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.1 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\E9\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00D\8F@\E9\03\00\00\D1\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.2 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\EA\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00H\8F@\EA\03\00\00\D2\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.3 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\EB\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00L\8F@\EB\03\00\00\D3\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.4 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\EC\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00P\8F@\EC\03\00\00\D4\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.4 }>, align 8

@.const.6 = private unnamed_addr constant [4 x i8] c"\D7\07\00\00", align 4

@.const.7 = private unnamed_addr constant [4 x i8] c"\D8\07\00\00", align 4

@.const.8 = private unnamed_addr constant [4 x i8] c"\D9\07\00\00", align 4

@.const.9 = private unnamed_addr constant <{ ptr }> <{ ptr @"?glob@n0@@3HA" }>, align 8

@.const.10 = private unnamed_addr constant <{ ptr }> <{ ptr @"?glob@n0@@3HA" }>, align 8

@.const.11 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\E9\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00D\8F@\E9\03\00\00\D1\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.12 = private unnamed_addr constant <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\EA\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00H\8F@\EA\03\00\00\D2\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"static.77.0" = internal global <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\ED\03\00\00\00\00\00\00", ptr @.str.0, [24 x i8] c"\00\00\00\00\00T\8F@\ED\03\00\00\D5\07\00\00\00\00\00\00\00\00\00\00" }>, align 8

@.const.14 = private unnamed_addr constant [4 x i8] c"\D3\07\00\00", align 4

@"static.125.1073741825" = internal global <{ [8 x i8], ptr }> <{ [8 x i8] c"\E9\03\00\00\00\00\00\00", ptr @"static.125.1073741825" }>, align 8

@.const.16 = private unnamed_addr constant [8 x i8] c"\BB\0B\00\00\E9\03\00\00", align 4

@.const.17 = private unnamed_addr constant [8 x i8] c"\E9\03\00\00\E9\03\00\00", align 4

@.const.18 = private unnamed_addr constant [8 x i8] c"\E9\03\00\00\E9\03\00\00", align 4

@.const.19 = private unnamed_addr constant [8 x i8] c"\EA\03\00\00\E9\03\00\00", align 4

@.const.20 = private unnamed_addr constant [8 x i8] c"\E9\03\00\00\E9\03\00\00", align 4

@.const.21 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @.str.7, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

@.const.22 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @.str.8, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@.const.23 = private unnamed_addr constant [8 x i8] c"\E9\03\00\00\E9\03\00\00", align 4

@.const.24 = private unnamed_addr constant [8 x i8] c"\E9\03\00\00\E9\03\00\00", align 4

@.const.25 = private unnamed_addr constant [8 x i8] c"\D3\07\00\00\E9\03\00\00", align 4

@.const.26 = private unnamed_addr constant [4 x i8] c"\EB\03\00\00", align 4

@.const.27 = private unnamed_addr constant [8 x i8] c"\EC\03\00\00\E9\03\00\00", align 4

@.const.28 = private unnamed_addr constant [8 x i8] c"\EB\03\00\00\E9\03\00\00", align 4

@.const.29 = private unnamed_addr constant [8 x i8] c"\EA\03\00\00\E9\03\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

