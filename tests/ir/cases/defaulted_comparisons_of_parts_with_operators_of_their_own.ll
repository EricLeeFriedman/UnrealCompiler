target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@weak_ordering@std@@2U12@B" = comdat any

@"?less@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@weak_ordering@std@@2U12@B" = comdat any

@"?equivalent@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@weak_ordering@std@@2U12@B" = comdat any

@"?greater@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?h@@3IA" = internal global i32 7, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [8 x i8], align 4
  %m15 = alloca [8 x i8], align 4
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [8 x i8], align 4
  %m18 = alloca [12 x i8], align 4
  %m19 = alloca [12 x i8], align 4
  %m20 = alloca [12 x i8], align 4
  %m21 = alloca [12 x i8], align 4
  %m22 = alloca [8 x i8], align 4
  %m23 = alloca [8 x i8], align 4
  %m24 = alloca [8 x i8], align 4
  %m25 = alloca [8 x i8], align 4
  %m26 = alloca [8 x i8], align 4
  %m27 = alloca [8 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [8 x i8], align 4
  %m31 = alloca [8 x i8], align 4
  %m32 = alloca [16 x i8], align 8
  %m33 = alloca [16 x i8], align 8
  %m34 = alloca [40 x i8], align 8
  %m35 = alloca [40 x i8], align 8
  %m36 = alloca [40 x i8], align 8
  %m37 = alloca [40 x i8], align 8
  %m38 = alloca [24 x i8], align 8
  %m39 = alloca [24 x i8], align 8
  %m40 = alloca [16 x i8], align 8
  %m41 = alloca [24 x i8], align 8
  %m42 = alloca [24 x i8], align 8
  %m43 = alloca [16 x i8], align 8
  %m44 = alloca [12 x i8], align 4
  %m45 = alloca [12 x i8], align 4
  %m46 = alloca [12 x i8], align 4
  %m47 = alloca [12 x i8], align 4
  %m48 = alloca [8 x i8], align 4
  %m49 = alloca [8 x i8], align 4
  %m50 = alloca [8 x i8], align 4
  %m51 = alloca [8 x i8], align 4
  %m52 = alloca [4 x i8], align 4
  %m53 = alloca [8 x i8], align 4
  %m54 = alloca [8 x i8], align 4
  %m55 = alloca [8 x i8], align 4
  %m56 = alloca [12 x i8], align 4
  %m57 = alloca [12 x i8], align 4
  %m58 = alloca [8 x i8], align 4
  %m59 = alloca [8 x i8], align 4
  %m60 = alloca [8 x i8], align 4
  %m61 = alloca [8 x i8], align 4
  %m62 = alloca [8 x i8], align 4
  %m63 = alloca [8 x i8], align 4
  %m64 = alloca [32 x i8], align 8
  %m65 = alloca [32 x i8], align 8
  %m66 = alloca [8 x i8], align 4
  %m67 = alloca [8 x i8], align 4
  %m68 = alloca [8 x i8], align 4
  %m69 = alloca [8 x i8], align 4
  %m70 = alloca [8 x i8], align 4
  %m71 = alloca [8 x i8], align 4
  %m72 = alloca [8 x i8], align 4
  %m73 = alloca [8 x i8], align 4
  %m74 = alloca [8 x i8], align 8
  %m75 = alloca [8 x i8], align 8
  %m76 = alloca [1 x i8], align 1
  %v301 = alloca i64, align 8
  %v302 = alloca i64, align 8
  %v303 = alloca i64, align 8
  %v304 = alloca i64, align 8
  %v305 = alloca i64, align 8
  %v306 = alloca i64, align 8
  %v307 = alloca i64, align 8
  %v308 = alloca i64, align 8
  %v309 = alloca i64, align 8
  %v310 = alloca i64, align 8
  %v311 = alloca i64, align 8
  %v312 = alloca i64, align 8
  %v313 = alloca i64, align 8
  %v314 = alloca i64, align 8
  %v315 = alloca i64, align 8
  %v316 = alloca i64, align 8
  %v317 = alloca i64, align 8
  %v318 = alloca i64, align 8
  %v319 = alloca i64, align 8
  %v320 = alloca i64, align 8
  %v321 = alloca i64, align 8
  %v322 = alloca i64, align 8
  %v323 = alloca i64, align 8
  %v324 = alloca i64, align 8
  %v325 = alloca i64, align 8
  %v326 = alloca i64, align 8
  %v327 = alloca i64, align 8
  %v328 = alloca i64, align 8
  %v329 = alloca i64, align 8
  %v330 = alloca i64, align 8
  %v331 = alloca i64, align 8
  %v332 = alloca i64, align 8
  %v333 = alloca i64, align 8
  %v334 = alloca i64, align 8
  %v335 = alloca i64, align 8
  %v336 = alloca i64, align 8
  %v337 = alloca i64, align 8
  %v338 = alloca [24 x i8], align 8
  %v339 = alloca [24 x i8], align 8
  %v340 = alloca [24 x i8], align 8
  %v341 = alloca [56 x i8], align 8
  %v342 = alloca [56 x i8], align 8
  %v343 = alloca [56 x i8], align 8
  %v344 = alloca ptr, align 8
  %v345 = alloca ptr, align 8
  %v346 = alloca [16 x i8], align 4
  %v347 = alloca i32, align 4
  store i64 81901999, ptr %v301, align 8
  %t0 = load i64, ptr %v301, align 8
  %t1 = sext i32 1000003 to i64
  %t2 = srem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  call void @"?in@@YAXH@Z"(i32 %t3)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = call i64 @"??$all@UWeak@@U1@@@YA_JAEBUWeak@@0@Z"(ptr %m1, ptr %m0)
  %t7 = sext i32 1000003 to i64
  %t8 = srem i64 %t6, %t7
  %t9 = trunc i64 %t8 to i32
  call void @"?in@@YAXH@Z"(i32 %t9)
  store i64 93782000, ptr %v302, align 8
  %t10 = load i64, ptr %v302, align 8
  %t11 = sext i32 1000003 to i64
  %t12 = srem i64 %t10, %t11
  %t13 = trunc i64 %t12 to i32
  call void @"?in@@YAXH@Z"(i32 %t13)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t14 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t14, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 1, ptr %m3, align 4
  %t15 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t15, align 4
  %t16 = call i64 @"??$all@UWeak@@U1@@@YA_JAEBUWeak@@0@Z"(ptr %m3, ptr %m2)
  %t17 = sext i32 1000003 to i64
  %t18 = srem i64 %t16, %t17
  %t19 = trunc i64 %t18 to i32
  call void @"?in@@YAXH@Z"(i32 %t19)
  store i64 81382001, ptr %v303, align 8
  %t20 = load i64, ptr %v303, align 8
  %t21 = sext i32 1000003 to i64
  %t22 = srem i64 %t20, %t21
  %t23 = trunc i64 %t22 to i32
  call void @"?in@@YAXH@Z"(i32 %t23)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t24 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 4, ptr %m5, align 4
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t25, align 4
  %t26 = call i64 @"??$all@UWeak@@U1@@@YA_JAEBUWeak@@0@Z"(ptr %m5, ptr %m4)
  %t27 = sext i32 1000003 to i64
  %t28 = srem i64 %t26, %t27
  %t29 = trunc i64 %t28 to i32
  call void @"?in@@YAXH@Z"(i32 %t29)
  store i64 81900999, ptr %v304, align 8
  %t30 = load i64, ptr %v304, align 8
  %t31 = sext i32 1000003 to i64
  %t32 = srem i64 %t30, %t31
  %t33 = trunc i64 %t32 to i32
  call void @"?in@@YAXH@Z"(i32 %t33)
  call void @llvm.memset.p0.i64(ptr align 8 %m6, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 1, ptr %m6, align 4
  %t34 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t34, i8 0, i64 4, i1 false)
  store i32 3, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %m6, i64 8
  store double 0x3FF8000000000000, ptr %t35, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m7, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 1, ptr %m7, align 4
  %t36 = getelementptr inbounds i8, ptr %m7, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t36, i8 0, i64 4, i1 false)
  store i32 2, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %m7, i64 8
  store double 0x3FF8000000000000, ptr %t37, align 8
  %t38 = call i64 @"??$all@UPartial@@U1@@@YA_JAEBUPartial@@0@Z"(ptr %m7, ptr %m6)
  %t39 = sext i32 1000003 to i64
  %t40 = srem i64 %t38, %t39
  %t41 = trunc i64 %t40 to i32
  call void @"?in@@YAXH@Z"(i32 %t41)
  store i64 81381001, ptr %v305, align 8
  %t42 = load i64, ptr %v305, align 8
  %t43 = sext i32 1000003 to i64
  %t44 = srem i64 %t42, %t43
  %t45 = trunc i64 %t44 to i32
  call void @"?in@@YAXH@Z"(i32 %t45)
  call void @llvm.memset.p0.i64(ptr align 8 %m8, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  store i32 0, ptr %m8, align 4
  %t46 = getelementptr inbounds i8, ptr %m8, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t46, i8 0, i64 4, i1 false)
  store i32 3, ptr %t46, align 4
  %t47 = getelementptr inbounds i8, ptr %m8, i64 8
  store double 0x3FF8000000000000, ptr %t47, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 1, ptr %m9, align 4
  %t48 = getelementptr inbounds i8, ptr %m9, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t48, i8 0, i64 4, i1 false)
  store i32 2, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %m9, i64 8
  store double 0x3FF8000000000000, ptr %t49, align 8
  %t50 = call i64 @"??$all@UPartial@@U1@@@YA_JAEBUPartial@@0@Z"(ptr %m9, ptr %m8)
  %t51 = sext i32 1000003 to i64
  %t52 = srem i64 %t50, %t51
  %t53 = trunc i64 %t52 to i32
  call void @"?in@@YAXH@Z"(i32 %t53)
  store i64 81250872, ptr %v306, align 8
  %t54 = load i64, ptr %v306, align 8
  %t55 = sext i32 1000003 to i64
  %t56 = srem i64 %t54, %t55
  %t57 = trunc i64 %t56 to i32
  call void @"?in@@YAXH@Z"(i32 %t57)
  call void @llvm.memset.p0.i64(ptr align 8 %m10, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  store i32 1, ptr %m10, align 4
  %t58 = getelementptr inbounds i8, ptr %m10, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t58, i8 0, i64 4, i1 false)
  store i32 2, ptr %t58, align 4
  %t59 = getelementptr inbounds i8, ptr %m10, i64 8
  store double 0x7FF8000000000000, ptr %t59, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m11, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 1, ptr %m11, align 4
  %t60 = getelementptr inbounds i8, ptr %m11, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t60, i8 0, i64 4, i1 false)
  store i32 2, ptr %t60, align 4
  %t61 = getelementptr inbounds i8, ptr %m11, i64 8
  store double 0x3FF8000000000000, ptr %t61, align 8
  %t62 = call i64 @"??$all@UPartial@@U1@@@YA_JAEBUPartial@@0@Z"(ptr %m11, ptr %m10)
  %t63 = sext i32 1000003 to i64
  %t64 = srem i64 %t62, %t63
  %t65 = trunc i64 %t64 to i32
  call void @"?in@@YAXH@Z"(i32 %t65)
  store i64 95310000, ptr %v307, align 8
  %t66 = load i64, ptr %v307, align 8
  %t67 = sext i32 1000003 to i64
  %t68 = srem i64 %t66, %t67
  %t69 = trunc i64 %t68 to i32
  call void @"?in@@YAXH@Z"(i32 %t69)
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  store i32 1, ptr %m12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  store i32 1, ptr %m13, align 4
  %t70 = call i64 @"??$all@UDeleted@@U1@@@YA_JAEBUDeleted@@0@Z"(ptr %m13, ptr %m12)
  %t71 = sext i32 1000003 to i64
  %t72 = srem i64 %t70, %t71
  %t73 = trunc i64 %t72 to i32
  call void @"?in@@YAXH@Z"(i32 %t73)
  store i64 95310000, ptr %v308, align 8
  %t74 = load i64, ptr %v308, align 8
  %t75 = sext i32 1000003 to i64
  %t76 = srem i64 %t74, %t75
  %t77 = trunc i64 %t76 to i32
  call void @"?in@@YAXH@Z"(i32 %t77)
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 2, ptr %m14, align 4
  %t78 = getelementptr inbounds i8, ptr %m14, i64 4
  store i32 2, ptr %t78, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 4, i1 false)
  store i32 1, ptr %m15, align 4
  %t79 = getelementptr inbounds i8, ptr %m15, i64 4
  store i32 2, ptr %t79, align 4
  %t80 = call i64 @"??$all@UEqual@@U1@@@YA_JAEBUEqual@@0@Z"(ptr %m15, ptr %m14)
  %t81 = sext i32 1000003 to i64
  %t82 = srem i64 %t80, %t81
  %t83 = trunc i64 %t82 to i32
  call void @"?in@@YAXH@Z"(i32 %t83)
  store i64 82810000, ptr %v309, align 8
  %t84 = load i64, ptr %v309, align 8
  %t85 = sext i32 1000003 to i64
  %t86 = srem i64 %t84, %t85
  %t87 = trunc i64 %t86 to i32
  call void @"?in@@YAXH@Z"(i32 %t87)
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  store i32 1, ptr %m16, align 4
  %t88 = getelementptr inbounds i8, ptr %m16, i64 4
  store i32 3, ptr %t88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m17, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m17, i8 0, i64 4, i1 false)
  store i32 1, ptr %m17, align 4
  %t89 = getelementptr inbounds i8, ptr %m17, i64 4
  store i32 2, ptr %t89, align 4
  %t90 = call i64 @"??$all@UEqual@@U1@@@YA_JAEBUEqual@@0@Z"(ptr %m17, ptr %m16)
  %t91 = sext i32 1000003 to i64
  %t92 = srem i64 %t90, %t91
  %t93 = trunc i64 %t92 to i32
  call void @"?in@@YAXH@Z"(i32 %t93)
  store i64 95310000, ptr %v310, align 8
  %t94 = load i64, ptr %v310, align 8
  %t95 = sext i32 1000003 to i64
  %t96 = srem i64 %t94, %t95
  %t97 = trunc i64 %t96 to i32
  call void @"?in@@YAXH@Z"(i32 %t97)
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 4, i1 false)
  store i32 2, ptr %m18, align 4
  %t98 = getelementptr inbounds i8, ptr %m18, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t98, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t98, i8 0, i64 4, i1 false)
  store i32 2, ptr %t98, align 4
  %t99 = getelementptr inbounds i8, ptr %t98, i64 4
  store i32 2, ptr %t99, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m19, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m19, i8 0, i64 4, i1 false)
  store i32 1, ptr %m19, align 4
  %t100 = getelementptr inbounds i8, ptr %m19, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t100, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t100, i8 0, i64 4, i1 false)
  store i32 1, ptr %t100, align 4
  %t101 = getelementptr inbounds i8, ptr %t100, i64 4
  store i32 2, ptr %t101, align 4
  %t102 = call i64 @"??$all@UByValue@@U1@@@YA_JAEBUByValue@@0@Z"(ptr %m19, ptr %m18)
  %t103 = sext i32 1000003 to i64
  %t104 = srem i64 %t102, %t103
  %t105 = trunc i64 %t104 to i32
  call void @"?in@@YAXH@Z"(i32 %t105)
  store i64 82810000, ptr %v311, align 8
  %t106 = load i64, ptr %v311, align 8
  %t107 = sext i32 1000003 to i64
  %t108 = srem i64 %t106, %t107
  %t109 = trunc i64 %t108 to i32
  call void @"?in@@YAXH@Z"(i32 %t109)
  call void @llvm.memset.p0.i64(ptr align 4 %m20, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m20, i8 0, i64 4, i1 false)
  store i32 1, ptr %m20, align 4
  %t110 = getelementptr inbounds i8, ptr %m20, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t110, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t110, i8 0, i64 4, i1 false)
  store i32 1, ptr %t110, align 4
  %t111 = getelementptr inbounds i8, ptr %t110, i64 4
  store i32 3, ptr %t111, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 4, i1 false)
  store i32 1, ptr %m21, align 4
  %t112 = getelementptr inbounds i8, ptr %m21, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t112, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t112, i8 0, i64 4, i1 false)
  store i32 1, ptr %t112, align 4
  %t113 = getelementptr inbounds i8, ptr %t112, i64 4
  store i32 2, ptr %t113, align 4
  %t114 = call i64 @"??$all@UByValue@@U1@@@YA_JAEBUByValue@@0@Z"(ptr %m21, ptr %m20)
  %t115 = sext i32 1000003 to i64
  %t116 = srem i64 %t114, %t115
  %t117 = trunc i64 %t116 to i32
  call void @"?in@@YAXH@Z"(i32 %t117)
  store i64 93782000, ptr %v312, align 8
  %t118 = load i64, ptr %v312, align 8
  %t119 = sext i32 1000003 to i64
  %t120 = srem i64 %t118, %t119
  %t121 = trunc i64 %t120 to i32
  call void @"?in@@YAXH@Z"(i32 %t121)
  call void @llvm.memset.p0.i64(ptr align 4 %m22, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m22, i8 0, i64 4, i1 false)
  store i32 2, ptr %m22, align 4
  %t122 = getelementptr inbounds i8, ptr %m22, i64 4
  store i32 2, ptr %t122, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m23, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m23, i8 0, i64 4, i1 false)
  store i32 1, ptr %m23, align 4
  %t123 = getelementptr inbounds i8, ptr %m23, i64 4
  store i32 2, ptr %t123, align 4
  %t124 = call i64 @"??$all@UNamed@@U1@@@YA_JAEBUNamed@@0@Z"(ptr %m23, ptr %m22)
  %t125 = sext i32 1000003 to i64
  %t126 = srem i64 %t124, %t125
  %t127 = trunc i64 %t126 to i32
  call void @"?in@@YAXH@Z"(i32 %t127)
  store i64 81901999, ptr %v313, align 8
  %t128 = load i64, ptr %v313, align 8
  %t129 = sext i32 1000003 to i64
  %t130 = srem i64 %t128, %t129
  %t131 = trunc i64 %t130 to i32
  call void @"?in@@YAXH@Z"(i32 %t131)
  call void @llvm.memset.p0.i64(ptr align 4 %m24, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m24, i8 0, i64 4, i1 false)
  store i32 1, ptr %m24, align 4
  %t132 = getelementptr inbounds i8, ptr %m24, i64 4
  store i32 3, ptr %t132, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m25, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m25, i8 0, i64 4, i1 false)
  store i32 1, ptr %m25, align 4
  %t133 = getelementptr inbounds i8, ptr %m25, i64 4
  store i32 2, ptr %t133, align 4
  %t134 = call i64 @"??$all@UNamed@@U1@@@YA_JAEBUNamed@@0@Z"(ptr %m25, ptr %m24)
  %t135 = sext i32 1000003 to i64
  %t136 = srem i64 %t134, %t135
  %t137 = trunc i64 %t136 to i32
  call void @"?in@@YAXH@Z"(i32 %t137)
  store i64 81382001, ptr %v314, align 8
  %t138 = load i64, ptr %v314, align 8
  %t139 = sext i32 1000003 to i64
  %t140 = srem i64 %t138, %t139
  %t141 = trunc i64 %t140 to i32
  call void @"?in@@YAXH@Z"(i32 %t141)
  call void @llvm.memset.p0.i64(ptr align 4 %m26, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m26, i8 0, i64 4, i1 false)
  store i32 1, ptr %m26, align 4
  %t142 = getelementptr inbounds i8, ptr %m26, i64 4
  store i32 3, ptr %t142, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m27, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m27, i8 0, i64 4, i1 false)
  store i32 1, ptr %m27, align 4
  %t143 = getelementptr inbounds i8, ptr %m27, i64 4
  store i32 4, ptr %t143, align 4
  %t144 = call i64 @"??$all@UNamed@@U1@@@YA_JAEBUNamed@@0@Z"(ptr %m27, ptr %m26)
  %t145 = sext i32 1000003 to i64
  %t146 = srem i64 %t144, %t145
  %t147 = trunc i64 %t146 to i32
  call void @"?in@@YAXH@Z"(i32 %t147)
  store i64 95310000, ptr %v315, align 8
  %t148 = load i64, ptr %v315, align 8
  %t149 = sext i32 1000003 to i64
  %t150 = srem i64 %t148, %t149
  %t151 = trunc i64 %t150 to i32
  call void @"?in@@YAXH@Z"(i32 %t151)
  call void @llvm.memset.p0.i64(ptr align 4 %m28, i8 0, i64 4, i1 false)
  store i32 2, ptr %m28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m29, i8 0, i64 4, i1 false)
  store i32 1, ptr %m29, align 4
  %t152 = call i64 @"??$all@UOwn@@U1@@@YA_JAEBUOwn@@0@Z"(ptr %m29, ptr %m28)
  %t153 = sext i32 1000003 to i64
  %t154 = srem i64 %t152, %t153
  %t155 = trunc i64 %t154 to i32
  call void @"?in@@YAXH@Z"(i32 %t155)
  store i64 93782000, ptr %v316, align 8
  %t156 = load i64, ptr %v316, align 8
  %t157 = sext i32 1000003 to i64
  %t158 = srem i64 %t156, %t157
  %t159 = trunc i64 %t158 to i32
  call void @"?in@@YAXH@Z"(i32 %t159)
  call void @llvm.memset.p0.i64(ptr align 4 %m30, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m30, i8 0, i64 4, i1 false)
  store i32 2, ptr %m30, align 4
  %t160 = getelementptr inbounds i8, ptr %m30, i64 4
  store i32 2, ptr %t160, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m31, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m31, i8 0, i64 4, i1 false)
  store i32 1, ptr %m31, align 4
  %t161 = getelementptr inbounds i8, ptr %m31, i64 4
  store i32 2, ptr %t161, align 4
  %t162 = call i64 @"??$all@UGiven@@U1@@@YA_JAEBUGiven@@0@Z"(ptr %m31, ptr %m30)
  %t163 = sext i32 1000003 to i64
  %t164 = srem i64 %t162, %t163
  %t165 = trunc i64 %t164 to i32
  call void @"?in@@YAXH@Z"(i32 %t165)
  store i64 81381001, ptr %v317, align 8
  %t166 = load i64, ptr %v317, align 8
  %t167 = sext i32 1000003 to i64
  %t168 = srem i64 %t166, %t167
  %t169 = trunc i64 %t168 to i32
  call void @"?in@@YAXH@Z"(i32 %t169)
  call void @llvm.memset.p0.i64(ptr align 8 %m32, i8 0, i64 16, i1 false)
  store i32 1, ptr %m32, align 4
  %t170 = getelementptr inbounds i8, ptr %m32, i64 8
  store double 0x3FE0000000000000, ptr %t170, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m33, i8 0, i64 16, i1 false)
  store i32 1, ptr %m33, align 4
  %t171 = getelementptr inbounds i8, ptr %m33, i64 8
  store double 0x4004000000000000, ptr %t171, align 8
  %t172 = call i64 @"??$all@UGivenFriend@@U1@@@YA_JAEBUGivenFriend@@0@Z"(ptr %m33, ptr %m32)
  %t173 = sext i32 1000003 to i64
  %t174 = srem i64 %t172, %t173
  %t175 = trunc i64 %t174 to i32
  call void @"?in@@YAXH@Z"(i32 %t175)
  store i64 95310000, ptr %v318, align 8
  %t176 = load i64, ptr %v318, align 8
  %t177 = sext i32 1000003 to i64
  %t178 = srem i64 %t176, %t177
  %t179 = trunc i64 %t178 to i32
  call void @"?in@@YAXH@Z"(i32 %t179)
  call void @llvm.memset.p0.i64(ptr align 8 %m34, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m34, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m34, i8 0, i64 4, i1 false)
  store i32 2, ptr %m34, align 4
  %t180 = getelementptr inbounds i8, ptr %m34, i64 4
  store i32 2, ptr %t180, align 4
  %t181 = getelementptr inbounds i8, ptr %m34, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t181, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t181, i8 0, i64 16, i1 false)
  store i32 1, ptr %t181, align 4
  %t182 = getelementptr inbounds i8, ptr %t181, i64 8
  store double 0x4004000000000000, ptr %t182, align 8
  %t183 = getelementptr inbounds i8, ptr %t181, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t183, i8 0, i64 16, i1 false)
  store i32 3, ptr %t183, align 4
  %t184 = getelementptr inbounds i8, ptr %t183, i64 8
  store double 0x4012000000000000, ptr %t184, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m35, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m35, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m35, i8 0, i64 4, i1 false)
  store i32 1, ptr %m35, align 4
  %t185 = getelementptr inbounds i8, ptr %m35, i64 4
  store i32 2, ptr %t185, align 4
  %t186 = getelementptr inbounds i8, ptr %m35, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t186, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t186, i8 0, i64 16, i1 false)
  store i32 1, ptr %t186, align 4
  %t187 = getelementptr inbounds i8, ptr %t186, i64 8
  store double 0x4004000000000000, ptr %t187, align 8
  %t188 = getelementptr inbounds i8, ptr %t186, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t188, i8 0, i64 16, i1 false)
  store i32 3, ptr %t188, align 4
  %t189 = getelementptr inbounds i8, ptr %t188, i64 8
  store double 0x4012000000000000, ptr %t189, align 8
  %t190 = call i64 @"??$all@UHolds@@U1@@@YA_JAEBUHolds@@0@Z"(ptr %m35, ptr %m34)
  %t191 = sext i32 1000003 to i64
  %t192 = srem i64 %t190, %t191
  %t193 = trunc i64 %t192 to i32
  call void @"?in@@YAXH@Z"(i32 %t193)
  store i64 82810000, ptr %v319, align 8
  %t194 = load i64, ptr %v319, align 8
  %t195 = sext i32 1000003 to i64
  %t196 = srem i64 %t194, %t195
  %t197 = trunc i64 %t196 to i32
  call void @"?in@@YAXH@Z"(i32 %t197)
  call void @llvm.memset.p0.i64(ptr align 8 %m36, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m36, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m36, i8 0, i64 4, i1 false)
  store i32 1, ptr %m36, align 4
  %t198 = getelementptr inbounds i8, ptr %m36, i64 4
  store i32 2, ptr %t198, align 4
  %t199 = getelementptr inbounds i8, ptr %m36, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t199, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t199, i8 0, i64 16, i1 false)
  store i32 1, ptr %t199, align 4
  %t200 = getelementptr inbounds i8, ptr %t199, i64 8
  store double 0x4004000000000000, ptr %t200, align 8
  %t201 = getelementptr inbounds i8, ptr %t199, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t201, i8 0, i64 16, i1 false)
  store i32 3, ptr %t201, align 4
  %t202 = getelementptr inbounds i8, ptr %t201, i64 8
  store double 0x4010000000000000, ptr %t202, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m37, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m37, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m37, i8 0, i64 4, i1 false)
  store i32 1, ptr %m37, align 4
  %t203 = getelementptr inbounds i8, ptr %m37, i64 4
  store i32 2, ptr %t203, align 4
  %t204 = getelementptr inbounds i8, ptr %m37, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t204, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %t204, i8 0, i64 16, i1 false)
  store i32 1, ptr %t204, align 4
  %t205 = getelementptr inbounds i8, ptr %t204, i64 8
  store double 0x4004000000000000, ptr %t205, align 8
  %t206 = getelementptr inbounds i8, ptr %t204, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t206, i8 0, i64 16, i1 false)
  store i32 3, ptr %t206, align 4
  %t207 = getelementptr inbounds i8, ptr %t206, i64 8
  store double 0x4012000000000000, ptr %t207, align 8
  %t208 = call i64 @"??$all@UHolds@@U1@@@YA_JAEBUHolds@@0@Z"(ptr %m37, ptr %m36)
  %t209 = sext i32 1000003 to i64
  %t210 = srem i64 %t208, %t209
  %t211 = trunc i64 %t210 to i32
  call void @"?in@@YAXH@Z"(i32 %t211)
  store i64 93781000, ptr %v320, align 8
  %t212 = load i64, ptr %v320, align 8
  %t213 = sext i32 1000003 to i64
  %t214 = srem i64 %t212, %t213
  %t215 = trunc i64 %t214 to i32
  call void @"?in@@YAXH@Z"(i32 %t215)
  call void @llvm.memset.p0.i64(ptr align 8 %m38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m38, i8 0, i64 16, i1 false)
  store i32 1, ptr %m38, align 4
  %t216 = getelementptr inbounds i8, ptr %m38, i64 8
  store double 0x4004000000000000, ptr %t216, align 8
  %t217 = getelementptr inbounds i8, ptr %m38, i64 16
  store i32 2, ptr %t217, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m39, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m39, i8 0, i64 16, i1 false)
  store i32 1, ptr %m39, align 4
  %t218 = getelementptr inbounds i8, ptr %m39, i64 8
  store double 0x4004000000000000, ptr %t218, align 8
  %t219 = getelementptr inbounds i8, ptr %m39, i64 16
  store i32 1, ptr %t219, align 4
  %t220 = call i64 @"??$all@UUnder@@U1@@@YA_JAEBUUnder@@0@Z"(ptr %m39, ptr %m38)
  %t221 = sext i32 1000003 to i64
  %t222 = srem i64 %t220, %t221
  %t223 = trunc i64 %t222 to i32
  call void @"?in@@YAXH@Z"(i32 %t223)
  store i64 93781000, ptr %v321, align 8
  %t224 = load i64, ptr %v321, align 8
  %t225 = sext i32 1000003 to i64
  %t226 = srem i64 %t224, %t225
  %t227 = trunc i64 %t226 to i32
  call void @"?in@@YAXH@Z"(i32 %t227)
  call void @llvm.memset.p0.i64(ptr align 8 %m40, i8 0, i64 16, i1 false)
  store i32 1, ptr %m40, align 4
  %t228 = getelementptr inbounds i8, ptr %m40, i64 8
  store double 0x4004000000000000, ptr %t228, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m41, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m41, i8 0, i64 16, i1 false)
  store i32 1, ptr %m41, align 4
  %t229 = getelementptr inbounds i8, ptr %m41, i64 8
  store double 0x4004000000000000, ptr %t229, align 8
  %t230 = getelementptr inbounds i8, ptr %m41, i64 16
  store i32 1, ptr %t230, align 4
  %t231 = call i64 @"??$all@UUnder@@UGivenFriend@@@@YA_JAEBUUnder@@AEBUGivenFriend@@@Z"(ptr %m41, ptr %m40)
  %t232 = sext i32 1000003 to i64
  %t233 = srem i64 %t231, %t232
  %t234 = trunc i64 %t233 to i32
  call void @"?in@@YAXH@Z"(i32 %t234)
  store i64 81900999, ptr %v322, align 8
  %t235 = load i64, ptr %v322, align 8
  %t236 = sext i32 1000003 to i64
  %t237 = srem i64 %t235, %t236
  %t238 = trunc i64 %t237 to i32
  call void @"?in@@YAXH@Z"(i32 %t238)
  call void @llvm.memset.p0.i64(ptr align 8 %m42, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m42, i8 0, i64 16, i1 false)
  store i32 1, ptr %m42, align 4
  %t239 = getelementptr inbounds i8, ptr %m42, i64 8
  store double 0x4004000000000000, ptr %t239, align 8
  %t240 = getelementptr inbounds i8, ptr %m42, i64 16
  store i32 1, ptr %t240, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m43, i8 0, i64 16, i1 false)
  store i32 1, ptr %m43, align 4
  %t241 = getelementptr inbounds i8, ptr %m43, i64 8
  store double 0x4000000000000000, ptr %t241, align 8
  %t242 = call i64 @"??$all@UGivenFriend@@UUnder@@@@YA_JAEBUGivenFriend@@AEBUUnder@@@Z"(ptr %m43, ptr %m42)
  %t243 = sext i32 1000003 to i64
  %t244 = srem i64 %t242, %t243
  %t245 = trunc i64 %t244 to i32
  call void @"?in@@YAXH@Z"(i32 %t245)
  store i64 93782000, ptr %v323, align 8
  %t246 = load i64, ptr %v323, align 8
  %t247 = sext i32 1000003 to i64
  %t248 = srem i64 %t246, %t247
  %t249 = trunc i64 %t248 to i32
  call void @"?in@@YAXH@Z"(i32 %t249)
  call void @llvm.memset.p0.i64(ptr align 4 %m44, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m44, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m44, i8 0, i64 4, i1 false)
  store i32 2, ptr %m44, align 4
  %t250 = getelementptr inbounds i8, ptr %m44, i64 4
  store i32 2, ptr %t250, align 4
  %t251 = getelementptr inbounds i8, ptr %m44, i64 8
  store i32 3, ptr %t251, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m45, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m45, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m45, i8 0, i64 4, i1 false)
  store i32 1, ptr %m45, align 4
  %t252 = getelementptr inbounds i8, ptr %m45, i64 4
  store i32 2, ptr %t252, align 4
  %t253 = getelementptr inbounds i8, ptr %m45, i64 8
  store i32 3, ptr %t253, align 4
  %t254 = call i64 @"??$all@UBoth@@U1@@@YA_JAEBUBoth@@0@Z"(ptr %m45, ptr %m44)
  %t255 = sext i32 1000003 to i64
  %t256 = srem i64 %t254, %t255
  %t257 = trunc i64 %t256 to i32
  call void @"?in@@YAXH@Z"(i32 %t257)
  store i64 81282000, ptr %v324, align 8
  %t258 = load i64, ptr %v324, align 8
  %t259 = sext i32 1000003 to i64
  %t260 = srem i64 %t258, %t259
  %t261 = trunc i64 %t260 to i32
  call void @"?in@@YAXH@Z"(i32 %t261)
  call void @llvm.memset.p0.i64(ptr align 4 %m46, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m46, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m46, i8 0, i64 4, i1 false)
  store i32 1, ptr %m46, align 4
  %t262 = getelementptr inbounds i8, ptr %m46, i64 4
  store i32 2, ptr %t262, align 4
  %t263 = getelementptr inbounds i8, ptr %m46, i64 8
  store i32 4, ptr %t263, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m47, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m47, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m47, i8 0, i64 4, i1 false)
  store i32 1, ptr %m47, align 4
  %t264 = getelementptr inbounds i8, ptr %m47, i64 4
  store i32 2, ptr %t264, align 4
  %t265 = getelementptr inbounds i8, ptr %m47, i64 8
  store i32 3, ptr %t265, align 4
  %t266 = call i64 @"??$all@UBoth@@U1@@@YA_JAEBUBoth@@0@Z"(ptr %m47, ptr %m46)
  %t267 = sext i32 1000003 to i64
  %t268 = srem i64 %t266, %t267
  %t269 = trunc i64 %t268 to i32
  call void @"?in@@YAXH@Z"(i32 %t269)
  store i64 81901999, ptr %v325, align 8
  %t270 = load i64, ptr %v325, align 8
  %t271 = sext i32 1000003 to i64
  %t272 = srem i64 %t270, %t271
  %t273 = trunc i64 %t272 to i32
  call void @"?in@@YAXH@Z"(i32 %t273)
  call void @llvm.memset.p0.i64(ptr align 4 %m48, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m48, i8 0, i64 4, i1 false)
  store i32 1, ptr %m48, align 4
  %t274 = getelementptr inbounds i8, ptr %m48, i64 4
  store i32 3, ptr %t274, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m49, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m49, i8 0, i64 4, i1 false)
  store i32 1, ptr %m49, align 4
  %t275 = getelementptr inbounds i8, ptr %m49, i64 4
  store i32 2, ptr %t275, align 4
  %t276 = call i64 @"??$all@UNearer@@U1@@@YA_JAEBUNearer@@0@Z"(ptr %m49, ptr %m48)
  %t277 = sext i32 1000003 to i64
  %t278 = srem i64 %t276, %t277
  %t279 = trunc i64 %t278 to i32
  call void @"?in@@YAXH@Z"(i32 %t279)
  store i64 81382001, ptr %v326, align 8
  %t280 = load i64, ptr %v326, align 8
  %t281 = sext i32 1000003 to i64
  %t282 = srem i64 %t280, %t281
  %t283 = trunc i64 %t282 to i32
  call void @"?in@@YAXH@Z"(i32 %t283)
  call void @llvm.memset.p0.i64(ptr align 4 %m50, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m50, i8 0, i64 4, i1 false)
  store i32 0, ptr %m50, align 4
  %t284 = getelementptr inbounds i8, ptr %m50, i64 4
  store i32 3, ptr %t284, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m51, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m51, i8 0, i64 4, i1 false)
  store i32 1, ptr %m51, align 4
  %t285 = getelementptr inbounds i8, ptr %m51, i64 4
  store i32 2, ptr %t285, align 4
  %t286 = call i64 @"??$all@UNearer@@U1@@@YA_JAEBUNearer@@0@Z"(ptr %m51, ptr %m50)
  %t287 = sext i32 1000003 to i64
  %t288 = srem i64 %t286, %t287
  %t289 = trunc i64 %t288 to i32
  call void @"?in@@YAXH@Z"(i32 %t289)
  store i64 94060000, ptr %v327, align 8
  %t290 = load i64, ptr %v327, align 8
  %t291 = sext i32 1000003 to i64
  %t292 = srem i64 %t290, %t291
  %t293 = trunc i64 %t292 to i32
  call void @"?in@@YAXH@Z"(i32 %t293)
  call void @llvm.memset.p0.i64(ptr align 4 %m52, i8 0, i64 4, i1 false)
  store i32 1, ptr %m52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m53, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m53, i8 0, i64 4, i1 false)
  store i32 1, ptr %m53, align 4
  %t294 = getelementptr inbounds i8, ptr %m53, i64 4
  store i32 2, ptr %t294, align 4
  %t295 = call i64 @"??$all@UNearer@@UBase@@@@YA_JAEBUNearer@@AEBUBase@@@Z"(ptr %m53, ptr %m52)
  %t296 = sext i32 1000003 to i64
  %t297 = srem i64 %t295, %t296
  %t298 = trunc i64 %t297 to i32
  call void @"?in@@YAXH@Z"(i32 %t298)
  store i64 81383001, ptr %v328, align 8
  %t299 = load i64, ptr %v328, align 8
  %t300 = sext i32 1000003 to i64
  %t301 = srem i64 %t299, %t300
  %t302 = trunc i64 %t301 to i32
  call void @"?in@@YAXH@Z"(i32 %t302)
  call void @llvm.memset.p0.i64(ptr align 4 %m54, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m54, i8 0, i64 4, i1 false)
  store i32 2, ptr %m54, align 4
  %t303 = getelementptr inbounds i8, ptr %m54, i64 4
  store i32 2, ptr %t303, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m55, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m55, i8 0, i64 4, i1 false)
  store i32 1, ptr %m55, align 4
  %t304 = getelementptr inbounds i8, ptr %m55, i64 4
  store i32 2, ptr %t304, align 4
  %t305 = call i64 @"??$all@UHides@@U1@@@YA_JAEBUHides@@0@Z"(ptr %m55, ptr %m54)
  %t306 = sext i32 1000003 to i64
  %t307 = srem i64 %t305, %t306
  %t308 = trunc i64 %t307 to i32
  call void @"?in@@YAXH@Z"(i32 %t308)
  store i64 81383001, ptr %v329, align 8
  %t309 = load i64, ptr %v329, align 8
  %t310 = sext i32 1000003 to i64
  %t311 = srem i64 %t309, %t310
  %t312 = trunc i64 %t311 to i32
  call void @"?in@@YAXH@Z"(i32 %t312)
  call void @llvm.memset.p0.i64(ptr align 4 %m56, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m56, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m56, i8 0, i64 4, i1 false)
  store i32 2, ptr %m56, align 4
  %t313 = getelementptr inbounds i8, ptr %m56, i64 4
  store i32 2, ptr %t313, align 4
  %t314 = getelementptr inbounds i8, ptr %m56, i64 8
  store i32 3, ptr %t314, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m57, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m57, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m57, i8 0, i64 4, i1 false)
  store i32 1, ptr %m57, align 4
  %t315 = getelementptr inbounds i8, ptr %m57, i64 4
  store i32 2, ptr %t315, align 4
  %t316 = getelementptr inbounds i8, ptr %m57, i64 8
  store i32 3, ptr %t316, align 4
  %t317 = call i64 @"??$all@UFurther@@U1@@@YA_JAEBUFurther@@0@Z"(ptr %m57, ptr %m56)
  %t318 = sext i32 1000003 to i64
  %t319 = srem i64 %t317, %t318
  %t320 = trunc i64 %t319 to i32
  call void @"?in@@YAXH@Z"(i32 %t320)
  store i64 81901999, ptr %v330, align 8
  %t321 = load i64, ptr %v330, align 8
  %t322 = sext i32 1000003 to i64
  %t323 = srem i64 %t321, %t322
  %t324 = trunc i64 %t323 to i32
  call void @"?in@@YAXH@Z"(i32 %t324)
  call void @llvm.memset.p0.i64(ptr align 4 %m58, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m58, i8 0, i64 4, i1 false)
  store i32 1, ptr %m58, align 4
  %t325 = getelementptr inbounds i8, ptr %m58, i64 4
  store i32 3, ptr %t325, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m59, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m59, i8 0, i64 4, i1 false)
  store i32 1, ptr %m59, align 4
  %t326 = getelementptr inbounds i8, ptr %m59, i64 4
  store i32 2, ptr %t326, align 4
  %t327 = call i64 @"??$all@UNearerMember@@U1@@@YA_JAEBUNearerMember@@0@Z"(ptr %m59, ptr %m58)
  %t328 = sext i32 1000003 to i64
  %t329 = srem i64 %t327, %t328
  %t330 = trunc i64 %t329 to i32
  call void @"?in@@YAXH@Z"(i32 %t330)
  store i64 93781000, ptr %v331, align 8
  %t331 = load i64, ptr %v331, align 8
  %t332 = sext i32 1000003 to i64
  %t333 = srem i64 %t331, %t332
  %t334 = trunc i64 %t333 to i32
  call void @"?in@@YAXH@Z"(i32 %t334)
  call void @llvm.memset.p0.i64(ptr align 4 %m60, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m60, i8 0, i64 4, i1 false)
  store i32 3, ptr %m60, align 4
  %t335 = getelementptr inbounds i8, ptr %m60, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t335, i8 0, i64 4, i1 false)
  store i32 4, ptr %t335, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m61, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m61, i8 0, i64 4, i1 false)
  store i32 1, ptr %m61, align 4
  %t336 = getelementptr inbounds i8, ptr %m61, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t336, i8 0, i64 4, i1 false)
  store i32 2, ptr %t336, align 4
  %t337 = call i64 @"??$all@U?$Pair@UAlways@@@@U1@@@YA_JAEBU?$Pair@UAlways@@@@0@Z"(ptr %m61, ptr %m60)
  %t338 = sext i32 1000003 to i64
  %t339 = srem i64 %t337, %t338
  %t340 = trunc i64 %t339 to i32
  call void @"?in@@YAXH@Z"(i32 %t340)
  store i64 81900999, ptr %v332, align 8
  %t341 = load i64, ptr %v332, align 8
  %t342 = sext i32 1000003 to i64
  %t343 = srem i64 %t341, %t342
  %t344 = trunc i64 %t343 to i32
  call void @"?in@@YAXH@Z"(i32 %t344)
  call void @llvm.memset.p0.i64(ptr align 4 %m62, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m62, i8 0, i64 4, i1 false)
  store i32 1, ptr %m62, align 4
  %t345 = getelementptr inbounds i8, ptr %m62, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t345, i8 0, i64 4, i1 false)
  store i32 4, ptr %t345, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m63, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m63, i8 0, i64 4, i1 false)
  store i32 1, ptr %m63, align 4
  %t346 = getelementptr inbounds i8, ptr %m63, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t346, i8 0, i64 4, i1 false)
  store i32 2, ptr %t346, align 4
  %t347 = call i64 @"??$all@U?$Pair@ULess@@@@U1@@@YA_JAEBU?$Pair@ULess@@@@0@Z"(ptr %m63, ptr %m62)
  %t348 = sext i32 1000003 to i64
  %t349 = srem i64 %t347, %t348
  %t350 = trunc i64 %t349 to i32
  call void @"?in@@YAXH@Z"(i32 %t350)
  store i64 81381001, ptr %v333, align 8
  %t351 = load i64, ptr %v333, align 8
  %t352 = sext i32 1000003 to i64
  %t353 = srem i64 %t351, %t352
  %t354 = trunc i64 %t353 to i32
  call void @"?in@@YAXH@Z"(i32 %t354)
  call void @llvm.memset.p0.i64(ptr align 8 %m64, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m64, i8 0, i64 16, i1 false)
  store i32 1, ptr %m64, align 4
  %t355 = getelementptr inbounds i8, ptr %m64, i64 8
  %t356 = sitofp i32 2 to double
  store double %t356, ptr %t355, align 8
  %t357 = getelementptr inbounds i8, ptr %m64, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t357, i8 0, i64 16, i1 false)
  store i32 2, ptr %t357, align 4
  %t358 = getelementptr inbounds i8, ptr %t357, i64 8
  %t359 = sitofp i32 1 to double
  store double %t359, ptr %t358, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m65, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m65, i8 0, i64 16, i1 false)
  store i32 1, ptr %m65, align 4
  %t360 = getelementptr inbounds i8, ptr %m65, i64 8
  %t361 = sitofp i32 2 to double
  store double %t361, ptr %t360, align 8
  %t362 = getelementptr inbounds i8, ptr %m65, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t362, i8 0, i64 16, i1 false)
  store i32 2, ptr %t362, align 4
  %t363 = getelementptr inbounds i8, ptr %t362, i64 8
  %t364 = sitofp i32 3 to double
  store double %t364, ptr %t363, align 8
  %t365 = call i64 @"??$all@U?$Pair@UGivenFriend@@@@U1@@@YA_JAEBU?$Pair@UGivenFriend@@@@0@Z"(ptr %m65, ptr %m64)
  %t366 = sext i32 1000003 to i64
  %t367 = srem i64 %t365, %t366
  %t368 = trunc i64 %t367 to i32
  call void @"?in@@YAXH@Z"(i32 %t368)
  store i64 93783000, ptr %v334, align 8
  %t369 = load i64, ptr %v334, align 8
  %t370 = sext i32 1000003 to i64
  %t371 = srem i64 %t369, %t370
  %t372 = trunc i64 %t371 to i32
  call void @"?in@@YAXH@Z"(i32 %t372)
  call void @llvm.memset.p0.i64(ptr align 4 %m66, i8 0, i64 8, i1 false)
  %t373 = trunc i32 1 to i8
  %t374 = load i8, ptr %m66, align 1
  %t375 = and i8 %t374, -8
  %t376 = and i8 %t373, 7
  %t377 = shl i8 %t376, 0
  %t378 = or i8 %t375, %t377
  store i8 %t378, ptr %m66, align 1
  %t379 = sub nsw i32 0, 2
  %t380 = trunc i32 %t379 to i8
  %t381 = load i8, ptr %m66, align 1
  %t382 = and i8 %t381, -249
  %t383 = and i8 %t380, 31
  %t384 = shl i8 %t383, 3
  %t385 = or i8 %t382, %t384
  store i8 %t385, ptr %m66, align 1
  %t386 = getelementptr inbounds i8, ptr %m66, i64 1
  %t387 = trunc i32 3 to i24
  %t388 = load i24, ptr %t386, align 1
  %t389 = and i24 %t388, -16777201
  %t390 = and i24 %t387, 1048575
  %t391 = shl i24 %t390, 4
  %t392 = or i24 %t389, %t391
  store i24 %t392, ptr %t386, align 1
  %t393 = getelementptr inbounds i8, ptr %m66, i64 4
  %t394 = zext i1 true to i8
  %t395 = load i8, ptr %t393, align 1
  %t396 = and i8 %t395, -2
  %t397 = and i8 %t394, 1
  %t398 = shl i8 %t397, 0
  %t399 = or i8 %t396, %t398
  store i8 %t399, ptr %t393, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m67, i8 0, i64 8, i1 false)
  %t400 = trunc i32 1 to i8
  %t401 = load i8, ptr %m67, align 1
  %t402 = and i8 %t401, -8
  %t403 = and i8 %t400, 7
  %t404 = shl i8 %t403, 0
  %t405 = or i8 %t402, %t404
  store i8 %t405, ptr %m67, align 1
  %t406 = sub nsw i32 0, 2
  %t407 = trunc i32 %t406 to i8
  %t408 = load i8, ptr %m67, align 1
  %t409 = and i8 %t408, -249
  %t410 = and i8 %t407, 31
  %t411 = shl i8 %t410, 3
  %t412 = or i8 %t409, %t411
  store i8 %t412, ptr %m67, align 1
  %t413 = getelementptr inbounds i8, ptr %m67, i64 1
  %t414 = trunc i32 3 to i24
  %t415 = load i24, ptr %t413, align 1
  %t416 = and i24 %t415, -16777201
  %t417 = and i24 %t414, 1048575
  %t418 = shl i24 %t417, 4
  %t419 = or i24 %t416, %t418
  store i24 %t419, ptr %t413, align 1
  %t420 = getelementptr inbounds i8, ptr %m67, i64 4
  %t421 = zext i1 true to i8
  %t422 = load i8, ptr %t420, align 1
  %t423 = and i8 %t422, -2
  %t424 = and i8 %t421, 1
  %t425 = shl i8 %t424, 0
  %t426 = or i8 %t423, %t425
  store i8 %t426, ptr %t420, align 1
  %t427 = call i64 @"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z"(ptr %m67, ptr %m66)
  %t428 = sext i32 1000003 to i64
  %t429 = srem i64 %t427, %t428
  %t430 = trunc i64 %t429 to i32
  call void @"?in@@YAXH@Z"(i32 %t430)
  store i64 81902999, ptr %v335, align 8
  %t431 = load i64, ptr %v335, align 8
  %t432 = sext i32 1000003 to i64
  %t433 = srem i64 %t431, %t432
  %t434 = trunc i64 %t433 to i32
  call void @"?in@@YAXH@Z"(i32 %t434)
  call void @llvm.memset.p0.i64(ptr align 4 %m68, i8 0, i64 8, i1 false)
  %t435 = trunc i32 1 to i8
  %t436 = load i8, ptr %m68, align 1
  %t437 = and i8 %t436, -8
  %t438 = and i8 %t435, 7
  %t439 = shl i8 %t438, 0
  %t440 = or i8 %t437, %t439
  store i8 %t440, ptr %m68, align 1
  %t441 = trunc i32 2 to i8
  %t442 = load i8, ptr %m68, align 1
  %t443 = and i8 %t442, -249
  %t444 = and i8 %t441, 31
  %t445 = shl i8 %t444, 3
  %t446 = or i8 %t443, %t445
  store i8 %t446, ptr %m68, align 1
  %t447 = getelementptr inbounds i8, ptr %m68, i64 1
  %t448 = trunc i32 3 to i24
  %t449 = load i24, ptr %t447, align 1
  %t450 = and i24 %t449, -16777201
  %t451 = and i24 %t448, 1048575
  %t452 = shl i24 %t451, 4
  %t453 = or i24 %t450, %t452
  store i24 %t453, ptr %t447, align 1
  %t454 = getelementptr inbounds i8, ptr %m68, i64 4
  %t455 = zext i1 true to i8
  %t456 = load i8, ptr %t454, align 1
  %t457 = and i8 %t456, -2
  %t458 = and i8 %t455, 1
  %t459 = shl i8 %t458, 0
  %t460 = or i8 %t457, %t459
  store i8 %t460, ptr %t454, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m69, i8 0, i64 8, i1 false)
  %t461 = trunc i32 1 to i8
  %t462 = load i8, ptr %m69, align 1
  %t463 = and i8 %t462, -8
  %t464 = and i8 %t461, 7
  %t465 = shl i8 %t464, 0
  %t466 = or i8 %t463, %t465
  store i8 %t466, ptr %m69, align 1
  %t467 = sub nsw i32 0, 2
  %t468 = trunc i32 %t467 to i8
  %t469 = load i8, ptr %m69, align 1
  %t470 = and i8 %t469, -249
  %t471 = and i8 %t468, 31
  %t472 = shl i8 %t471, 3
  %t473 = or i8 %t470, %t472
  store i8 %t473, ptr %m69, align 1
  %t474 = getelementptr inbounds i8, ptr %m69, i64 1
  %t475 = trunc i32 3 to i24
  %t476 = load i24, ptr %t474, align 1
  %t477 = and i24 %t476, -16777201
  %t478 = and i24 %t475, 1048575
  %t479 = shl i24 %t478, 4
  %t480 = or i24 %t477, %t479
  store i24 %t480, ptr %t474, align 1
  %t481 = getelementptr inbounds i8, ptr %m69, i64 4
  %t482 = zext i1 true to i8
  %t483 = load i8, ptr %t481, align 1
  %t484 = and i8 %t483, -2
  %t485 = and i8 %t482, 1
  %t486 = shl i8 %t485, 0
  %t487 = or i8 %t484, %t486
  store i8 %t487, ptr %t481, align 1
  %t488 = call i64 @"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z"(ptr %m69, ptr %m68)
  %t489 = sext i32 1000003 to i64
  %t490 = srem i64 %t488, %t489
  %t491 = trunc i64 %t490 to i32
  call void @"?in@@YAXH@Z"(i32 %t491)
  store i64 81383001, ptr %v336, align 8
  %t492 = load i64, ptr %v336, align 8
  %t493 = sext i32 1000003 to i64
  %t494 = srem i64 %t492, %t493
  %t495 = trunc i64 %t494 to i32
  call void @"?in@@YAXH@Z"(i32 %t495)
  call void @llvm.memset.p0.i64(ptr align 4 %m70, i8 0, i64 8, i1 false)
  %t496 = trunc i32 1 to i8
  %t497 = load i8, ptr %m70, align 1
  %t498 = and i8 %t497, -8
  %t499 = and i8 %t496, 7
  %t500 = shl i8 %t499, 0
  %t501 = or i8 %t498, %t500
  store i8 %t501, ptr %m70, align 1
  %t502 = sub nsw i32 0, 2
  %t503 = trunc i32 %t502 to i8
  %t504 = load i8, ptr %m70, align 1
  %t505 = and i8 %t504, -249
  %t506 = and i8 %t503, 31
  %t507 = shl i8 %t506, 3
  %t508 = or i8 %t505, %t507
  store i8 %t508, ptr %m70, align 1
  %t509 = getelementptr inbounds i8, ptr %m70, i64 1
  %t510 = trunc i32 3 to i24
  %t511 = load i24, ptr %t509, align 1
  %t512 = and i24 %t511, -16777201
  %t513 = and i24 %t510, 1048575
  %t514 = shl i24 %t513, 4
  %t515 = or i24 %t512, %t514
  store i24 %t515, ptr %t509, align 1
  %t516 = getelementptr inbounds i8, ptr %m70, i64 4
  %t517 = zext i1 true to i8
  %t518 = load i8, ptr %t516, align 1
  %t519 = and i8 %t518, -2
  %t520 = and i8 %t517, 1
  %t521 = shl i8 %t520, 0
  %t522 = or i8 %t519, %t521
  store i8 %t522, ptr %t516, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m71, i8 0, i64 8, i1 false)
  %t523 = trunc i32 1 to i8
  %t524 = load i8, ptr %m71, align 1
  %t525 = and i8 %t524, -8
  %t526 = and i8 %t523, 7
  %t527 = shl i8 %t526, 0
  %t528 = or i8 %t525, %t527
  store i8 %t528, ptr %m71, align 1
  %t529 = sub nsw i32 0, 2
  %t530 = trunc i32 %t529 to i8
  %t531 = load i8, ptr %m71, align 1
  %t532 = and i8 %t531, -249
  %t533 = and i8 %t530, 31
  %t534 = shl i8 %t533, 3
  %t535 = or i8 %t532, %t534
  store i8 %t535, ptr %m71, align 1
  %t536 = getelementptr inbounds i8, ptr %m71, i64 1
  %t537 = trunc i32 5 to i24
  %t538 = load i24, ptr %t536, align 1
  %t539 = and i24 %t538, -16777201
  %t540 = and i24 %t537, 1048575
  %t541 = shl i24 %t540, 4
  %t542 = or i24 %t539, %t541
  store i24 %t542, ptr %t536, align 1
  %t543 = getelementptr inbounds i8, ptr %m71, i64 4
  %t544 = zext i1 true to i8
  %t545 = load i8, ptr %t543, align 1
  %t546 = and i8 %t545, -2
  %t547 = and i8 %t544, 1
  %t548 = shl i8 %t547, 0
  %t549 = or i8 %t546, %t548
  store i8 %t549, ptr %t543, align 1
  %t550 = call i64 @"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z"(ptr %m71, ptr %m70)
  %t551 = sext i32 1000003 to i64
  %t552 = srem i64 %t550, %t551
  %t553 = trunc i64 %t552 to i32
  call void @"?in@@YAXH@Z"(i32 %t553)
  store i64 81902999, ptr %v337, align 8
  %t554 = load i64, ptr %v337, align 8
  %t555 = sext i32 1000003 to i64
  %t556 = srem i64 %t554, %t555
  %t557 = trunc i64 %t556 to i32
  call void @"?in@@YAXH@Z"(i32 %t557)
  call void @llvm.memset.p0.i64(ptr align 4 %m72, i8 0, i64 8, i1 false)
  %t558 = trunc i32 1 to i8
  %t559 = load i8, ptr %m72, align 1
  %t560 = and i8 %t559, -8
  %t561 = and i8 %t558, 7
  %t562 = shl i8 %t561, 0
  %t563 = or i8 %t560, %t562
  store i8 %t563, ptr %m72, align 1
  %t564 = sub nsw i32 0, 2
  %t565 = trunc i32 %t564 to i8
  %t566 = load i8, ptr %m72, align 1
  %t567 = and i8 %t566, -249
  %t568 = and i8 %t565, 31
  %t569 = shl i8 %t568, 3
  %t570 = or i8 %t567, %t569
  store i8 %t570, ptr %m72, align 1
  %t571 = getelementptr inbounds i8, ptr %m72, i64 1
  %t572 = trunc i32 3 to i24
  %t573 = load i24, ptr %t571, align 1
  %t574 = and i24 %t573, -16777201
  %t575 = and i24 %t572, 1048575
  %t576 = shl i24 %t575, 4
  %t577 = or i24 %t574, %t576
  store i24 %t577, ptr %t571, align 1
  %t578 = getelementptr inbounds i8, ptr %m72, i64 4
  %t579 = zext i1 true to i8
  %t580 = load i8, ptr %t578, align 1
  %t581 = and i8 %t580, -2
  %t582 = and i8 %t579, 1
  %t583 = shl i8 %t582, 0
  %t584 = or i8 %t581, %t583
  store i8 %t584, ptr %t578, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m73, i8 0, i64 8, i1 false)
  %t585 = trunc i32 1 to i8
  %t586 = load i8, ptr %m73, align 1
  %t587 = and i8 %t586, -8
  %t588 = and i8 %t585, 7
  %t589 = shl i8 %t588, 0
  %t590 = or i8 %t587, %t589
  store i8 %t590, ptr %m73, align 1
  %t591 = sub nsw i32 0, 2
  %t592 = trunc i32 %t591 to i8
  %t593 = load i8, ptr %m73, align 1
  %t594 = and i8 %t593, -249
  %t595 = and i8 %t592, 31
  %t596 = shl i8 %t595, 3
  %t597 = or i8 %t594, %t596
  store i8 %t597, ptr %m73, align 1
  %t598 = getelementptr inbounds i8, ptr %m73, i64 1
  %t599 = trunc i32 3 to i24
  %t600 = load i24, ptr %t598, align 1
  %t601 = and i24 %t600, -16777201
  %t602 = and i24 %t599, 1048575
  %t603 = shl i24 %t602, 4
  %t604 = or i24 %t601, %t603
  store i24 %t604, ptr %t598, align 1
  %t605 = getelementptr inbounds i8, ptr %m73, i64 4
  %t606 = zext i1 false to i8
  %t607 = load i8, ptr %t605, align 1
  %t608 = and i8 %t607, -2
  %t609 = and i8 %t606, 1
  %t610 = shl i8 %t609, 0
  %t611 = or i8 %t608, %t610
  store i8 %t611, ptr %t605, align 1
  %t612 = call i64 @"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z"(ptr %m73, ptr %m72)
  %t613 = sext i32 1000003 to i64
  %t614 = srem i64 %t612, %t613
  %t615 = trunc i64 %t614 to i32
  call void @"?in@@YAXH@Z"(i32 %t615)
  %t616 = call ptr @"??0Left@@QEAA@HH@Z"(ptr %v338, i32 1, i32 2, i32 1)
  %t617 = call ptr @"??0Left@@QEAA@HH@Z"(ptr %v339, i32 1, i32 3, i32 1)
  %t618 = call ptr @"??0Left@@QEAA@HH@Z"(ptr %v340, i32 2, i32 1, i32 1)
  %t619 = call i64 @"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z"(ptr %v338, ptr %v339)
  %t620 = sext i32 1000003 to i64
  %t621 = srem i64 %t619, %t620
  %t622 = trunc i64 %t621 to i32
  call void @"?in@@YAXH@Z"(i32 %t622)
  %t623 = call i64 @"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z"(ptr %v340, ptr %v339)
  %t624 = sext i32 1000003 to i64
  %t625 = srem i64 %t623, %t624
  %t626 = trunc i64 %t625 to i32
  call void @"?in@@YAXH@Z"(i32 %t626)
  %t627 = call i64 @"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z"(ptr %v338, ptr %v338)
  %t628 = sext i32 1000003 to i64
  %t629 = srem i64 %t627, %t628
  %t630 = trunc i64 %t629 to i32
  call void @"?in@@YAXH@Z"(i32 %t630)
  %t631 = call ptr @"??0Joined@@QEAA@HHH@Z"(ptr %v341, i32 1, i32 2, i32 3, i32 1)
  %t632 = call ptr @"??0Joined@@QEAA@HHH@Z"(ptr %v342, i32 1, i32 2, i32 4, i32 1)
  %t633 = call ptr @"??0Joined@@QEAA@HHH@Z"(ptr %v343, i32 2, i32 2, i32 3, i32 1)
  %t634 = call zeroext i1 @"??8Joined@@QEBA_NAEBU0@@Z"(ptr %v341, ptr %v342)
  %t635 = zext i1 %t634 to i32
  call void @"?in@@YAXH@Z"(i32 %t635)
  %t636 = call zeroext i1 @"??8Joined@@QEBA_NAEBU0@@Z"(ptr %v341, ptr %v343)
  %t637 = zext i1 %t636 to i32
  call void @"?in@@YAXH@Z"(i32 %t637)
  %t638 = call zeroext i1 @"??8Joined@@QEBA_NAEBU0@@Z"(ptr %v341, ptr %v341)
  %t639 = zext i1 %t638 to i32
  call void @"?in@@YAXH@Z"(i32 %t639)
  %t640 = call zeroext i1 @"??8Joined@@QEBA_NAEBU0@@Z"(ptr %v341, ptr %v342)
  %t641 = xor i1 %t640, true
  %t642 = zext i1 %t641 to i32
  call void @"?in@@YAXH@Z"(i32 %t642)
  %t643 = getelementptr inbounds i8, ptr %v341, i64 8
  store ptr %t643, ptr %v344, align 8
  %t644 = getelementptr inbounds i8, ptr %v343, i64 8
  store ptr %t644, ptr %v345, align 8
  %t645 = load ptr, ptr %v345, align 8
  %t646 = load ptr, ptr %v344, align 8
  %t647 = call i64 @"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z"(ptr %t646, ptr %t645)
  %t648 = sext i32 1000003 to i64
  %t649 = srem i64 %t647, %t648
  %t650 = trunc i64 %t649 to i32
  call void @"?in@@YAXH@Z"(i32 %t650)
  call void @llvm.memset.p0.i64(ptr align 4 %v346, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v346, i8 0, i64 16, i1 false)
  store i32 3, ptr %v346, align 4
  %t651 = getelementptr inbounds i8, ptr %v346, i64 4
  store i32 1, ptr %t651, align 4
  %t652 = getelementptr inbounds i8, ptr %v346, i64 8
  store i32 4, ptr %t652, align 4
  %t653 = getelementptr inbounds i8, ptr %v346, i64 12
  store i32 1, ptr %t653, align 4
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %v346, ptr sret([8 x i8]) align 8 %m74)
  call void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %v346, ptr sret([8 x i8]) align 8 %m75)
  br label %L1
