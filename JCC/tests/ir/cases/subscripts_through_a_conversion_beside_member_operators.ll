target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?str@@3QBDB" = internal constant [4 x i8] c"abc\00", align 1

@"?cells@@3PAHA" = internal global [4 x i32] [i32 10, i32 20, i32 30, i32 40], align 16

@"?nums@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  %v70 = alloca [1 x i8], align 1
  %v71 = alloca [1 x i8], align 1
  %v72 = alloca i32, align 4
  %v73 = alloca ptr, align 8
  %t0 = call i32 @"??$f@AEAUB@@_N@@YAHAEAUB@@_N@Z"(ptr %v66, i1 zeroext true)
  %t1 = call i32 @"??$f@AEAUD@@_N@@YAHAEAUD@@_N@Z"(ptr %v67, i1 zeroext true)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@AEAUN@@_N@@YAHAEAUN@@_N@Z"(ptr %v68, i1 zeroext true)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v72, align 4
  %t5 = load i32, ptr %v72, align 4
  %t6 = mul nsw i32 %t5, 7
  %t7 = call ptr @"??BB@@QEGAAPEBDXZ"(ptr %v66)
  %t8 = zext i1 true to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  %t13 = call ptr @"??BD@@QEGAAPEBDXZ"(ptr %v67)
  %t14 = sext i32 1 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = call ptr @"??BN@@QEGAAPEBDXZ"(ptr %v68)
  %t20 = sext i32 1 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = call i32 @"??$h@AEAUB@@@@YAHAEAUB@@@Z"(ptr %v66)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$h@AEAUD@@@@YAHAEAUD@@@Z"(ptr %v67)
  %t28 = add nsw i32 %t26, %t27
  %t29 = call i32 @"??$h@AEAUN@@@@YAHAEAUN@@@Z"(ptr %v68)
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v72, align 4
  %t31 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  store i32 5, ptr %t34, align 4
  %t35 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t41 = sext i32 2 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t44, %t39
  store i32 %t45, ptr %t43, align 4
  %t46 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t47 = sext i32 3 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %t46, i64 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr %t49, align 4
  %t52 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  store ptr %t55, ptr %v73, align 8
  %t56 = load ptr, ptr %v73, align 8
  store i32 77, ptr %t56, align 4
  %t57 = load i32, ptr %v72, align 4
  %t58 = mul nsw i32 %t57, 7
  %t59 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %t59, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t58, %t63
  %t65 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t66 = sext i32 1 to i64
  %t67 = mul i64 %t66, 4
  %t68 = getelementptr inbounds i8, ptr %t65, i64 %t67
  %t69 = load i32, ptr %t68, align 4
  %t70 = mul nsw i32 %t69, 3
  %t71 = add nsw i32 %t64, %t70
  %t72 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t73 = sext i32 2 to i64
  %t74 = mul i64 %t73, 4
  %t75 = getelementptr inbounds i8, ptr %t72, i64 %t74
  %t76 = load i32, ptr %t75, align 4
  %t77 = mul nsw i32 %t76, 5
  %t78 = add nsw i32 %t71, %t77
  %t79 = call ptr @"??BW@@QEGAAPEAHXZ"(ptr %v69)
  %t80 = sext i32 3 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr %t79, i64 %t81
  %t83 = load i32, ptr %t82, align 4
  %t84 = mul nsw i32 %t83, 11
  %t85 = add nsw i32 %t78, %t84
  store i32 %t85, ptr %v72, align 4
  %t86 = load i32, ptr %v72, align 4
  %t87 = mul nsw i32 %t86, 7
  %t88 = call ptr @"??BR@@QEHAAPEAHXZ"(ptr %v70)
  %t89 = sext i32 1 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr %t88, i64 %t90
  %t92 = load i32, ptr %t91, align 4
  %t93 = add nsw i32 %t87, %t92
  %t94 = load i8, ptr %m0, align 1
  %t95 = call i32 @"??AR@@QEAAHUK@@@Z"(ptr %v70, i8 %t94)
  %t96 = add nsw i32 %t93, %t95
  %t97 = call i32 @"?ce@@YAHXZ"()
  %t98 = add nsw i32 %t96, %t97
  %t99 = call i32 @"?ce@@YAHXZ"()
  %t100 = add nsw i32 %t98, %t99
  store i32 %t100, ptr %v72, align 4
  %t101 = load i32, ptr %v72, align 4
  %t102 = mul nsw i32 %t101, 64
  %t103 = call i32 @"??$usable@AEAUD@@@@YAHXZ"()
  %t104 = add nsw i32 %t102, %t103
  %t105 = call i32 @"??$usable@AEBUD@@@@YAHXZ"()
  %t106 = mul nsw i32 %t105, 2
  %t107 = add nsw i32 %t104, %t106
  %t108 = call i32 @"??$usable@UD@@@@YAHXZ"()
  %t109 = mul nsw i32 %t108, 4
  %t110 = add nsw i32 %t107, %t109
  %t111 = call i32 @"??$usable@UR@@@@YAHXZ"()
  %t112 = mul nsw i32 %t111, 8
  %t113 = add nsw i32 %t110, %t112
  %t114 = call i32 @"??$usable@AEAUR@@@@YAHXZ"()
  %t115 = mul nsw i32 %t114, 16
  %t116 = add nsw i32 %t113, %t115
  ret i32 %t116
}