L1:
  %t654 = load ptr, ptr %m74, align 8
  %t655 = load ptr, ptr %m75, align 8
  %t656 = icmp eq ptr %t654, %t655
  br i1 %t656, label %L7, label %L5
L7:
  store i8 1, ptr %m76, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m76, align 1
  br label %L6
  br label %L6
L6:
  %t657 = load i8, ptr %m76, align 1
  %t658 = icmp ne i8 %t657, 0
  %t659 = xor i1 %t658, true
  br i1 %t659, label %L2, label %L4
L2:
  %t660 = call i32 @"??DIt@@QEBAHXZ"(ptr %m74)
  store i32 %t660, ptr %v347, align 4
  %t661 = load i32, ptr %v347, align 4
  call void @"?in@@YAXH@Z"(i32 %t661)
  br label %L3
L3:
  %t662 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m74)
  br label %L1
L4:
  %t663 = load i32, ptr @"?h@@3IA", align 4
  %t664 = and i32 %t663, 2147483647
  ret i32 %t664
}

define linkonce_odr dso_local void @"?in@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v92, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3IA", align 4
  ret void
}

$"?in@@YAXH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UWeak@@U1@@@YA_JAEBUWeak@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = load i32, ptr %t8, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  %t14 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t3, %t15
  store i64 %t16, ptr %v110, align 8
  %t17 = load i64, ptr %v110, align 8
  %t18 = sext i32 5 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load ptr, ptr %v106, align 8
  %t21 = load ptr, ptr %v107, align 8
  %t22 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t20, ptr %t21)
  br i1 %t22, label %L7, label %L5
L7:
  %t23 = getelementptr inbounds i8, ptr %t20, i64 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = load i32, ptr %t23, align 4
  %t26 = load i32, ptr %t24, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t28 = load i8, ptr %m1, align 1
  %t29 = icmp eq i8 %t28, 0
  %t30 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t29)
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t19, %t31
  store i64 %t32, ptr %v110, align 8
  %t33 = load i64, ptr %v110, align 8
  %t34 = sext i32 5 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = load ptr, ptr %v106, align 8
  %t37 = load ptr, ptr %v107, align 8
  call void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t36, ptr sret([1 x i8]) align 1 %m2, ptr %t37)
  %t39 = load i8, ptr %m2, align 1
  %t38 = icmp eq i8 %t39, -1
  %t40 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t38)
  %t41 = sext i32 %t40 to i64
  %t42 = add nsw i64 %t35, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  %t44 = sext i32 5 to i64
  %t45 = mul nsw i64 %t43, %t44
  %t46 = load ptr, ptr %v106, align 8
  %t47 = load ptr, ptr %v107, align 8
  call void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t46, ptr sret([1 x i8]) align 1 %m3, ptr %t47)
  %t49 = load i8, ptr %m3, align 1
  %t48 = icmp eq i8 %t49, 1
  %t50 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t48)
  %t51 = sext i32 %t50 to i64
  %t52 = add nsw i64 %t45, %t51
  store i64 %t52, ptr %v110, align 8
  %t53 = load i64, ptr %v110, align 8
  %t54 = sext i32 5 to i64
  %t55 = mul nsw i64 %t53, %t54
  %t56 = load ptr, ptr %v106, align 8
  %t57 = load ptr, ptr %v107, align 8
  call void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t56, ptr sret([1 x i8]) align 1 %m4, ptr %t57)
  %t59 = load i8, ptr %m4, align 1
  %t60 = add i8 %t59, 1
  %t58 = icmp ult i8 %t60, 2
  %t61 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t58)
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t55, %t62
  store i64 %t63, ptr %v110, align 8
  %t64 = load i64, ptr %v110, align 8
  %t65 = sext i32 5 to i64
  %t66 = mul nsw i64 %t64, %t65
  %t67 = load ptr, ptr %v106, align 8
  %t68 = load ptr, ptr %v107, align 8
  call void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t67, ptr sret([1 x i8]) align 1 %m5, ptr %t68)
  %t70 = load i8, ptr %m5, align 1
  %t71 = add i8 %t70, 0
  %t69 = icmp ult i8 %t71, 2
  %t72 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t69)
  %t73 = sext i32 %t72 to i64
  %t74 = add nsw i64 %t66, %t73
  store i64 %t74, ptr %v110, align 8
  %t75 = load i64, ptr %v110, align 8
  %t76 = sext i32 5000 to i64
  %t77 = mul nsw i64 %t75, %t76
  %t78 = load ptr, ptr %v106, align 8
  %t79 = load ptr, ptr %v107, align 8
  call void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t78, ptr sret([1 x i8]) align 1 %m6, ptr %t79)
  %t80 = load i8, ptr %m6, align 1
  %t81 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t80)
  %t82 = sext i32 %t81 to i64
  %t83 = add nsw i64 %t77, %t82
  store i64 %t83, ptr %v110, align 8
  %t84 = load i64, ptr %v110, align 8
  ret i64 %t84
}