define linkonce_odr dso_local i32 @"??$f@AEAUB@@_N@@YAHAEAUB@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  store ptr %a0, ptr %v54, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v55, align 1
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call ptr @"??BB@@QEGAAPEBDXZ"(ptr %t1)
  %t3 = load i8, ptr %v55, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  ret i32 %t8
}

$"??$f@AEAUB@@_N@@YAHAEAUB@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUD@@_N@@YAHAEAUD@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  store ptr %a0, ptr %v54, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v55, align 1
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call ptr @"??BD@@QEGAAPEBDXZ"(ptr %t1)
  %t3 = load i8, ptr %v55, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  ret i32 %t8
}

$"??$f@AEAUD@@_N@@YAHAEAUD@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUN@@_N@@YAHAEAUN@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca i8, align 1
  store ptr %a0, ptr %v54, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v55, align 1
  %t1 = load ptr, ptr %v54, align 8
  %t2 = call ptr @"??BN@@QEGAAPEBDXZ"(ptr %t1)
  %t3 = load i8, ptr %v55, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  ret i32 %t8
}

$"??$f@AEAUN@@_N@@YAHAEAUN@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??BB@@QEGAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?str@@3QBDB"
}

$"??BB@@QEGAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??BD@@QEGAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?str@@3QBDB"
}

$"??BD@@QEGAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??BN@@QEGAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?str@@3QBDB"
}

$"??BN@@QEGAAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@AEAUB@@@@YAHAEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call ptr @"??BB@@QEGAAPEBDXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

$"??$h@AEAUB@@@@YAHAEAUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@AEAUD@@@@YAHAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call ptr @"??BD@@QEGAAPEBDXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

$"??$h@AEAUD@@@@YAHAEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@AEAUN@@@@YAHAEAUN@@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call ptr @"??BN@@QEGAAPEBDXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

$"??$h@AEAUN@@@@YAHAEAUN@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BW@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?cells@@3PAHA"
}

$"??BW@@QEGAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BR@@QEHAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?cells@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BR@@QEHAAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??AR@@QEAAHUK@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v40, align 1
  ret i32 1
}

$"??AR@@QEAAHUK@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?ce@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v50 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v50, i8 0, i64 8, i1 false)
  store ptr @"?nums@@3QBHB", ptr %v50, align 8
  %t0 = call ptr @"??BC@@QEBAPEBHXZ"(ptr %v50)
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i8, ptr %m0, align 1
  %t7 = call i32 @"??AC@@QEBAHUK@@@Z"(ptr %v50, i8 %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"??BC@@QEBAPEBHXZ"(ptr %v50)
  %t11 = zext i1 true to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

$"?ce@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$usable@AEAUD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$usable@AEAUD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$usable@AEBUD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$usable@AEBUD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$usable@UD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$usable@UD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$usable@UR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$usable@UR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$usable@AEAUR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$usable@AEAUR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BC@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BC@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??AC@@QEBAHUK@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v46, align 1
  ret i32 7
}

$"??AC@@QEBAHUK@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