$"??$all@UWeak@@U1@@@YA_JAEBUWeak@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UPartial@@U1@@@YA_JAEBUPartial@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t7, ptr %t8)
  br i1 %t9, label %L4, label %L1
L4:
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = getelementptr inbounds i8, ptr %t5, i64 8
  %t12 = load double, ptr %t10, align 8
  %t13 = load double, ptr %t11, align 8
  %t14 = fcmp oeq double %t12, %t13
  br i1 %t14, label %L5, label %L1
L5:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t15 = load i8, ptr %m0, align 1
  %t16 = icmp ne i8 %t15, 0
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t3, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load ptr, ptr %v107, align 8
  %t25 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t23, ptr %t24)
  br i1 %t25, label %L8, label %L6
L8:
  %t26 = getelementptr inbounds i8, ptr %t23, i64 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 4
  %t28 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t26, ptr %t27)
  br i1 %t28, label %L9, label %L6
L9:
  %t29 = getelementptr inbounds i8, ptr %t23, i64 8
  %t30 = getelementptr inbounds i8, ptr %t24, i64 8
  %t31 = load double, ptr %t29, align 8
  %t32 = load double, ptr %t30, align 8
  %t33 = fcmp oeq double %t31, %t32
  br i1 %t33, label %L10, label %L6
L10:
  store i8 1, ptr %m1, align 1
  br label %L7
  br label %L6
L6:
  store i8 0, ptr %m1, align 1
  br label %L7
  br label %L7
L7:
  %t34 = load i8, ptr %m1, align 1
  %t35 = icmp eq i8 %t34, 0
  %t36 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t35)
  %t37 = sext i32 %t36 to i64
  %t38 = add nsw i64 %t22, %t37
  store i64 %t38, ptr %v110, align 8
  %t39 = load i64, ptr %v110, align 8
  %t40 = sext i32 5 to i64
  %t41 = mul nsw i64 %t39, %t40
  %t42 = load ptr, ptr %v106, align 8
  %t43 = load ptr, ptr %v107, align 8
  call void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t42, ptr sret([1 x i8]) align 1 %m2, ptr %t43)
  %t45 = load i8, ptr %m2, align 1
  %t44 = icmp eq i8 %t45, -1
  %t46 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t44)
  %t47 = sext i32 %t46 to i64
  %t48 = add nsw i64 %t41, %t47
  store i64 %t48, ptr %v110, align 8
  %t49 = load i64, ptr %v110, align 8
  %t50 = sext i32 5 to i64
  %t51 = mul nsw i64 %t49, %t50
  %t52 = load ptr, ptr %v106, align 8
  %t53 = load ptr, ptr %v107, align 8
  call void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t52, ptr sret([1 x i8]) align 1 %m3, ptr %t53)
  %t55 = load i8, ptr %m3, align 1
  %t54 = icmp eq i8 %t55, 1
  %t56 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t57 = sext i32 %t56 to i64
  %t58 = add nsw i64 %t51, %t57
  store i64 %t58, ptr %v110, align 8
  %t59 = load i64, ptr %v110, align 8
  %t60 = sext i32 5 to i64
  %t61 = mul nsw i64 %t59, %t60
  %t62 = load ptr, ptr %v106, align 8
  %t63 = load ptr, ptr %v107, align 8
  call void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t62, ptr sret([1 x i8]) align 1 %m4, ptr %t63)
  %t65 = load i8, ptr %m4, align 1
  %t66 = add i8 %t65, 1
  %t64 = icmp ult i8 %t66, 2
  %t67 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t64)
  %t68 = sext i32 %t67 to i64
  %t69 = add nsw i64 %t61, %t68
  store i64 %t69, ptr %v110, align 8
  %t70 = load i64, ptr %v110, align 8
  %t71 = sext i32 5 to i64
  %t72 = mul nsw i64 %t70, %t71
  %t73 = load ptr, ptr %v106, align 8
  %t74 = load ptr, ptr %v107, align 8
  call void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t73, ptr sret([1 x i8]) align 1 %m5, ptr %t74)
  %t76 = load i8, ptr %m5, align 1
  %t77 = add i8 %t76, 0
  %t75 = icmp ult i8 %t77, 2
  %t78 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t75)
  %t79 = sext i32 %t78 to i64
  %t80 = add nsw i64 %t72, %t79
  store i64 %t80, ptr %v110, align 8
  %t81 = load i64, ptr %v110, align 8
  %t82 = sext i32 5000 to i64
  %t83 = mul nsw i64 %t81, %t82
  %t84 = load ptr, ptr %v106, align 8
  %t85 = load ptr, ptr %v107, align 8
  call void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t84, ptr sret([1 x i8]) align 1 %m6, ptr %t85)
  %t86 = load i8, ptr %m6, align 1
  %t87 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t86)
  %t88 = sext i32 %t87 to i64
  %t89 = add nsw i64 %t83, %t88
  store i64 %t89, ptr %v110, align 8
  %t90 = load i64, ptr %v110, align 8
  ret i64 %t90
}

$"??$all@UPartial@@U1@@@YA_JAEBUPartial@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UDeleted@@U1@@@YA_JAEBUDeleted@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t7 = load i8, ptr %m0, align 1
  %t8 = icmp ne i8 %t7, 0
  %t9 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t8)
  %t10 = sext i32 %t9 to i64
  %t11 = add nsw i64 %t3, %t10
  store i64 %t11, ptr %v110, align 8
  %t12 = load i64, ptr %v110, align 8
  %t13 = sext i32 5 to i64
  %t14 = mul nsw i64 %t12, %t13
  %t15 = load ptr, ptr %v106, align 8
  %t16 = load ptr, ptr %v107, align 8
  %t17 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t15, ptr %t16)
  br i1 %t17, label %L6, label %L4
L6:
  store i8 1, ptr %m1, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m1, align 1
  br label %L5
  br label %L5
L5:
  %t18 = load i8, ptr %m1, align 1
  %t19 = icmp eq i8 %t18, 0
  %t20 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t19)
  %t21 = sext i32 %t20 to i64
  %t22 = add nsw i64 %t14, %t21
  store i64 %t22, ptr %v110, align 8
  %t23 = load i64, ptr %v110, align 8
  %t24 = sext i32 5 to i64
  %t25 = mul nsw i64 %t23, %t24
  %t26 = sext i32 2 to i64
  %t27 = add nsw i64 %t25, %t26
  store i64 %t27, ptr %v110, align 8
  %t28 = load i64, ptr %v110, align 8
  %t29 = sext i32 5 to i64
  %t30 = mul nsw i64 %t28, %t29
  %t31 = sext i32 2 to i64
  %t32 = add nsw i64 %t30, %t31
  store i64 %t32, ptr %v110, align 8
  %t33 = load i64, ptr %v110, align 8
  %t34 = sext i32 5 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = sext i32 2 to i64
  %t37 = add nsw i64 %t35, %t36
  store i64 %t37, ptr %v110, align 8
  %t38 = load i64, ptr %v110, align 8
  %t39 = sext i32 5 to i64
  %t40 = mul nsw i64 %t38, %t39
  %t41 = sext i32 2 to i64
  %t42 = add nsw i64 %t40, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  %t44 = sext i32 5000 to i64
  %t45 = mul nsw i64 %t43, %t44
  store i64 %t45, ptr %v110, align 8
  %t46 = load i64, ptr %v110, align 8
  ret i64 %t46
}

$"??$all@UDeleted@@U1@@@YA_JAEBUDeleted@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UEqual@@U1@@@YA_JAEBUEqual@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = call zeroext i1 @"??8@YA_NAEBUEqual@@0@Z"(ptr %t5, ptr %t4)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v107, align 8
  %t14 = load ptr, ptr %v106, align 8
  %t15 = call zeroext i1 @"??8@YA_NAEBUEqual@@0@Z"(ptr %t14, ptr %t13)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = sext i32 2 to i64
  %t24 = add nsw i64 %t22, %t23
  store i64 %t24, ptr %v110, align 8
  %t25 = load i64, ptr %v110, align 8
  %t26 = sext i32 5 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = sext i32 2 to i64
  %t29 = add nsw i64 %t27, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = sext i32 2 to i64
  %t34 = add nsw i64 %t32, %t33
  store i64 %t34, ptr %v110, align 8
  %t35 = load i64, ptr %v110, align 8
  %t36 = sext i32 5 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = sext i32 2 to i64
  %t39 = add nsw i64 %t37, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5000 to i64
  %t42 = mul nsw i64 %t40, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  ret i64 %t43
}

$"??$all@UEqual@@U1@@@YA_JAEBUEqual@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UByValue@@U1@@@YA_JAEBUByValue@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 12, i1 false)
  %t5 = load ptr, ptr %v106, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t5, i64 12, i1 false)
  %t6 = call zeroext i1 @"??8@YA_NUByValue@@0@Z"(ptr %m1, ptr %m0)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v107, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t13, i64 12, i1 false)
  %t14 = load ptr, ptr %v106, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t14, i64 12, i1 false)
  %t15 = call zeroext i1 @"??8@YA_NUByValue@@0@Z"(ptr %m3, ptr %m2)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = sext i32 2 to i64
  %t24 = add nsw i64 %t22, %t23
  store i64 %t24, ptr %v110, align 8
  %t25 = load i64, ptr %v110, align 8
  %t26 = sext i32 5 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = sext i32 2 to i64
  %t29 = add nsw i64 %t27, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = sext i32 2 to i64
  %t34 = add nsw i64 %t32, %t33
  store i64 %t34, ptr %v110, align 8
  %t35 = load i64, ptr %v110, align 8
  %t36 = sext i32 5 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = sext i32 2 to i64
  %t39 = add nsw i64 %t37, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5000 to i64
  %t42 = mul nsw i64 %t40, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  ret i64 %t43
}

$"??$all@UByValue@@U1@@@YA_JAEBUByValue@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UNamed@@U1@@@YA_JAEBUNamed@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = load i32, ptr %t8, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  %t14 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t3, %t15
  store i64 %t16, ptr %v110, align 8
  %t17 = load i64, ptr %v110, align 8
  %t18 = sext i32 5 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load ptr, ptr %v106, align 8
  %t21 = load ptr, ptr %v107, align 8
  %t22 = call zeroext i1 @"??9Named@@QEBA_NAEBU0@@Z"(ptr %t20, ptr %t21)
  %t23 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t22)
  %t24 = sext i32 %t23 to i64
  %t25 = add nsw i64 %t19, %t24
  store i64 %t25, ptr %v110, align 8
  %t26 = load i64, ptr %v110, align 8
  %t27 = sext i32 5 to i64
  %t28 = mul nsw i64 %t26, %t27
  %t29 = load ptr, ptr %v106, align 8
  %t30 = load ptr, ptr %v107, align 8
  %t31 = call zeroext i1 @"??MNamed@@QEBA_NAEBU0@@Z"(ptr %t29, ptr %t30)
  %t32 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t31)
  %t33 = sext i32 %t32 to i64
  %t34 = add nsw i64 %t28, %t33
  store i64 %t34, ptr %v110, align 8
  %t35 = load i64, ptr %v110, align 8
  %t36 = sext i32 5 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = load ptr, ptr %v106, align 8
  %t39 = load ptr, ptr %v107, align 8
  call void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %t38, ptr sret([1 x i8]) align 1 %m1, ptr %t39)
  %t41 = load i8, ptr %m1, align 1
  %t40 = icmp eq i8 %t41, 1
  %t42 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t40)
  %t43 = sext i32 %t42 to i64
  %t44 = add nsw i64 %t37, %t43
  store i64 %t44, ptr %v110, align 8
  %t45 = load i64, ptr %v110, align 8
  %t46 = sext i32 5 to i64
  %t47 = mul nsw i64 %t45, %t46
  %t48 = load ptr, ptr %v106, align 8
  %t49 = load ptr, ptr %v107, align 8
  call void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %t48, ptr sret([1 x i8]) align 1 %m2, ptr %t49)
  %t51 = load i8, ptr %m2, align 1
  %t52 = add i8 %t51, 1
  %t50 = icmp ult i8 %t52, 2
  %t53 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t50)
  %t54 = sext i32 %t53 to i64
  %t55 = add nsw i64 %t47, %t54
  store i64 %t55, ptr %v110, align 8
  %t56 = load i64, ptr %v110, align 8
  %t57 = sext i32 5 to i64
  %t58 = mul nsw i64 %t56, %t57
  %t59 = load ptr, ptr %v106, align 8
  %t60 = load ptr, ptr %v107, align 8
  %t61 = call zeroext i1 @"??PNamed@@QEBA_NAEBU0@@Z"(ptr %t59, ptr %t60)
  %t62 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t61)
  %t63 = sext i32 %t62 to i64
  %t64 = add nsw i64 %t58, %t63
  store i64 %t64, ptr %v110, align 8
  %t65 = load i64, ptr %v110, align 8
  %t66 = sext i32 5000 to i64
  %t67 = mul nsw i64 %t65, %t66
  %t68 = load ptr, ptr %v106, align 8
  %t69 = load ptr, ptr %v107, align 8
  call void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %t68, ptr sret([1 x i8]) align 1 %m3, ptr %t69)
  %t70 = load i8, ptr %m3, align 1
  %t71 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t70)
  %t72 = sext i32 %t71 to i64
  %t73 = add nsw i64 %t67, %t72
  store i64 %t73, ptr %v110, align 8
  %t74 = load i64, ptr %v110, align 8
  ret i64 %t74
}

$"??$all@UNamed@@U1@@@YA_JAEBUNamed@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UOwn@@U1@@@YA_JAEBUOwn@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Own@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v106, align 8
  %t14 = load ptr, ptr %v107, align 8
  %t15 = call zeroext i1 @"??9Own@@QEBA_NAEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t15)
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 %t12, %t17
  store i64 %t18, ptr %v110, align 8
  %t19 = load i64, ptr %v110, align 8
  %t20 = sext i32 5 to i64
  %t21 = mul nsw i64 %t19, %t20
  %t22 = sext i32 2 to i64
  %t23 = add nsw i64 %t21, %t22
  store i64 %t23, ptr %v110, align 8
  %t24 = load i64, ptr %v110, align 8
  %t25 = sext i32 5 to i64
  %t26 = mul nsw i64 %t24, %t25
  %t27 = sext i32 2 to i64
  %t28 = add nsw i64 %t26, %t27
  store i64 %t28, ptr %v110, align 8
  %t29 = load i64, ptr %v110, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = sext i32 2 to i64
  %t33 = add nsw i64 %t31, %t32
  store i64 %t33, ptr %v110, align 8
  %t34 = load i64, ptr %v110, align 8
  %t35 = sext i32 5 to i64
  %t36 = mul nsw i64 %t34, %t35
  %t37 = sext i32 2 to i64
  %t38 = add nsw i64 %t36, %t37
  store i64 %t38, ptr %v110, align 8
  %t39 = load i64, ptr %v110, align 8
  %t40 = sext i32 5000 to i64
  %t41 = mul nsw i64 %t39, %t40
  store i64 %t41, ptr %v110, align 8
  %t42 = load i64, ptr %v110, align 8
  ret i64 %t42
}

$"??$all@UOwn@@U1@@@YA_JAEBUOwn@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UGiven@@U1@@@YA_JAEBUGiven@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = load i32, ptr %t8, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  %t14 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t3, %t15
  store i64 %t16, ptr %v110, align 8
  %t17 = load i64, ptr %v110, align 8
  %t18 = sext i32 5 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load ptr, ptr %v106, align 8
  %t21 = load ptr, ptr %v107, align 8
  %t22 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t20, ptr %t21)
  br i1 %t22, label %L7, label %L5
L7:
  %t23 = getelementptr inbounds i8, ptr %t20, i64 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = load i32, ptr %t23, align 4
  %t26 = load i32, ptr %t24, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t28 = load i8, ptr %m1, align 1
  %t29 = icmp eq i8 %t28, 0
  %t30 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t29)
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t19, %t31
  store i64 %t32, ptr %v110, align 8
  %t33 = load i64, ptr %v110, align 8
  %t34 = sext i32 5 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = load ptr, ptr %v106, align 8
  %t37 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t36, ptr sret([1 x i8]) align 1 %m2, ptr %t37)
  %t39 = load i8, ptr %m2, align 1
  %t38 = icmp eq i8 %t39, -1
  %t40 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t38)
  %t41 = sext i32 %t40 to i64
  %t42 = add nsw i64 %t35, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  %t44 = sext i32 5 to i64
  %t45 = mul nsw i64 %t43, %t44
  %t46 = load ptr, ptr %v106, align 8
  %t47 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t46, ptr sret([1 x i8]) align 1 %m3, ptr %t47)
  %t49 = load i8, ptr %m3, align 1
  %t48 = icmp eq i8 %t49, 1
  %t50 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t48)
  %t51 = sext i32 %t50 to i64
  %t52 = add nsw i64 %t45, %t51
  store i64 %t52, ptr %v110, align 8
  %t53 = load i64, ptr %v110, align 8
  %t54 = sext i32 5 to i64
  %t55 = mul nsw i64 %t53, %t54
  %t56 = load ptr, ptr %v106, align 8
  %t57 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t56, ptr sret([1 x i8]) align 1 %m4, ptr %t57)
  %t59 = load i8, ptr %m4, align 1
  %t60 = add i8 %t59, 1
  %t58 = icmp ult i8 %t60, 2
  %t61 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t58)
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t55, %t62
  store i64 %t63, ptr %v110, align 8
  %t64 = load i64, ptr %v110, align 8
  %t65 = sext i32 5 to i64
  %t66 = mul nsw i64 %t64, %t65
  %t67 = load ptr, ptr %v106, align 8
  %t68 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t67, ptr sret([1 x i8]) align 1 %m5, ptr %t68)
  %t70 = load i8, ptr %m5, align 1
  %t71 = add i8 %t70, 0
  %t69 = icmp ult i8 %t71, 2
  %t72 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t69)
  %t73 = sext i32 %t72 to i64
  %t74 = add nsw i64 %t66, %t73
  store i64 %t74, ptr %v110, align 8
  %t75 = load i64, ptr %v110, align 8
  %t76 = sext i32 5000 to i64
  %t77 = mul nsw i64 %t75, %t76
  %t78 = load ptr, ptr %v106, align 8
  %t79 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t78, ptr sret([1 x i8]) align 1 %m6, ptr %t79)
  %t80 = load i8, ptr %m6, align 1
  %t81 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t80)
  %t82 = sext i32 %t81 to i64
  %t83 = add nsw i64 %t77, %t82
  store i64 %t83, ptr %v110, align 8
  %t84 = load i64, ptr %v110, align 8
  ret i64 %t84
}

$"??$all@UGiven@@U1@@@YA_JAEBUGiven@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UGivenFriend@@U1@@@YA_JAEBUGivenFriend@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %t4, align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L3, label %L1
L3:
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = load double, ptr %t9, align 8
  %t12 = load double, ptr %t10, align 8
  %t13 = fcmp oeq double %t11, %t12
  br i1 %t13, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t14 = load i8, ptr %m0, align 1
  %t15 = icmp ne i8 %t14, 0
  %t16 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t15)
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 %t3, %t17
  store i64 %t18, ptr %v110, align 8
  %t19 = load i64, ptr %v110, align 8
  %t20 = sext i32 5 to i64
  %t21 = mul nsw i64 %t19, %t20
  %t22 = load ptr, ptr %v107, align 8
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = load i32, ptr %t22, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L7, label %L5
L7:
  %t27 = getelementptr inbounds i8, ptr %t23, i64 8
  %t28 = getelementptr inbounds i8, ptr %t22, i64 8
  %t29 = load double, ptr %t27, align 8
  %t30 = load double, ptr %t28, align 8
  %t31 = fcmp oeq double %t29, %t30
  br i1 %t31, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t32 = load i8, ptr %m1, align 1
  %t33 = icmp eq i8 %t32, 0
  %t34 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t33)
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t21, %t35
  store i64 %t36, ptr %v110, align 8
  %t37 = load i64, ptr %v110, align 8
  %t38 = sext i32 5 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = load ptr, ptr %v107, align 8
  %t41 = load ptr, ptr %v106, align 8
  %t42 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t41, ptr %t40)
  store i8 %t42, ptr %m2, align 1
  %t44 = load i8, ptr %m2, align 1
  %t43 = icmp eq i8 %t44, -1
  %t45 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t43)
  %t46 = sext i32 %t45 to i64
  %t47 = add nsw i64 %t39, %t46
  store i64 %t47, ptr %v110, align 8
  %t48 = load i64, ptr %v110, align 8
  %t49 = sext i32 5 to i64
  %t50 = mul nsw i64 %t48, %t49
  %t51 = load ptr, ptr %v107, align 8
  %t52 = load ptr, ptr %v106, align 8
  %t53 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t52, ptr %t51)
  store i8 %t53, ptr %m3, align 1
  %t55 = load i8, ptr %m3, align 1
  %t54 = icmp eq i8 %t55, 1
  %t56 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t57 = sext i32 %t56 to i64
  %t58 = add nsw i64 %t50, %t57
  store i64 %t58, ptr %v110, align 8
  %t59 = load i64, ptr %v110, align 8
  %t60 = sext i32 5 to i64
  %t61 = mul nsw i64 %t59, %t60
  %t62 = load ptr, ptr %v107, align 8
  %t63 = load ptr, ptr %v106, align 8
  %t64 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t63, ptr %t62)
  store i8 %t64, ptr %m4, align 1
  %t66 = load i8, ptr %m4, align 1
  %t67 = add i8 %t66, 1
  %t65 = icmp ult i8 %t67, 2
  %t68 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t65)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t61, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  %t72 = sext i32 5 to i64
  %t73 = mul nsw i64 %t71, %t72
  %t74 = load ptr, ptr %v107, align 8
  %t75 = load ptr, ptr %v106, align 8
  %t76 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t75, ptr %t74)
  store i8 %t76, ptr %m5, align 1
  %t78 = load i8, ptr %m5, align 1
  %t79 = add i8 %t78, 0
  %t77 = icmp ult i8 %t79, 2
  %t80 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t77)
  %t81 = sext i32 %t80 to i64
  %t82 = add nsw i64 %t73, %t81
  store i64 %t82, ptr %v110, align 8
  %t83 = load i64, ptr %v110, align 8
  %t84 = sext i32 5000 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = load ptr, ptr %v107, align 8
  %t87 = load ptr, ptr %v106, align 8
  %t88 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t87, ptr %t86)
  store i8 %t88, ptr %m6, align 1
  %t89 = load i8, ptr %m6, align 1
  %t90 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t89)
  %t91 = sext i32 %t90 to i64
  %t92 = add nsw i64 %t85, %t91
  store i64 %t92, ptr %v110, align 8
  %t93 = load i64, ptr %v110, align 8
  ret i64 %t93
}

$"??$all@UGivenFriend@@U1@@@YA_JAEBUGivenFriend@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UHolds@@U1@@@YA_JAEBUHolds@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Holds@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v106, align 8
  %t14 = load ptr, ptr %v107, align 8
  %t15 = call zeroext i1 @"??8Holds@@QEBA_NAEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = sext i32 2 to i64
  %t24 = add nsw i64 %t22, %t23
  store i64 %t24, ptr %v110, align 8
  %t25 = load i64, ptr %v110, align 8
  %t26 = sext i32 5 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = sext i32 2 to i64
  %t29 = add nsw i64 %t27, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = sext i32 2 to i64
  %t34 = add nsw i64 %t32, %t33
  store i64 %t34, ptr %v110, align 8
  %t35 = load i64, ptr %v110, align 8
  %t36 = sext i32 5 to i64
  %t37 = mul nsw i64 %t35, %t36
  %t38 = sext i32 2 to i64
  %t39 = add nsw i64 %t37, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5000 to i64
  %t42 = mul nsw i64 %t40, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  ret i64 %t43
}

$"??$all@UHolds@@U1@@@YA_JAEBUHolds@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UUnder@@U1@@@YA_JAEBUUnder@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %t4, align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L3, label %L1
L3:
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = load double, ptr %t9, align 8
  %t12 = load double, ptr %t10, align 8
  %t13 = fcmp oeq double %t11, %t12
  br i1 %t13, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t14 = load i8, ptr %m0, align 1
  %t15 = icmp ne i8 %t14, 0
  %t16 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t15)
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 %t3, %t17
  store i64 %t18, ptr %v110, align 8
  %t19 = load i64, ptr %v110, align 8
  %t20 = sext i32 5 to i64
  %t21 = mul nsw i64 %t19, %t20
  %t22 = load ptr, ptr %v107, align 8
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = load i32, ptr %t22, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L7, label %L5
L7:
  %t27 = getelementptr inbounds i8, ptr %t23, i64 8
  %t28 = getelementptr inbounds i8, ptr %t22, i64 8
  %t29 = load double, ptr %t27, align 8
  %t30 = load double, ptr %t28, align 8
  %t31 = fcmp oeq double %t29, %t30
  br i1 %t31, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t32 = load i8, ptr %m1, align 1
  %t33 = icmp eq i8 %t32, 0
  %t34 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t33)
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t21, %t35
  store i64 %t36, ptr %v110, align 8
  %t37 = load i64, ptr %v110, align 8
  %t38 = sext i32 5 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = load ptr, ptr %v107, align 8
  %t41 = load ptr, ptr %v106, align 8
  %t42 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t41, ptr %t40)
  store i8 %t42, ptr %m2, align 1
  %t44 = load i8, ptr %m2, align 1
  %t43 = icmp eq i8 %t44, -1
  %t45 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t43)
  %t46 = sext i32 %t45 to i64
  %t47 = add nsw i64 %t39, %t46
  store i64 %t47, ptr %v110, align 8
  %t48 = load i64, ptr %v110, align 8
  %t49 = sext i32 5 to i64
  %t50 = mul nsw i64 %t48, %t49
  %t51 = load ptr, ptr %v107, align 8
  %t52 = load ptr, ptr %v106, align 8
  %t53 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t52, ptr %t51)
  store i8 %t53, ptr %m3, align 1
  %t55 = load i8, ptr %m3, align 1
  %t54 = icmp eq i8 %t55, 1
  %t56 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t57 = sext i32 %t56 to i64
  %t58 = add nsw i64 %t50, %t57
  store i64 %t58, ptr %v110, align 8
  %t59 = load i64, ptr %v110, align 8
  %t60 = sext i32 5 to i64
  %t61 = mul nsw i64 %t59, %t60
  %t62 = load ptr, ptr %v107, align 8
  %t63 = load ptr, ptr %v106, align 8
  %t64 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t63, ptr %t62)
  store i8 %t64, ptr %m4, align 1
  %t66 = load i8, ptr %m4, align 1
  %t67 = add i8 %t66, 1
  %t65 = icmp ult i8 %t67, 2
  %t68 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t65)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t61, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  %t72 = sext i32 5 to i64
  %t73 = mul nsw i64 %t71, %t72
  %t74 = load ptr, ptr %v107, align 8
  %t75 = load ptr, ptr %v106, align 8
  %t76 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t75, ptr %t74)
  store i8 %t76, ptr %m5, align 1
  %t78 = load i8, ptr %m5, align 1
  %t79 = add i8 %t78, 0
  %t77 = icmp ult i8 %t79, 2
  %t80 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t77)
  %t81 = sext i32 %t80 to i64
  %t82 = add nsw i64 %t73, %t81
  store i64 %t82, ptr %v110, align 8
  %t83 = load i64, ptr %v110, align 8
  %t84 = sext i32 5000 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = load ptr, ptr %v107, align 8
  %t87 = load ptr, ptr %v106, align 8
  %t88 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t87, ptr %t86)
  store i8 %t88, ptr %m6, align 1
  %t89 = load i8, ptr %m6, align 1
  %t90 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t89)
  %t91 = sext i32 %t90 to i64
  %t92 = add nsw i64 %t85, %t91
  store i64 %t92, ptr %v110, align 8
  %t93 = load i64, ptr %v110, align 8
  ret i64 %t93
}

$"??$all@UUnder@@U1@@@YA_JAEBUUnder@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UUnder@@UGivenFriend@@@@YA_JAEBUUnder@@AEBUGivenFriend@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %t4, align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L3, label %L1
L3:
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = load double, ptr %t9, align 8
  %t12 = load double, ptr %t10, align 8
  %t13 = fcmp oeq double %t11, %t12
  br i1 %t13, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t14 = load i8, ptr %m0, align 1
  %t15 = icmp ne i8 %t14, 0
  %t16 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t15)
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 %t3, %t17
  store i64 %t18, ptr %v110, align 8
  %t19 = load i64, ptr %v110, align 8
  %t20 = sext i32 5 to i64
  %t21 = mul nsw i64 %t19, %t20
  %t22 = load ptr, ptr %v107, align 8
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = load i32, ptr %t22, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L7, label %L5
L7:
  %t27 = getelementptr inbounds i8, ptr %t23, i64 8
  %t28 = getelementptr inbounds i8, ptr %t22, i64 8
  %t29 = load double, ptr %t27, align 8
  %t30 = load double, ptr %t28, align 8
  %t31 = fcmp oeq double %t29, %t30
  br i1 %t31, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t32 = load i8, ptr %m1, align 1
  %t33 = icmp eq i8 %t32, 0
  %t34 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t33)
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t21, %t35
  store i64 %t36, ptr %v110, align 8
  %t37 = load i64, ptr %v110, align 8
  %t38 = sext i32 5 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = load ptr, ptr %v107, align 8
  %t41 = load ptr, ptr %v106, align 8
  %t42 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t41, ptr %t40)
  store i8 %t42, ptr %m2, align 1
  %t44 = load i8, ptr %m2, align 1
  %t43 = icmp eq i8 %t44, -1
  %t45 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t43)
  %t46 = sext i32 %t45 to i64
  %t47 = add nsw i64 %t39, %t46
  store i64 %t47, ptr %v110, align 8
  %t48 = load i64, ptr %v110, align 8
  %t49 = sext i32 5 to i64
  %t50 = mul nsw i64 %t48, %t49
  %t51 = load ptr, ptr %v107, align 8
  %t52 = load ptr, ptr %v106, align 8
  %t53 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t52, ptr %t51)
  store i8 %t53, ptr %m3, align 1
  %t55 = load i8, ptr %m3, align 1
  %t54 = icmp eq i8 %t55, 1
  %t56 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t57 = sext i32 %t56 to i64
  %t58 = add nsw i64 %t50, %t57
  store i64 %t58, ptr %v110, align 8
  %t59 = load i64, ptr %v110, align 8
  %t60 = sext i32 5 to i64
  %t61 = mul nsw i64 %t59, %t60
  %t62 = load ptr, ptr %v107, align 8
  %t63 = load ptr, ptr %v106, align 8
  %t64 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t63, ptr %t62)
  store i8 %t64, ptr %m4, align 1
  %t66 = load i8, ptr %m4, align 1
  %t67 = add i8 %t66, 1
  %t65 = icmp ult i8 %t67, 2
  %t68 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t65)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t61, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  %t72 = sext i32 5 to i64
  %t73 = mul nsw i64 %t71, %t72
  %t74 = load ptr, ptr %v107, align 8
  %t75 = load ptr, ptr %v106, align 8
  %t76 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t75, ptr %t74)
  store i8 %t76, ptr %m5, align 1
  %t78 = load i8, ptr %m5, align 1
  %t79 = add i8 %t78, 0
  %t77 = icmp ult i8 %t79, 2
  %t80 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t77)
  %t81 = sext i32 %t80 to i64
  %t82 = add nsw i64 %t73, %t81
  store i64 %t82, ptr %v110, align 8
  %t83 = load i64, ptr %v110, align 8
  %t84 = sext i32 5000 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = load ptr, ptr %v107, align 8
  %t87 = load ptr, ptr %v106, align 8
  %t88 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t87, ptr %t86)
  store i8 %t88, ptr %m6, align 1
  %t89 = load i8, ptr %m6, align 1
  %t90 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t89)
  %t91 = sext i32 %t90 to i64
  %t92 = add nsw i64 %t85, %t91
  store i64 %t92, ptr %v110, align 8
  %t93 = load i64, ptr %v110, align 8
  ret i64 %t93
}

$"??$all@UUnder@@UGivenFriend@@@@YA_JAEBUUnder@@AEBUGivenFriend@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UGivenFriend@@UUnder@@@@YA_JAEBUGivenFriend@@AEBUUnder@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %t4, align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L3, label %L1
L3:
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = load double, ptr %t9, align 8
  %t12 = load double, ptr %t10, align 8
  %t13 = fcmp oeq double %t11, %t12
  br i1 %t13, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t14 = load i8, ptr %m0, align 1
  %t15 = icmp ne i8 %t14, 0
  %t16 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t15)
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 %t3, %t17
  store i64 %t18, ptr %v110, align 8
  %t19 = load i64, ptr %v110, align 8
  %t20 = sext i32 5 to i64
  %t21 = mul nsw i64 %t19, %t20
  %t22 = load ptr, ptr %v107, align 8
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = load i32, ptr %t22, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L7, label %L5
L7:
  %t27 = getelementptr inbounds i8, ptr %t23, i64 8
  %t28 = getelementptr inbounds i8, ptr %t22, i64 8
  %t29 = load double, ptr %t27, align 8
  %t30 = load double, ptr %t28, align 8
  %t31 = fcmp oeq double %t29, %t30
  br i1 %t31, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t32 = load i8, ptr %m1, align 1
  %t33 = icmp eq i8 %t32, 0
  %t34 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t33)
  %t35 = sext i32 %t34 to i64
  %t36 = add nsw i64 %t21, %t35
  store i64 %t36, ptr %v110, align 8
  %t37 = load i64, ptr %v110, align 8
  %t38 = sext i32 5 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = load ptr, ptr %v107, align 8
  %t41 = load ptr, ptr %v106, align 8
  %t42 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t41, ptr %t40)
  store i8 %t42, ptr %m2, align 1
  %t44 = load i8, ptr %m2, align 1
  %t43 = icmp eq i8 %t44, -1
  %t45 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t43)
  %t46 = sext i32 %t45 to i64
  %t47 = add nsw i64 %t39, %t46
  store i64 %t47, ptr %v110, align 8
  %t48 = load i64, ptr %v110, align 8
  %t49 = sext i32 5 to i64
  %t50 = mul nsw i64 %t48, %t49
  %t51 = load ptr, ptr %v107, align 8
  %t52 = load ptr, ptr %v106, align 8
  %t53 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t52, ptr %t51)
  store i8 %t53, ptr %m3, align 1
  %t55 = load i8, ptr %m3, align 1
  %t54 = icmp eq i8 %t55, 1
  %t56 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t57 = sext i32 %t56 to i64
  %t58 = add nsw i64 %t50, %t57
  store i64 %t58, ptr %v110, align 8
  %t59 = load i64, ptr %v110, align 8
  %t60 = sext i32 5 to i64
  %t61 = mul nsw i64 %t59, %t60
  %t62 = load ptr, ptr %v107, align 8
  %t63 = load ptr, ptr %v106, align 8
  %t64 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t63, ptr %t62)
  store i8 %t64, ptr %m4, align 1
  %t66 = load i8, ptr %m4, align 1
  %t67 = add i8 %t66, 1
  %t65 = icmp ult i8 %t67, 2
  %t68 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t65)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t61, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  %t72 = sext i32 5 to i64
  %t73 = mul nsw i64 %t71, %t72
  %t74 = load ptr, ptr %v107, align 8
  %t75 = load ptr, ptr %v106, align 8
  %t76 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t75, ptr %t74)
  store i8 %t76, ptr %m5, align 1
  %t78 = load i8, ptr %m5, align 1
  %t79 = add i8 %t78, 0
  %t77 = icmp ult i8 %t79, 2
  %t80 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t77)
  %t81 = sext i32 %t80 to i64
  %t82 = add nsw i64 %t73, %t81
  store i64 %t82, ptr %v110, align 8
  %t83 = load i64, ptr %v110, align 8
  %t84 = sext i32 5000 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = load ptr, ptr %v107, align 8
  %t87 = load ptr, ptr %v106, align 8
  %t88 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t87, ptr %t86)
  store i8 %t88, ptr %m6, align 1
  %t89 = load i8, ptr %m6, align 1
  %t90 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t89)
  %t91 = sext i32 %t90 to i64
  %t92 = add nsw i64 %t85, %t91
  store i64 %t92, ptr %v110, align 8
  %t93 = load i64, ptr %v110, align 8
  ret i64 %t93
}

$"??$all@UGivenFriend@@UUnder@@@@YA_JAEBUGivenFriend@@AEBUUnder@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UBoth@@U1@@@YA_JAEBUBoth@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Both@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v106, align 8
  %t14 = load ptr, ptr %v107, align 8
  %t15 = call zeroext i1 @"??8Both@@QEBA_NAEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t23, ptr sret([1 x i8]) align 1 %m0, ptr %t24)
  %t26 = load i8, ptr %m0, align 1
  %t25 = icmp eq i8 %t26, -1
  %t27 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t28 = sext i32 %t27 to i64
  %t29 = add nsw i64 %t22, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = load ptr, ptr %v106, align 8
  %t34 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t33, ptr sret([1 x i8]) align 1 %m1, ptr %t34)
  %t36 = load i8, ptr %m1, align 1
  %t35 = icmp eq i8 %t36, 1
  %t37 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t35)
  %t38 = sext i32 %t37 to i64
  %t39 = add nsw i64 %t32, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5 to i64
  %t42 = mul nsw i64 %t40, %t41
  %t43 = load ptr, ptr %v106, align 8
  %t44 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t43, ptr sret([1 x i8]) align 1 %m2, ptr %t44)
  %t46 = load i8, ptr %m2, align 1
  %t47 = add i8 %t46, 1
  %t45 = icmp ult i8 %t47, 2
  %t48 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t45)
  %t49 = sext i32 %t48 to i64
  %t50 = add nsw i64 %t42, %t49
  store i64 %t50, ptr %v110, align 8
  %t51 = load i64, ptr %v110, align 8
  %t52 = sext i32 5 to i64
  %t53 = mul nsw i64 %t51, %t52
  %t54 = load ptr, ptr %v106, align 8
  %t55 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t54, ptr sret([1 x i8]) align 1 %m3, ptr %t55)
  %t57 = load i8, ptr %m3, align 1
  %t58 = add i8 %t57, 0
  %t56 = icmp ult i8 %t58, 2
  %t59 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t56)
  %t60 = sext i32 %t59 to i64
  %t61 = add nsw i64 %t53, %t60
  store i64 %t61, ptr %v110, align 8
  %t62 = load i64, ptr %v110, align 8
  %t63 = sext i32 5000 to i64
  %t64 = mul nsw i64 %t62, %t63
  %t65 = load ptr, ptr %v106, align 8
  %t66 = load ptr, ptr %v107, align 8
  call void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %t65, ptr sret([1 x i8]) align 1 %m4, ptr %t66)
  %t67 = load i8, ptr %m4, align 1
  %t68 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t67)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t64, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  ret i64 %t71
}

$"??$all@UBoth@@U1@@@YA_JAEBUBoth@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UNearer@@U1@@@YA_JAEBUNearer@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = load i32, ptr %t8, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  %t14 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t3, %t15
  store i64 %t16, ptr %v110, align 8
  %t17 = load i64, ptr %v110, align 8
  %t18 = sext i32 5 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load ptr, ptr %v106, align 8
  %t21 = load ptr, ptr %v107, align 8
  %t22 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t20, ptr %t21)
  br i1 %t22, label %L7, label %L5
L7:
  %t23 = getelementptr inbounds i8, ptr %t20, i64 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = load i32, ptr %t23, align 4
  %t26 = load i32, ptr %t24, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t28 = load i8, ptr %m1, align 1
  %t29 = icmp eq i8 %t28, 0
  %t30 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t29)
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t19, %t31
  store i64 %t32, ptr %v110, align 8
  %t33 = load i64, ptr %v110, align 8
  %t34 = sext i32 5 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = load ptr, ptr %v106, align 8
  %t37 = load ptr, ptr %v107, align 8
  call void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t36, ptr sret([1 x i8]) align 1 %m2, ptr %t37)
  %t39 = load i8, ptr %m2, align 1
  %t38 = icmp eq i8 %t39, -1
  %t40 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t38)
  %t41 = sext i32 %t40 to i64
  %t42 = add nsw i64 %t35, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  %t44 = sext i32 5 to i64
  %t45 = mul nsw i64 %t43, %t44
  %t46 = load ptr, ptr %v106, align 8
  %t47 = load ptr, ptr %v107, align 8
  call void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t46, ptr sret([1 x i8]) align 1 %m3, ptr %t47)
  %t49 = load i8, ptr %m3, align 1
  %t48 = icmp eq i8 %t49, 1
  %t50 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t48)
  %t51 = sext i32 %t50 to i64
  %t52 = add nsw i64 %t45, %t51
  store i64 %t52, ptr %v110, align 8
  %t53 = load i64, ptr %v110, align 8
  %t54 = sext i32 5 to i64
  %t55 = mul nsw i64 %t53, %t54
  %t56 = load ptr, ptr %v106, align 8
  %t57 = load ptr, ptr %v107, align 8
  call void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t56, ptr sret([1 x i8]) align 1 %m4, ptr %t57)
  %t59 = load i8, ptr %m4, align 1
  %t60 = add i8 %t59, 1
  %t58 = icmp ult i8 %t60, 2
  %t61 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t58)
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t55, %t62
  store i64 %t63, ptr %v110, align 8
  %t64 = load i64, ptr %v110, align 8
  %t65 = sext i32 5 to i64
  %t66 = mul nsw i64 %t64, %t65
  %t67 = load ptr, ptr %v106, align 8
  %t68 = load ptr, ptr %v107, align 8
  call void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t67, ptr sret([1 x i8]) align 1 %m5, ptr %t68)
  %t70 = load i8, ptr %m5, align 1
  %t71 = add i8 %t70, 0
  %t69 = icmp ult i8 %t71, 2
  %t72 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t69)
  %t73 = sext i32 %t72 to i64
  %t74 = add nsw i64 %t66, %t73
  store i64 %t74, ptr %v110, align 8
  %t75 = load i64, ptr %v110, align 8
  %t76 = sext i32 5000 to i64
  %t77 = mul nsw i64 %t75, %t76
  %t78 = load ptr, ptr %v106, align 8
  %t79 = load ptr, ptr %v107, align 8
  call void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t78, ptr sret([1 x i8]) align 1 %m6, ptr %t79)
  %t80 = load i8, ptr %m6, align 1
  %t81 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t80)
  %t82 = sext i32 %t81 to i64
  %t83 = add nsw i64 %t77, %t82
  store i64 %t83, ptr %v110, align 8
  %t84 = load i64, ptr %v110, align 8
  ret i64 %t84
}

$"??$all@UNearer@@U1@@@YA_JAEBUNearer@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UNearer@@UBase@@@@YA_JAEBUNearer@@AEBUBase@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v107, align 8
  %t5 = load ptr, ptr %v106, align 8
  %t6 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t5, ptr %t4)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v107, align 8
  %t14 = load ptr, ptr %v106, align 8
  %t15 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t14, ptr %t13)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = load ptr, ptr %v107, align 8
  %t24 = load ptr, ptr %v106, align 8
  %t25 = call zeroext i1 @"??M@YA_NAEBUBase@@0@Z"(ptr %t24, ptr %t23)
  %t26 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t22, %t27
  store i64 %t28, ptr %v110, align 8
  %t29 = load i64, ptr %v110, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = sext i32 2 to i64
  %t33 = add nsw i64 %t31, %t32
  store i64 %t33, ptr %v110, align 8
  %t34 = load i64, ptr %v110, align 8
  %t35 = sext i32 5 to i64
  %t36 = mul nsw i64 %t34, %t35
  %t37 = sext i32 2 to i64
  %t38 = add nsw i64 %t36, %t37
  store i64 %t38, ptr %v110, align 8
  %t39 = load i64, ptr %v110, align 8
  %t40 = sext i32 5 to i64
  %t41 = mul nsw i64 %t39, %t40
  %t42 = sext i32 2 to i64
  %t43 = add nsw i64 %t41, %t42
  store i64 %t43, ptr %v110, align 8
  %t44 = load i64, ptr %v110, align 8
  %t45 = sext i32 5000 to i64
  %t46 = mul nsw i64 %t44, %t45
  store i64 %t46, ptr %v110, align 8
  %t47 = load i64, ptr %v110, align 8
  ret i64 %t47
}

$"??$all@UNearer@@UBase@@@@YA_JAEBUNearer@@AEBUBase@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UHides@@U1@@@YA_JAEBUHides@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v106, align 8
  %t14 = load ptr, ptr %v107, align 8
  %t15 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t23, ptr sret([1 x i8]) align 1 %m0, ptr %t24)
  %t26 = load i8, ptr %m0, align 1
  %t25 = icmp eq i8 %t26, -1
  %t27 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t28 = sext i32 %t27 to i64
  %t29 = add nsw i64 %t22, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = load ptr, ptr %v106, align 8
  %t34 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t33, ptr sret([1 x i8]) align 1 %m1, ptr %t34)
  %t36 = load i8, ptr %m1, align 1
  %t35 = icmp eq i8 %t36, 1
  %t37 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t35)
  %t38 = sext i32 %t37 to i64
  %t39 = add nsw i64 %t32, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5 to i64
  %t42 = mul nsw i64 %t40, %t41
  %t43 = load ptr, ptr %v106, align 8
  %t44 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t43, ptr sret([1 x i8]) align 1 %m2, ptr %t44)
  %t46 = load i8, ptr %m2, align 1
  %t47 = add i8 %t46, 1
  %t45 = icmp ult i8 %t47, 2
  %t48 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t45)
  %t49 = sext i32 %t48 to i64
  %t50 = add nsw i64 %t42, %t49
  store i64 %t50, ptr %v110, align 8
  %t51 = load i64, ptr %v110, align 8
  %t52 = sext i32 5 to i64
  %t53 = mul nsw i64 %t51, %t52
  %t54 = load ptr, ptr %v106, align 8
  %t55 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t54, ptr sret([1 x i8]) align 1 %m3, ptr %t55)
  %t57 = load i8, ptr %m3, align 1
  %t58 = add i8 %t57, 0
  %t56 = icmp ult i8 %t58, 2
  %t59 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t56)
  %t60 = sext i32 %t59 to i64
  %t61 = add nsw i64 %t53, %t60
  store i64 %t61, ptr %v110, align 8
  %t62 = load i64, ptr %v110, align 8
  %t63 = sext i32 5000 to i64
  %t64 = mul nsw i64 %t62, %t63
  %t65 = load ptr, ptr %v106, align 8
  %t66 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t65, ptr sret([1 x i8]) align 1 %m4, ptr %t66)
  %t67 = load i8, ptr %m4, align 1
  %t68 = call i32 @"?answer@@YAHUstrong_ordering@std@@@Z"(i8 %t67)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t64, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  ret i64 %t71
}

$"??$all@UHides@@U1@@@YA_JAEBUHides@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UFurther@@U1@@@YA_JAEBUFurther@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = add nsw i64 %t3, %t8
  store i64 %t9, ptr %v110, align 8
  %t10 = load i64, ptr %v110, align 8
  %t11 = sext i32 5 to i64
  %t12 = mul nsw i64 %t10, %t11
  %t13 = load ptr, ptr %v106, align 8
  %t14 = load ptr, ptr %v107, align 8
  %t15 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t13, ptr %t14)
  %t16 = xor i1 %t15, true
  %t17 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t16)
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 %t12, %t18
  store i64 %t19, ptr %v110, align 8
  %t20 = load i64, ptr %v110, align 8
  %t21 = sext i32 5 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = load ptr, ptr %v106, align 8
  %t24 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t23, ptr sret([1 x i8]) align 1 %m0, ptr %t24)
  %t26 = load i8, ptr %m0, align 1
  %t25 = icmp eq i8 %t26, -1
  %t27 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t28 = sext i32 %t27 to i64
  %t29 = add nsw i64 %t22, %t28
  store i64 %t29, ptr %v110, align 8
  %t30 = load i64, ptr %v110, align 8
  %t31 = sext i32 5 to i64
  %t32 = mul nsw i64 %t30, %t31
  %t33 = load ptr, ptr %v106, align 8
  %t34 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t33, ptr sret([1 x i8]) align 1 %m1, ptr %t34)
  %t36 = load i8, ptr %m1, align 1
  %t35 = icmp eq i8 %t36, 1
  %t37 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t35)
  %t38 = sext i32 %t37 to i64
  %t39 = add nsw i64 %t32, %t38
  store i64 %t39, ptr %v110, align 8
  %t40 = load i64, ptr %v110, align 8
  %t41 = sext i32 5 to i64
  %t42 = mul nsw i64 %t40, %t41
  %t43 = load ptr, ptr %v106, align 8
  %t44 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t43, ptr sret([1 x i8]) align 1 %m2, ptr %t44)
  %t46 = load i8, ptr %m2, align 1
  %t47 = add i8 %t46, 1
  %t45 = icmp ult i8 %t47, 2
  %t48 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t45)
  %t49 = sext i32 %t48 to i64
  %t50 = add nsw i64 %t42, %t49
  store i64 %t50, ptr %v110, align 8
  %t51 = load i64, ptr %v110, align 8
  %t52 = sext i32 5 to i64
  %t53 = mul nsw i64 %t51, %t52
  %t54 = load ptr, ptr %v106, align 8
  %t55 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t54, ptr sret([1 x i8]) align 1 %m3, ptr %t55)
  %t57 = load i8, ptr %m3, align 1
  %t58 = add i8 %t57, 0
  %t56 = icmp ult i8 %t58, 2
  %t59 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t56)
  %t60 = sext i32 %t59 to i64
  %t61 = add nsw i64 %t53, %t60
  store i64 %t61, ptr %v110, align 8
  %t62 = load i64, ptr %v110, align 8
  %t63 = sext i32 5000 to i64
  %t64 = mul nsw i64 %t62, %t63
  %t65 = load ptr, ptr %v106, align 8
  %t66 = load ptr, ptr %v107, align 8
  call void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t65, ptr sret([1 x i8]) align 1 %m4, ptr %t66)
  %t67 = load i8, ptr %m4, align 1
  %t68 = call i32 @"?answer@@YAHUstrong_ordering@std@@@Z"(i8 %t67)
  %t69 = sext i32 %t68 to i64
  %t70 = add nsw i64 %t64, %t69
  store i64 %t70, ptr %v110, align 8
  %t71 = load i64, ptr %v110, align 8
  ret i64 %t71
}

$"??$all@UFurther@@U1@@@YA_JAEBUFurther@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UNearerMember@@U1@@@YA_JAEBUNearerMember@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = load i32, ptr %t8, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  %t14 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t13)
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 %t3, %t15
  store i64 %t16, ptr %v110, align 8
  %t17 = load i64, ptr %v110, align 8
  %t18 = sext i32 5 to i64
  %t19 = mul nsw i64 %t17, %t18
  %t20 = load ptr, ptr %v106, align 8
  %t21 = load ptr, ptr %v107, align 8
  %t22 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t20, ptr %t21)
  br i1 %t22, label %L7, label %L5
L7:
  %t23 = getelementptr inbounds i8, ptr %t20, i64 4
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = load i32, ptr %t23, align 4
  %t26 = load i32, ptr %t24, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t28 = load i8, ptr %m1, align 1
  %t29 = icmp eq i8 %t28, 0
  %t30 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t29)
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 %t19, %t31
  store i64 %t32, ptr %v110, align 8
  %t33 = load i64, ptr %v110, align 8
  %t34 = sext i32 5 to i64
  %t35 = mul nsw i64 %t33, %t34
  %t36 = load ptr, ptr %v106, align 8
  %t37 = load ptr, ptr %v107, align 8
  call void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t36, ptr sret([1 x i8]) align 1 %m2, ptr %t37)
  %t39 = load i8, ptr %m2, align 1
  %t38 = icmp eq i8 %t39, -1
  %t40 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t38)
  %t41 = sext i32 %t40 to i64
  %t42 = add nsw i64 %t35, %t41
  store i64 %t42, ptr %v110, align 8
  %t43 = load i64, ptr %v110, align 8
  %t44 = sext i32 5 to i64
  %t45 = mul nsw i64 %t43, %t44
  %t46 = load ptr, ptr %v106, align 8
  %t47 = load ptr, ptr %v107, align 8
  call void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t46, ptr sret([1 x i8]) align 1 %m3, ptr %t47)
  %t49 = load i8, ptr %m3, align 1
  %t48 = icmp eq i8 %t49, 1
  %t50 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t48)
  %t51 = sext i32 %t50 to i64
  %t52 = add nsw i64 %t45, %t51
  store i64 %t52, ptr %v110, align 8
  %t53 = load i64, ptr %v110, align 8
  %t54 = sext i32 5 to i64
  %t55 = mul nsw i64 %t53, %t54
  %t56 = load ptr, ptr %v106, align 8
  %t57 = load ptr, ptr %v107, align 8
  call void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t56, ptr sret([1 x i8]) align 1 %m4, ptr %t57)
  %t59 = load i8, ptr %m4, align 1
  %t60 = add i8 %t59, 1
  %t58 = icmp ult i8 %t60, 2
  %t61 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t58)
  %t62 = sext i32 %t61 to i64
  %t63 = add nsw i64 %t55, %t62
  store i64 %t63, ptr %v110, align 8
  %t64 = load i64, ptr %v110, align 8
  %t65 = sext i32 5 to i64
  %t66 = mul nsw i64 %t64, %t65
  %t67 = load ptr, ptr %v106, align 8
  %t68 = load ptr, ptr %v107, align 8
  call void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t67, ptr sret([1 x i8]) align 1 %m5, ptr %t68)
  %t70 = load i8, ptr %m5, align 1
  %t71 = add i8 %t70, 0
  %t69 = icmp ult i8 %t71, 2
  %t72 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t69)
  %t73 = sext i32 %t72 to i64
  %t74 = add nsw i64 %t66, %t73
  store i64 %t74, ptr %v110, align 8
  %t75 = load i64, ptr %v110, align 8
  %t76 = sext i32 5000 to i64
  %t77 = mul nsw i64 %t75, %t76
  %t78 = load ptr, ptr %v106, align 8
  %t79 = load ptr, ptr %v107, align 8
  call void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t78, ptr sret([1 x i8]) align 1 %m6, ptr %t79)
  %t80 = load i8, ptr %m6, align 1
  %t81 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t80)
  %t82 = sext i32 %t81 to i64
  %t83 = add nsw i64 %t77, %t82
  store i64 %t83, ptr %v110, align 8
  %t84 = load i64, ptr %v110, align 8
  ret i64 %t84
}

$"??$all@UNearerMember@@U1@@@YA_JAEBUNearerMember@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@U?$Pair@UAlways@@@@U1@@@YA_JAEBU?$Pair@UAlways@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t7, ptr %t8)
  br i1 %t9, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t10 = load i8, ptr %m0, align 1
  %t11 = icmp ne i8 %t10, 0
  %t12 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t11)
  %t13 = sext i32 %t12 to i64
  %t14 = add nsw i64 %t3, %t13
  store i64 %t14, ptr %v110, align 8
  %t15 = load i64, ptr %v110, align 8
  %t16 = sext i32 5 to i64
  %t17 = mul nsw i64 %t15, %t16
  %t18 = load ptr, ptr %v106, align 8
  %t19 = load ptr, ptr %v107, align 8
  %t20 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t18, ptr %t19)
  br i1 %t20, label %L7, label %L5
L7:
  %t21 = getelementptr inbounds i8, ptr %t18, i64 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 4
  %t23 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t21, ptr %t22)
  br i1 %t23, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t24 = load i8, ptr %m1, align 1
  %t25 = icmp eq i8 %t24, 0
  %t26 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t17, %t27
  store i64 %t28, ptr %v110, align 8
  %t29 = load i64, ptr %v110, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = load ptr, ptr %v106, align 8
  %t33 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t32, ptr sret([1 x i8]) align 1 %m2, ptr %t33)
  %t35 = load i8, ptr %m2, align 1
  %t34 = icmp eq i8 %t35, -1
  %t36 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t34)
  %t37 = sext i32 %t36 to i64
  %t38 = add nsw i64 %t31, %t37
  store i64 %t38, ptr %v110, align 8
  %t39 = load i64, ptr %v110, align 8
  %t40 = sext i32 5 to i64
  %t41 = mul nsw i64 %t39, %t40
  %t42 = load ptr, ptr %v106, align 8
  %t43 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t42, ptr sret([1 x i8]) align 1 %m3, ptr %t43)
  %t45 = load i8, ptr %m3, align 1
  %t44 = icmp eq i8 %t45, 1
  %t46 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t44)
  %t47 = sext i32 %t46 to i64
  %t48 = add nsw i64 %t41, %t47
  store i64 %t48, ptr %v110, align 8
  %t49 = load i64, ptr %v110, align 8
  %t50 = sext i32 5 to i64
  %t51 = mul nsw i64 %t49, %t50
  %t52 = load ptr, ptr %v106, align 8
  %t53 = load ptr, ptr %v107, align 8
  %t54 = call zeroext i1 @"??N?$Pair@UAlways@@@@QEBA_NAEBU0@@Z"(ptr %t52, ptr %t53)
  %t55 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t56 = sext i32 %t55 to i64
  %t57 = add nsw i64 %t51, %t56
  store i64 %t57, ptr %v110, align 8
  %t58 = load i64, ptr %v110, align 8
  %t59 = sext i32 5 to i64
  %t60 = mul nsw i64 %t58, %t59
  %t61 = load ptr, ptr %v106, align 8
  %t62 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t61, ptr sret([1 x i8]) align 1 %m4, ptr %t62)
  %t64 = load i8, ptr %m4, align 1
  %t65 = add i8 %t64, 0
  %t63 = icmp ult i8 %t65, 2
  %t66 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t63)
  %t67 = sext i32 %t66 to i64
  %t68 = add nsw i64 %t60, %t67
  store i64 %t68, ptr %v110, align 8
  %t69 = load i64, ptr %v110, align 8
  %t70 = sext i32 5000 to i64
  %t71 = mul nsw i64 %t69, %t70
  %t72 = load ptr, ptr %v106, align 8
  %t73 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t72, ptr sret([1 x i8]) align 1 %m5, ptr %t73)
  %t74 = load i8, ptr %m5, align 1
  %t75 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t74)
  %t76 = sext i32 %t75 to i64
  %t77 = add nsw i64 %t71, %t76
  store i64 %t77, ptr %v110, align 8
  %t78 = load i64, ptr %v110, align 8
  ret i64 %t78
}

$"??$all@U?$Pair@UAlways@@@@U1@@@YA_JAEBU?$Pair@UAlways@@@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@U?$Pair@ULess@@@@U1@@@YA_JAEBU?$Pair@ULess@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t4, ptr %t5)
  br i1 %t6, label %L3, label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t7, ptr %t8)
  br i1 %t9, label %L4, label %L1
L4:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t10 = load i8, ptr %m0, align 1
  %t11 = icmp ne i8 %t10, 0
  %t12 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t11)
  %t13 = sext i32 %t12 to i64
  %t14 = add nsw i64 %t3, %t13
  store i64 %t14, ptr %v110, align 8
  %t15 = load i64, ptr %v110, align 8
  %t16 = sext i32 5 to i64
  %t17 = mul nsw i64 %t15, %t16
  %t18 = load ptr, ptr %v106, align 8
  %t19 = load ptr, ptr %v107, align 8
  %t20 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t18, ptr %t19)
  br i1 %t20, label %L7, label %L5
L7:
  %t21 = getelementptr inbounds i8, ptr %t18, i64 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 4
  %t23 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t21, ptr %t22)
  br i1 %t23, label %L8, label %L5
L8:
  store i8 1, ptr %m1, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m1, align 1
  br label %L6
  br label %L6
L6:
  %t24 = load i8, ptr %m1, align 1
  %t25 = icmp eq i8 %t24, 0
  %t26 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t17, %t27
  store i64 %t28, ptr %v110, align 8
  %t29 = load i64, ptr %v110, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = load ptr, ptr %v106, align 8
  %t33 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t32, ptr sret([1 x i8]) align 1 %m2, ptr %t33)
  %t35 = load i8, ptr %m2, align 1
  %t34 = icmp eq i8 %t35, -1
  %t36 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t34)
  %t37 = sext i32 %t36 to i64
  %t38 = add nsw i64 %t31, %t37
  store i64 %t38, ptr %v110, align 8
  %t39 = load i64, ptr %v110, align 8
  %t40 = sext i32 5 to i64
  %t41 = mul nsw i64 %t39, %t40
  %t42 = load ptr, ptr %v106, align 8
  %t43 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t42, ptr sret([1 x i8]) align 1 %m3, ptr %t43)
  %t45 = load i8, ptr %m3, align 1
  %t44 = icmp eq i8 %t45, 1
  %t46 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t44)
  %t47 = sext i32 %t46 to i64
  %t48 = add nsw i64 %t41, %t47
  store i64 %t48, ptr %v110, align 8
  %t49 = load i64, ptr %v110, align 8
  %t50 = sext i32 5 to i64
  %t51 = mul nsw i64 %t49, %t50
  %t52 = load ptr, ptr %v106, align 8
  %t53 = load ptr, ptr %v107, align 8
  %t54 = call zeroext i1 @"??N?$Pair@ULess@@@@QEBA_NAEBU0@@Z"(ptr %t52, ptr %t53)
  %t55 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t54)
  %t56 = sext i32 %t55 to i64
  %t57 = add nsw i64 %t51, %t56
  store i64 %t57, ptr %v110, align 8
  %t58 = load i64, ptr %v110, align 8
  %t59 = sext i32 5 to i64
  %t60 = mul nsw i64 %t58, %t59
  %t61 = load ptr, ptr %v106, align 8
  %t62 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t61, ptr sret([1 x i8]) align 1 %m4, ptr %t62)
  %t64 = load i8, ptr %m4, align 1
  %t65 = add i8 %t64, 0
  %t63 = icmp ult i8 %t65, 2
  %t66 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t63)
  %t67 = sext i32 %t66 to i64
  %t68 = add nsw i64 %t60, %t67
  store i64 %t68, ptr %v110, align 8
  %t69 = load i64, ptr %v110, align 8
  %t70 = sext i32 5000 to i64
  %t71 = mul nsw i64 %t69, %t70
  %t72 = load ptr, ptr %v106, align 8
  %t73 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t72, ptr sret([1 x i8]) align 1 %m5, ptr %t73)
  %t74 = load i8, ptr %m5, align 1
  %t75 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t74)
  %t76 = sext i32 %t75 to i64
  %t77 = add nsw i64 %t71, %t76
  store i64 %t77, ptr %v110, align 8
  %t78 = load i64, ptr %v110, align 8
  ret i64 %t78
}

$"??$all@U?$Pair@ULess@@@@U1@@@YA_JAEBU?$Pair@ULess@@@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@U?$Pair@UGivenFriend@@@@U1@@@YA_JAEBU?$Pair@UGivenFriend@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L3, label %L1
L3:
  %t9 = getelementptr inbounds i8, ptr %t4, i64 8
  %t10 = getelementptr inbounds i8, ptr %t5, i64 8
  %t11 = load double, ptr %t9, align 8
  %t12 = load double, ptr %t10, align 8
  %t13 = fcmp oeq double %t11, %t12
  br i1 %t13, label %L4, label %L1
L4:
  %t14 = getelementptr inbounds i8, ptr %t4, i64 16
  %t15 = getelementptr inbounds i8, ptr %t5, i64 16
  %t16 = load i32, ptr %t14, align 4
  %t17 = load i32, ptr %t15, align 4
  %t18 = icmp eq i32 %t16, %t17
  br i1 %t18, label %L5, label %L1
L5:
  %t19 = getelementptr inbounds i8, ptr %t14, i64 8
  %t20 = getelementptr inbounds i8, ptr %t15, i64 8
  %t21 = load double, ptr %t19, align 8
  %t22 = load double, ptr %t20, align 8
  %t23 = fcmp oeq double %t21, %t22
  br i1 %t23, label %L6, label %L1
L6:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t24 = load i8, ptr %m0, align 1
  %t25 = icmp ne i8 %t24, 0
  %t26 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t25)
  %t27 = sext i32 %t26 to i64
  %t28 = add nsw i64 %t3, %t27
  store i64 %t28, ptr %v110, align 8
  %t29 = load i64, ptr %v110, align 8
  %t30 = sext i32 5 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = load ptr, ptr %v106, align 8
  %t33 = load ptr, ptr %v107, align 8
  %t34 = load i32, ptr %t32, align 4
  %t35 = load i32, ptr %t33, align 4
  %t36 = icmp eq i32 %t34, %t35
  br i1 %t36, label %L9, label %L7
L9:
  %t37 = getelementptr inbounds i8, ptr %t32, i64 8
  %t38 = getelementptr inbounds i8, ptr %t33, i64 8
  %t39 = load double, ptr %t37, align 8
  %t40 = load double, ptr %t38, align 8
  %t41 = fcmp oeq double %t39, %t40
  br i1 %t41, label %L10, label %L7
L10:
  %t42 = getelementptr inbounds i8, ptr %t32, i64 16
  %t43 = getelementptr inbounds i8, ptr %t33, i64 16
  %t44 = load i32, ptr %t42, align 4
  %t45 = load i32, ptr %t43, align 4
  %t46 = icmp eq i32 %t44, %t45
  br i1 %t46, label %L11, label %L7
L11:
  %t47 = getelementptr inbounds i8, ptr %t42, i64 8
  %t48 = getelementptr inbounds i8, ptr %t43, i64 8
  %t49 = load double, ptr %t47, align 8
  %t50 = load double, ptr %t48, align 8
  %t51 = fcmp oeq double %t49, %t50
  br i1 %t51, label %L12, label %L7
L12:
  store i8 1, ptr %m1, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m1, align 1
  br label %L8
  br label %L8
L8:
  %t52 = load i8, ptr %m1, align 1
  %t53 = icmp eq i8 %t52, 0
  %t54 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t53)
  %t55 = sext i32 %t54 to i64
  %t56 = add nsw i64 %t31, %t55
  store i64 %t56, ptr %v110, align 8
  %t57 = load i64, ptr %v110, align 8
  %t58 = sext i32 5 to i64
  %t59 = mul nsw i64 %t57, %t58
  %t60 = load ptr, ptr %v106, align 8
  %t61 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t60, ptr sret([1 x i8]) align 1 %m2, ptr %t61)
  %t63 = load i8, ptr %m2, align 1
  %t62 = icmp eq i8 %t63, -1
  %t64 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t62)
  %t65 = sext i32 %t64 to i64
  %t66 = add nsw i64 %t59, %t65
  store i64 %t66, ptr %v110, align 8
  %t67 = load i64, ptr %v110, align 8
  %t68 = sext i32 5 to i64
  %t69 = mul nsw i64 %t67, %t68
  %t70 = load ptr, ptr %v106, align 8
  %t71 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t70, ptr sret([1 x i8]) align 1 %m3, ptr %t71)
  %t73 = load i8, ptr %m3, align 1
  %t72 = icmp eq i8 %t73, 1
  %t74 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t72)
  %t75 = sext i32 %t74 to i64
  %t76 = add nsw i64 %t69, %t75
  store i64 %t76, ptr %v110, align 8
  %t77 = load i64, ptr %v110, align 8
  %t78 = sext i32 5 to i64
  %t79 = mul nsw i64 %t77, %t78
  %t80 = load ptr, ptr %v106, align 8
  %t81 = load ptr, ptr %v107, align 8
  %t82 = call zeroext i1 @"??N?$Pair@UGivenFriend@@@@QEBA_NAEBU0@@Z"(ptr %t80, ptr %t81)
  %t83 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t82)
  %t84 = sext i32 %t83 to i64
  %t85 = add nsw i64 %t79, %t84
  store i64 %t85, ptr %v110, align 8
  %t86 = load i64, ptr %v110, align 8
  %t87 = sext i32 5 to i64
  %t88 = mul nsw i64 %t86, %t87
  %t89 = load ptr, ptr %v106, align 8
  %t90 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t89, ptr sret([1 x i8]) align 1 %m4, ptr %t90)
  %t92 = load i8, ptr %m4, align 1
  %t93 = add i8 %t92, 0
  %t91 = icmp ult i8 %t93, 2
  %t94 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t91)
  %t95 = sext i32 %t94 to i64
  %t96 = add nsw i64 %t88, %t95
  store i64 %t96, ptr %v110, align 8
  %t97 = load i64, ptr %v110, align 8
  %t98 = sext i32 5000 to i64
  %t99 = mul nsw i64 %t97, %t98
  %t100 = load ptr, ptr %v106, align 8
  %t101 = load ptr, ptr %v107, align 8
  call void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t100, ptr sret([1 x i8]) align 1 %m5, ptr %t101)
  %t102 = load i8, ptr %m5, align 1
  %t103 = call i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %t102)
  %t104 = sext i32 %t103 to i64
  %t105 = add nsw i64 %t99, %t104
  store i64 %t105, ptr %v110, align 8
  %t106 = load i64, ptr %v110, align 8
  ret i64 %t106
}

$"??$all@U?$Pair@UGivenFriend@@@@U1@@@YA_JAEBU?$Pair@UGivenFriend@@@@0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = trunc i8 %t6 to i3
  %t8 = zext i3 %t7 to i32
  %t9 = load i8, ptr %t5, align 1
  %t10 = trunc i8 %t9 to i3
  %t11 = zext i3 %t10 to i32
  %t12 = icmp eq i32 %t8, %t11
  br i1 %t12, label %L3, label %L1
L3:
  %t13 = load i8, ptr %t4, align 1
  %t14 = lshr i8 %t13, 3
  %t15 = trunc i8 %t14 to i5
  %t16 = sext i5 %t15 to i32
  %t17 = load i8, ptr %t5, align 1
  %t18 = lshr i8 %t17, 3
  %t19 = trunc i8 %t18 to i5
  %t20 = sext i5 %t19 to i32
  %t21 = icmp eq i32 %t16, %t20
  br i1 %t21, label %L4, label %L1
L4:
  %t22 = getelementptr inbounds i8, ptr %t4, i64 1
  %t23 = getelementptr inbounds i8, ptr %t5, i64 1
  %t24 = load i24, ptr %t22, align 1
  %t25 = lshr i24 %t24, 4
  %t26 = trunc i24 %t25 to i20
  %t27 = zext i20 %t26 to i32
  %t28 = load i24, ptr %t23, align 1
  %t29 = lshr i24 %t28, 4
  %t30 = trunc i24 %t29 to i20
  %t31 = zext i20 %t30 to i32
  %t32 = icmp eq i32 %t27, %t31
  br i1 %t32, label %L5, label %L1
L5:
  %t33 = getelementptr inbounds i8, ptr %t4, i64 4
  %t34 = getelementptr inbounds i8, ptr %t5, i64 4
  %t35 = load i8, ptr %t33, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = load i8, ptr %t34, align 1
  %t38 = trunc i8 %t37 to i1
  %t39 = icmp eq i1 %t36, %t38
  br i1 %t39, label %L6, label %L1
L6:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t40 = load i8, ptr %m0, align 1
  %t41 = icmp ne i8 %t40, 0
  %t42 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t41)
  %t43 = sext i32 %t42 to i64
  %t44 = add nsw i64 %t3, %t43
  store i64 %t44, ptr %v110, align 8
  %t45 = load i64, ptr %v110, align 8
  %t46 = sext i32 5 to i64
  %t47 = mul nsw i64 %t45, %t46
  %t48 = load ptr, ptr %v106, align 8
  %t49 = load ptr, ptr %v107, align 8
  %t50 = load i8, ptr %t48, align 1
  %t51 = trunc i8 %t50 to i3
  %t52 = zext i3 %t51 to i32
  %t53 = load i8, ptr %t49, align 1
  %t54 = trunc i8 %t53 to i3
  %t55 = zext i3 %t54 to i32
  %t56 = icmp eq i32 %t52, %t55
  br i1 %t56, label %L9, label %L7
L9:
  %t57 = load i8, ptr %t48, align 1
  %t58 = lshr i8 %t57, 3
  %t59 = trunc i8 %t58 to i5
  %t60 = sext i5 %t59 to i32
  %t61 = load i8, ptr %t49, align 1
  %t62 = lshr i8 %t61, 3
  %t63 = trunc i8 %t62 to i5
  %t64 = sext i5 %t63 to i32
  %t65 = icmp eq i32 %t60, %t64
  br i1 %t65, label %L10, label %L7
L10:
  %t66 = getelementptr inbounds i8, ptr %t48, i64 1
  %t67 = getelementptr inbounds i8, ptr %t49, i64 1
  %t68 = load i24, ptr %t66, align 1
  %t69 = lshr i24 %t68, 4
  %t70 = trunc i24 %t69 to i20
  %t71 = zext i20 %t70 to i32
  %t72 = load i24, ptr %t67, align 1
  %t73 = lshr i24 %t72, 4
  %t74 = trunc i24 %t73 to i20
  %t75 = zext i20 %t74 to i32
  %t76 = icmp eq i32 %t71, %t75
  br i1 %t76, label %L11, label %L7
L11:
  %t77 = getelementptr inbounds i8, ptr %t48, i64 4
  %t78 = getelementptr inbounds i8, ptr %t49, i64 4
  %t79 = load i8, ptr %t77, align 1
  %t80 = trunc i8 %t79 to i1
  %t81 = load i8, ptr %t78, align 1
  %t82 = trunc i8 %t81 to i1
  %t83 = icmp eq i1 %t80, %t82
  br i1 %t83, label %L12, label %L7
L12:
  store i8 1, ptr %m1, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m1, align 1
  br label %L8
  br label %L8
L8:
  %t84 = load i8, ptr %m1, align 1
  %t85 = icmp eq i8 %t84, 0
  %t86 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t85)
  %t87 = sext i32 %t86 to i64
  %t88 = add nsw i64 %t47, %t87
  store i64 %t88, ptr %v110, align 8
  %t89 = load i64, ptr %v110, align 8
  %t90 = sext i32 5 to i64
  %t91 = mul nsw i64 %t89, %t90
  %t92 = load ptr, ptr %v106, align 8
  %t93 = load ptr, ptr %v107, align 8
  call void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %t92, ptr sret([1 x i8]) align 1 %m2, ptr %t93)
  %t95 = load i8, ptr %m2, align 1
  %t94 = icmp eq i8 %t95, -1
  %t96 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t94)
  %t97 = sext i32 %t96 to i64
  %t98 = add nsw i64 %t91, %t97
  store i64 %t98, ptr %v110, align 8
  %t99 = load i64, ptr %v110, align 8
  %t100 = sext i32 5 to i64
  %t101 = mul nsw i64 %t99, %t100
  %t102 = load ptr, ptr %v106, align 8
  %t103 = load ptr, ptr %v107, align 8
  call void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %t102, ptr sret([1 x i8]) align 1 %m3, ptr %t103)
  %t105 = load i8, ptr %m3, align 1
  %t104 = icmp eq i8 %t105, 1
  %t106 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t104)
  %t107 = sext i32 %t106 to i64
  %t108 = add nsw i64 %t101, %t107
  store i64 %t108, ptr %v110, align 8
  %t109 = load i64, ptr %v110, align 8
  %t110 = sext i32 5 to i64
  %t111 = mul nsw i64 %t109, %t110
  %t112 = load ptr, ptr %v106, align 8
  %t113 = load ptr, ptr %v107, align 8
  call void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %t112, ptr sret([1 x i8]) align 1 %m4, ptr %t113)
  %t115 = load i8, ptr %m4, align 1
  %t116 = add i8 %t115, 1
  %t114 = icmp ult i8 %t116, 2
  %t117 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t114)
  %t118 = sext i32 %t117 to i64
  %t119 = add nsw i64 %t111, %t118
  store i64 %t119, ptr %v110, align 8
  %t120 = load i64, ptr %v110, align 8
  %t121 = sext i32 5 to i64
  %t122 = mul nsw i64 %t120, %t121
  %t123 = load ptr, ptr %v106, align 8
  %t124 = load ptr, ptr %v107, align 8
  call void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %t123, ptr sret([1 x i8]) align 1 %m5, ptr %t124)
  %t126 = load i8, ptr %m5, align 1
  %t127 = add i8 %t126, 0
  %t125 = icmp ult i8 %t127, 2
  %t128 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t125)
  %t129 = sext i32 %t128 to i64
  %t130 = add nsw i64 %t122, %t129
  store i64 %t130, ptr %v110, align 8
  %t131 = load i64, ptr %v110, align 8
  %t132 = sext i32 5000 to i64
  %t133 = mul nsw i64 %t131, %t132
  %t134 = load ptr, ptr %v106, align 8
  %t135 = load ptr, ptr %v107, align 8
  call void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %t134, ptr sret([1 x i8]) align 1 %m6, ptr %t135)
  %t136 = load i8, ptr %m6, align 1
  %t137 = call i32 @"?answer@@YAHUstrong_ordering@std@@@Z"(i8 %t136)
  %t138 = sext i32 %t137 to i64
  %t139 = add nsw i64 %t133, %t138
  store i64 %t139, ptr %v110, align 8
  %t140 = load i64, ptr %v110, align 8
  ret i64 %t140
}

$"??$all@UBits@@U1@@@YA_JAEBUBits@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Left@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v266 = alloca i32, align 4
  %v267 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v266, align 4
  store i32 %a1, ptr %v267, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Left@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = load i32, ptr %v266, align 4
  %t4 = call ptr @"??0Virtual@@QEAA@H@Z"(ptr %t2, i32 %t3)
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %v267, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Left@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v110 = alloca i64, align 8
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v110, align 8
  %t1 = load i64, ptr %v110, align 8
  %t2 = sext i32 5 to i64
  %t3 = mul nsw i64 %t1, %t2
  %t4 = load ptr, ptr %v106, align 8
  %t5 = load ptr, ptr %v107, align 8
  %t6 = load ptr, ptr %t4, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t4, i64 %t9
  %t11 = load ptr, ptr %t5, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t5, i64 %t14
  %t16 = load i32, ptr %t10, align 4
  %t17 = load i32, ptr %t15, align 4
  %t18 = icmp eq i32 %t16, %t17
  br i1 %t18, label %L3, label %L1
L3:
  %t19 = getelementptr inbounds i8, ptr %t10, i64 4
  %t20 = getelementptr inbounds i8, ptr %t15, i64 4
  %t21 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t19, ptr %t20)
  br i1 %t21, label %L4, label %L1
L4:
  %t22 = getelementptr inbounds i8, ptr %t4, i64 8
  %t23 = getelementptr inbounds i8, ptr %t5, i64 8
  %t24 = load i32, ptr %t22, align 4
  %t25 = load i32, ptr %t23, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L5, label %L1
L5:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t27 = load i8, ptr %m0, align 1
  %t28 = icmp ne i8 %t27, 0
  %t29 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t28)
  %t30 = sext i32 %t29 to i64
  %t31 = add nsw i64 %t3, %t30
  store i64 %t31, ptr %v110, align 8
  %t32 = load i64, ptr %v110, align 8
  %t33 = sext i32 5 to i64
  %t34 = mul nsw i64 %t32, %t33
  %t35 = load ptr, ptr %v106, align 8
  %t36 = load ptr, ptr %v107, align 8
  %t37 = load ptr, ptr %t35, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  %t41 = getelementptr inbounds i8, ptr %t35, i64 %t40
  %t42 = load ptr, ptr %t36, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = sext i32 %t44 to i64
  %t46 = getelementptr inbounds i8, ptr %t36, i64 %t45
  %t47 = load i32, ptr %t41, align 4
  %t48 = load i32, ptr %t46, align 4
  %t49 = icmp eq i32 %t47, %t48
  br i1 %t49, label %L8, label %L6
L8:
  %t50 = getelementptr inbounds i8, ptr %t41, i64 4
  %t51 = getelementptr inbounds i8, ptr %t46, i64 4
  %t52 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t50, ptr %t51)
  br i1 %t52, label %L9, label %L6
L9:
  %t53 = getelementptr inbounds i8, ptr %t35, i64 8
  %t54 = getelementptr inbounds i8, ptr %t36, i64 8
  %t55 = load i32, ptr %t53, align 4
  %t56 = load i32, ptr %t54, align 4
  %t57 = icmp eq i32 %t55, %t56
  br i1 %t57, label %L10, label %L6
L10:
  store i8 1, ptr %m1, align 1
  br label %L7
  br label %L6
L6:
  store i8 0, ptr %m1, align 1
  br label %L7
  br label %L7
L7:
  %t58 = load i8, ptr %m1, align 1
  %t59 = icmp eq i8 %t58, 0
  %t60 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t59)
  %t61 = sext i32 %t60 to i64
  %t62 = add nsw i64 %t34, %t61
  store i64 %t62, ptr %v110, align 8
  %t63 = load i64, ptr %v110, align 8
  %t64 = sext i32 5 to i64
  %t65 = mul nsw i64 %t63, %t64
  %t66 = load ptr, ptr %v106, align 8
  %t67 = load ptr, ptr %v107, align 8
  call void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %t66, ptr sret([1 x i8]) align 1 %m2, ptr %t67)
  %t69 = load i8, ptr %m2, align 1
  %t68 = icmp eq i8 %t69, -1
  %t70 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t68)
  %t71 = sext i32 %t70 to i64
  %t72 = add nsw i64 %t65, %t71
  store i64 %t72, ptr %v110, align 8
  %t73 = load i64, ptr %v110, align 8
  %t74 = sext i32 5 to i64
  %t75 = mul nsw i64 %t73, %t74
  %t76 = load ptr, ptr %v106, align 8
  %t77 = load ptr, ptr %v107, align 8
  call void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %t76, ptr sret([1 x i8]) align 1 %m3, ptr %t77)
  %t79 = load i8, ptr %m3, align 1
  %t78 = icmp eq i8 %t79, 1
  %t80 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t78)
  %t81 = sext i32 %t80 to i64
  %t82 = add nsw i64 %t75, %t81
  store i64 %t82, ptr %v110, align 8
  %t83 = load i64, ptr %v110, align 8
  %t84 = sext i32 5 to i64
  %t85 = mul nsw i64 %t83, %t84
  %t86 = load ptr, ptr %v106, align 8
  %t87 = load ptr, ptr %v107, align 8
  call void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %t86, ptr sret([1 x i8]) align 1 %m4, ptr %t87)
  %t89 = load i8, ptr %m4, align 1
  %t90 = add i8 %t89, 1
  %t88 = icmp ult i8 %t90, 2
  %t91 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t88)
  %t92 = sext i32 %t91 to i64
  %t93 = add nsw i64 %t85, %t92
  store i64 %t93, ptr %v110, align 8
  %t94 = load i64, ptr %v110, align 8
  %t95 = sext i32 5 to i64
  %t96 = mul nsw i64 %t94, %t95
  %t97 = load ptr, ptr %v106, align 8
  %t98 = load ptr, ptr %v107, align 8
  call void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %t97, ptr sret([1 x i8]) align 1 %m5, ptr %t98)
  %t100 = load i8, ptr %m5, align 1
  %t101 = add i8 %t100, 0
  %t99 = icmp ult i8 %t101, 2
  %t102 = call i32 @"?answer@@YAH_N@Z"(i1 zeroext %t99)
  %t103 = sext i32 %t102 to i64
  %t104 = add nsw i64 %t96, %t103
  store i64 %t104, ptr %v110, align 8
  %t105 = load i64, ptr %v110, align 8
  %t106 = sext i32 5000 to i64
  %t107 = mul nsw i64 %t105, %t106
  %t108 = load ptr, ptr %v106, align 8
  %t109 = load ptr, ptr %v107, align 8
  call void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %t108, ptr sret([1 x i8]) align 1 %m6, ptr %t109)
  %t110 = load i8, ptr %m6, align 1
  %t111 = call i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %t110)
  %t112 = sext i32 %t111 to i64
  %t113 = add nsw i64 %t107, %t112
  store i64 %t113, ptr %v110, align 8
  %t114 = load i64, ptr %v110, align 8
  ret i64 %t114
}

$"??$all@ULeft@@U1@@@YA_JAEBULeft@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Joined@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v282 = alloca i32, align 4
  %v283 = alloca i32, align 4
  %v284 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v282, align 4
  store i32 %a1, ptr %v283, align 4
  store i32 %a2, ptr %v284, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Joined@@7BLeft@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_8Joined@@7BRight@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 48
  %t5 = load i32, ptr %v282, align 4
  %t6 = call ptr @"??0Virtual@@QEAA@H@Z"(ptr %t4, i32 %t5)
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t7 = load i32, ptr %v283, align 4
  store i32 %t7, ptr %t0, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 8
  %t9 = load i32, ptr %v283, align 4
  %t10 = load i32, ptr %v282, align 4
  %t11 = call ptr @"??0Left@@QEAA@HH@Z"(ptr %t8, i32 %t10, i32 %t9, i32 0)
  %t12 = getelementptr inbounds i8, ptr %t0, i64 24
  %t13 = load i32, ptr %v284, align 4
  %t14 = load i32, ptr %v282, align 4
  %t15 = call ptr @"??0Right@@QEAA@HH@Z"(ptr %t12, i32 %t14, i32 %t13, i32 0)
  %t16 = load ptr, ptr %this.addr, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 40
  %t18 = load i32, ptr %v284, align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0Joined@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Joined@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v286 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v286, align 8
  %t0 = load ptr, ptr %v286, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = load ptr, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t3, i64 %t8
  %t10 = load ptr, ptr %t4, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t4, i64 %t13
  %t15 = load i32, ptr %t9, align 4
  %t16 = load i32, ptr %t14, align 4
  %t17 = icmp eq i32 %t15, %t16
  br i1 %t17, label %L3, label %L1
L3:
  %t18 = getelementptr inbounds i8, ptr %t9, i64 4
  %t19 = getelementptr inbounds i8, ptr %t14, i64 4
  %t20 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t18, ptr %t19)
  br i1 %t20, label %L4, label %L1
L4:
  %t21 = getelementptr inbounds i8, ptr %t3, i64 8
  %t22 = getelementptr inbounds i8, ptr %t4, i64 8
  %t23 = load i32, ptr %t21, align 4
  %t24 = load i32, ptr %t22, align 4
  %t25 = icmp eq i32 %t23, %t24
  br i1 %t25, label %L5, label %L1
L5:
  %t26 = getelementptr inbounds i8, ptr %t1, i64 24
  %t27 = getelementptr inbounds i8, ptr %t0, i64 24
  %t28 = call zeroext i1 @"??8Right@@QEBA_NAEBU0@@Z"(ptr %t26, ptr %t27)
  br i1 %t28, label %L6, label %L1
L6:
  %t29 = getelementptr inbounds i8, ptr %t1, i64 40
  %t30 = getelementptr inbounds i8, ptr %t0, i64 40
  %t31 = load i32, ptr %t29, align 4
  %t32 = load i32, ptr %t30, align 4
  %t33 = icmp eq i32 %t31, %t32
  br i1 %t33, label %L7, label %L1
L7:
  ret i1 true
L1:
  ret i1 false
}

$"??8Joined@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?begin@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 4 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %ret, align 8
  ret void
}

$"?end@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v114 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v114, align 8
  call void @"?ran@@YAXH@Z"(i32 1)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v114, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Less@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?answer@@YAH_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v96 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v96, align 1
  %t1 = load i8, ptr %v96, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"?answer@@YAH_N@Z" = comdat any

define linkonce_odr dso_local void @"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v129 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v129, align 8
  %t0 = load ptr, ptr %v129, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  br label %L2
L4:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L1, label %L7
L7:
  %t9 = icmp sgt i32 %t6, %t7
  br i1 %t9, label %L2, label %L8
L8:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MWeak@@QEBA?AUweak_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?answer@@YAHUweak_ordering@std@@@Z"(i8 %a0) comdat {
L0:
  %v100 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v100, align 1
  %t0 = load i8, ptr %v100, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 2000, %t1
  ret i32 %t2
}

$"?answer@@YAHUweak_ordering@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  %t4 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  br i1 %t4, label %L2, label %L7
L7:
  br label %L3
L4:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t7, label %L8, label %L9
L9:
  %t8 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t8, label %L1, label %L10
L10:
  %t9 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t6, ptr %t5)
  br i1 %t9, label %L2, label %L11
L11:
  br label %L3
L8:
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = getelementptr inbounds i8, ptr %t0, i64 8
  %t12 = load double, ptr %t10, align 8
  %t13 = load double, ptr %t11, align 8
  %t14 = fcmp olt double %t12, %t13
  br i1 %t14, label %L1, label %L12
L12:
  %t15 = fcmp ogt double %t12, %t13
  br i1 %t15, label %L2, label %L14
L14:
  %t16 = fcmp oeq double %t12, %t13
  br i1 %t16, label %L13, label %L3
L13:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MPartial@@QEBA?AUpartial_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?answer@@YAHUpartial_ordering@std@@@Z"(i8 %a0) comdat {
L0:
  %v98 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v98, align 1
  %t0 = load i8, ptr %v98, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 1000, %t1
  ret i32 %t2
}

$"?answer@@YAHUpartial_ordering@std@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUEqual@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = load ptr, ptr %v146, align 8
  %t2 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NAEBUEqual@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NUByValue@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v153 = alloca ptr, align 8
  %v154 = alloca ptr, align 8
  store ptr %a0, ptr %v153, align 8
  store ptr %a1, ptr %v154, align 8
  %t0 = load ptr, ptr %v154, align 8
  %t1 = load ptr, ptr %v153, align 8
  %t2 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = call zeroext i1 @"??8@YA_NAEBUEqual@@0@Z"(ptr %t3, ptr %t4)
  br i1 %t5, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NUByValue@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  call void @"?ran@@YAXH@Z"(i32 3)
  ret i1 true
}

$"??8Always@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Named@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v166, align 8
  %t0 = load ptr, ptr %v166, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L3, label %L1
L3:
  ret i1 false
L1:
  ret i1 true
}

$"??9Named@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MNamed@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v162 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v162, align 8
  %t0 = load ptr, ptr %v162, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t3 = load i8, ptr %m0, align 1
  %t2 = icmp eq i8 %t3, -1
  ret i1 %t2
}

$"??MNamed@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v160 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v160, align 8
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L1, label %L6
L6:
  %t9 = icmp sgt i32 %t6, %t7
  br i1 %t9, label %L2, label %L7
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t10 = load i8, ptr %m1, align 1
  store i8 %t10, ptr %ret, align 1
  ret void
}

$"??__MNamed@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??PNamed@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v164, align 8
  %t0 = load ptr, ptr %v164, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MNamed@@QEBA@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t3 = load i8, ptr %m0, align 1
  %t4 = add i8 %t3, 0
  %t2 = icmp ult i8 %t4, 2
  ret i1 %t2
}

$"??PNamed@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Own@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v171 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v171, align 8
  call void @"?ran@@YAXH@Z"(i32 5)
  ret i1 true
}

$"??8Own@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Own@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v173 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v173, align 8
  %t0 = load ptr, ptr %v173, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Own@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  ret i1 false
L1:
  ret i1 true
}

$"??9Own@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MGiven@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v179 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v179, align 8
  %t0 = load ptr, ptr %v179, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L1, label %L6
L6:
  %t9 = icmp sgt i32 %t6, %t7
  br i1 %t9, label %L2, label %L7
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t10 = load i8, ptr %m1, align 1
  store i8 %t10, ptr %ret, align 1
  ret void
}

$"??__MGiven@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v185 = alloca ptr, align 8
  %v186 = alloca ptr, align 8
  store ptr %a0, ptr %v185, align 8
  store ptr %a1, ptr %v186, align 8
  %t0 = load ptr, ptr %v186, align 8
  %t1 = load ptr, ptr %v185, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load double, ptr %t6, align 8
  %t9 = load double, ptr %t7, align 8
  %t10 = fcmp olt double %t8, %t9
  br i1 %t10, label %L1, label %L6
L6:
  %t11 = fcmp ogt double %t8, %t9
  br i1 %t11, label %L2, label %L8
L8:
  %t12 = fcmp oeq double %t8, %t9
  br i1 %t12, label %L7, label %L3
L7:
  ret i8 0
L1:
  ret i8 -1
L2:
  ret i8 1
L3:
  ret i8 -128
}

$"??__M@YA@AEBUGivenFriend@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Holds@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v192 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v192, align 8
  %t0 = load ptr, ptr %v192, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L3, label %L1
L3:
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load i32, ptr %t8, align 4
  %t11 = load i32, ptr %t9, align 4
  %t12 = icmp eq i32 %t10, %t11
  br i1 %t12, label %L4, label %L1
L4:
  %t13 = getelementptr inbounds i8, ptr %t8, i64 8
  %t14 = getelementptr inbounds i8, ptr %t9, i64 8
  %t15 = load double, ptr %t13, align 8
  %t16 = load double, ptr %t14, align 8
  %t17 = fcmp oeq double %t15, %t16
  br i1 %t17, label %L5, label %L1
L5:
  %t18 = getelementptr inbounds i8, ptr %t8, i64 16
  %t19 = getelementptr inbounds i8, ptr %t9, i64 16
  %t20 = load i32, ptr %t18, align 4
  %t21 = load i32, ptr %t19, align 4
  %t22 = icmp eq i32 %t20, %t21
  br i1 %t22, label %L6, label %L1
L6:
  %t23 = getelementptr inbounds i8, ptr %t18, i64 8
  %t24 = getelementptr inbounds i8, ptr %t19, i64 8
  %t25 = load double, ptr %t23, align 8
  %t26 = load double, ptr %t24, align 8
  %t27 = fcmp oeq double %t25, %t26
  br i1 %t27, label %L7, label %L1
L7:
  ret i1 true
L1:
  ret i1 false
}

$"??8Holds@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Both@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v200 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v200, align 8
  %t0 = load ptr, ptr %v200, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L3, label %L1
L3:
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load i32, ptr %t8, align 4
  %t11 = load i32, ptr %t9, align 4
  %t12 = icmp eq i32 %t10, %t11
  br i1 %t12, label %L4, label %L1
L4:
  ret i1 true
L1:
  ret i1 false
}

$"??8Both@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v205 = alloca ptr, align 8
  %v206 = alloca ptr, align 8
  store ptr %a0, ptr %v205, align 8
  store ptr %a1, ptr %v206, align 8
  %t0 = load ptr, ptr %v206, align 8
  %t1 = load ptr, ptr %v205, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NAEBUBase@@0@Z" = comdat any

define linkonce_odr dso_local void @"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v214 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v214, align 8
  %t0 = load ptr, ptr %v214, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUBase@@0@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??M@YA_NAEBUBase@@0@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  br label %L2
L4:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L1, label %L7
L7:
  %t9 = icmp sgt i32 %t6, %t7
  br i1 %t9, label %L2, label %L8
L8:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MNearer@@QEBA?AUweak_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??M@YA_NAEBUBase@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v208 = alloca ptr, align 8
  %v209 = alloca ptr, align 8
  store ptr %a0, ptr %v208, align 8
  store ptr %a1, ptr %v209, align 8
  call void @"?ran@@YAXH@Z"(i32 6)
  %t0 = load ptr, ptr %v208, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v209, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??M@YA_NAEBUBase@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v219 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v219, align 8
  call void @"?ran@@YAXH@Z"(i32 7)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v219, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Member@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v226 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v226, align 8
  call void @"?ran@@YAXH@Z"(i32 9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 @"?greater@strong_ordering@std@@2U12@B", i64 1, i1 false)
  ret void
}

$"??__MHides@@QEBA?AUstrong_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?answer@@YAHUstrong_ordering@std@@@Z"(i8 %a0) comdat {
L0:
  %v102 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v102, align 1
  %t0 = load i8, ptr %v102, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 3000, %t1
  ret i32 %t2
}

$"?answer@@YAHUstrong_ordering@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v234 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v234, align 8
  %t0 = load ptr, ptr %v234, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Member@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??MMember@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  br label %L2
L4:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L1, label %L7
L7:
  %t9 = icmp sgt i32 %t6, %t7
  br i1 %t9, label %L2, label %L8
L8:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MNearerMember@@QEBA?AUweak_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v242 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v242, align 8
  %t0 = load ptr, ptr %v242, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t4, ptr sret([1 x i8]) align 1 %m2, ptr %t5)
  %t6 = load i8, ptr %m2, align 1
  %t7 = icmp ne i8 %t6, 0
  store i8 %t6, ptr %m1, align 1
  br i1 %t7, label %L4, label %L6
L6:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t8 = load i8, ptr %m1, align 1
  store i8 %t8, ptr %ret, align 1
  ret void
}

$"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??N?$Pair@UAlways@@@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v244 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v244, align 8
  %t0 = load ptr, ptr %v244, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__M?$Pair@UAlways@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t3 = load i8, ptr %m0, align 1
  %t4 = add i8 %t3, 1
  %t2 = icmp ult i8 %t4, 2
  ret i1 %t2
}

$"??N?$Pair@UAlways@@@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v242 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v242, align 8
  %t0 = load ptr, ptr %v242, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L4, label %L5
L5:
  %t3 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t3, label %L1, label %L6
L6:
  %t4 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  br i1 %t4, label %L2, label %L7
L7:
  br label %L3
L4:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = call zeroext i1 @"??8Less@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t7, label %L8, label %L9
L9:
  %t8 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t5, ptr %t6)
  br i1 %t8, label %L1, label %L10
L10:
  %t9 = call zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %t6, ptr %t5)
  br i1 %t9, label %L2, label %L11
L11:
  br label %L3
L8:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??N?$Pair@ULess@@@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v244 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v244, align 8
  %t0 = load ptr, ptr %v244, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__M?$Pair@ULess@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t3 = load i8, ptr %m0, align 1
  %t4 = add i8 %t3, 1
  %t2 = icmp ult i8 %t4, 2
  ret i1 %t2
}

$"??N?$Pair@ULess@@@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v242 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v242, align 8
  %t0 = load ptr, ptr %v242, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t1, ptr %t0)
  store i8 %t2, ptr %m0, align 1
  %t3 = load i8, ptr %m0, align 1
  %t4 = icmp ne i8 %t3, 0
  store i8 %t3, ptr %m1, align 1
  br i1 %t4, label %L4, label %L5
L5:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = getelementptr inbounds i8, ptr %t0, i64 16
  %t7 = call i8 @"??__M@YA@AEBUGivenFriend@@0@Z"(ptr %t5, ptr %t6)
  store i8 %t7, ptr %m2, align 1
  %t8 = load i8, ptr %m2, align 1
  %t9 = icmp ne i8 %t8, 0
  store i8 %t8, ptr %m1, align 1
  br i1 %t9, label %L4, label %L6
L6:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t10 = load i8, ptr %m1, align 1
  store i8 %t10, ptr %ret, align 1
  ret void
}

$"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??N?$Pair@UGivenFriend@@@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v244 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v244, align 8
  %t0 = load ptr, ptr %v244, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__M?$Pair@UGivenFriend@@@@QEBA?AUpartial_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t3 = load i8, ptr %m0, align 1
  %t4 = add i8 %t3, 1
  %t2 = icmp ult i8 %t4, 2
  ret i1 %t2
}

$"??N?$Pair@UGivenFriend@@@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MBits@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v253 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v253, align 8
  %t0 = load ptr, ptr %v253, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t4 = load i8, ptr %t1, align 1
  %t5 = trunc i8 %t4 to i3
  %t6 = zext i3 %t5 to i32
  %t7 = load i8, ptr %t0, align 1
  %t8 = trunc i8 %t7 to i3
  %t9 = zext i3 %t8 to i32
  %t10 = icmp ult i32 %t6, %t9
  br i1 %t10, label %L1, label %L4
L4:
  %t11 = icmp ugt i32 %t6, %t9
  br i1 %t11, label %L2, label %L5
L5:
  %t14 = load i8, ptr %t1, align 1
  %t15 = lshr i8 %t14, 3
  %t16 = trunc i8 %t15 to i5
  %t17 = sext i5 %t16 to i32
  %t18 = load i8, ptr %t0, align 1
  %t19 = lshr i8 %t18, 3
  %t20 = trunc i8 %t19 to i5
  %t21 = sext i5 %t20 to i32
  %t22 = icmp slt i32 %t17, %t21
  br i1 %t22, label %L1, label %L6
L6:
  %t23 = icmp sgt i32 %t17, %t21
  br i1 %t23, label %L2, label %L7
L7:
  %t24 = getelementptr inbounds i8, ptr %t1, i64 1
  %t25 = getelementptr inbounds i8, ptr %t0, i64 1
  %t28 = load i24, ptr %t24, align 1
  %t29 = lshr i24 %t28, 4
  %t30 = trunc i24 %t29 to i20
  %t31 = zext i20 %t30 to i32
  %t32 = load i24, ptr %t25, align 1
  %t33 = lshr i24 %t32, 4
  %t34 = trunc i24 %t33 to i20
  %t35 = zext i20 %t34 to i32
  %t36 = icmp ult i32 %t31, %t35
  br i1 %t36, label %L1, label %L8
L8:
  %t37 = icmp ugt i32 %t31, %t35
  br i1 %t37, label %L2, label %L9
L9:
  %t38 = getelementptr inbounds i8, ptr %t1, i64 4
  %t39 = getelementptr inbounds i8, ptr %t0, i64 4
  %t42 = load i8, ptr %t38, align 1
  %t43 = trunc i8 %t42 to i1
  %t44 = load i8, ptr %t39, align 1
  %t45 = trunc i8 %t44 to i1
  %t46 = icmp ult i1 %t43, %t45
  br i1 %t46, label %L1, label %L10
L10:
  %t47 = icmp ugt i1 %t43, %t45
  br i1 %t47, label %L2, label %L11
L11:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MBits@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Virtual@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v259 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v259, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v259, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  %t4 = load i32, ptr %v259, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Virtual@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MLeft@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v269 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v269, align 8
  %t0 = load ptr, ptr %v269, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  call void @"??__MVirtual@@QEBA@AEBU0@@Z"(ptr %t6, ptr sret([1 x i8]) align 1 %m0, ptr %t11)
  %t12 = load i8, ptr %m0, align 1
  %t13 = icmp ne i8 %t12, 0
  store i8 %t12, ptr %m1, align 1
  br i1 %t13, label %L4, label %L5
L5:
  %t14 = getelementptr inbounds i8, ptr %t1, i64 8
  %t15 = getelementptr inbounds i8, ptr %t0, i64 8
  %t16 = load i32, ptr %t14, align 4
  %t17 = load i32, ptr %t15, align 4
  %t18 = icmp slt i32 %t16, %t17
  br i1 %t18, label %L1, label %L6
L6:
  %t19 = icmp sgt i32 %t16, %t17
  br i1 %t19, label %L2, label %L7
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t20 = load i8, ptr %m1, align 1
  store i8 %t20, ptr %ret, align 1
  ret void
}

$"??__MLeft@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Right@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v274 = alloca i32, align 4
  %v275 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v274, align 4
  store i32 %a1, ptr %v275, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Right@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = load i32, ptr %v274, align 4
  %t4 = call ptr @"??0Virtual@@QEAA@H@Z"(ptr %t2, i32 %t3)
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %v275, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Right@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Right@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v277 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v277, align 8
  %t0 = load ptr, ptr %v277, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  %t12 = load i32, ptr %t6, align 4
  %t13 = load i32, ptr %t11, align 4
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L2, label %L1
L2:
  %t15 = getelementptr inbounds i8, ptr %t6, i64 4
  %t16 = getelementptr inbounds i8, ptr %t11, i64 4
  %t17 = call zeroext i1 @"??8Always@@QEBA_NAEBU0@@Z"(ptr %t15, ptr %t16)
  br i1 %t17, label %L3, label %L1
L3:
  %t18 = getelementptr inbounds i8, ptr %t1, i64 8
  %t19 = getelementptr inbounds i8, ptr %t0, i64 8
  %t20 = load i32, ptr %t18, align 4
  %t21 = load i32, ptr %t19, align 4
  %t22 = icmp eq i32 %t20, %t21
  br i1 %t22, label %L4, label %L1
L4:
  ret i1 true
L1:
  ret i1 false
}

$"??8Right@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?ran@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  call void @"?in@@YAXH@Z"(i32 %t0)
  ret void
}

$"?ran@@YAXH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MLess@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v116, align 8
  call void @"?ran@@YAXH@Z"(i32 2)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v116, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??MLess@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v123, align 8
  call void @"?ran@@YAXH@Z"(i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 @"?equivalent@weak_ordering@std@@2U12@B", i64 1, i1 false)
  ret void
}

$"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MMember@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v221 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v221, align 8
  call void @"?ran@@YAXH@Z"(i32 8)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v221, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??MMember@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??__MVirtual@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v261 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v261, align 8
  %t0 = load ptr, ptr %v261, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @"??__MAlways@@QEBA?AUweak_ordering@std@@AEBU0@@Z"(ptr %t6, ptr sret([1 x i8]) align 1 %m0, ptr %t7)
  %t8 = load i8, ptr %m0, align 1
  %t9 = icmp ne i8 %t8, 0
  store i8 %t8, ptr %m1, align 1
  br i1 %t9, label %L6, label %L7
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L6:
  %t10 = load i8, ptr %m1, align 1
  store i8 %t10, ptr %ret, align 1
  ret void
}

$"??__MVirtual@@QEBA@AEBU0@@Z" = comdat any

$"??_8Left@@7B@" = comdat any

@"??_8Left@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Joined@@7BLeft@@@" = comdat any

@"??_8Joined@@7BLeft@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8Joined@@7BRight@@@" = comdat any

@"??_8Joined@@7BRight@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Right@@7B@" = comdat any

@"??_8Right@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

