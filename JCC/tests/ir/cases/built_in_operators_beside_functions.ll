target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define dso_local zeroext i1 @"??8@YA_NAEBHW4Kind@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i1 false
}

define dso_local zeroext i1 @"??9@YA_NAEBJAEBW4Kind@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i1 false
}

define dso_local zeroext i1 @"??8apart@@YA_NAEBHW4Kind@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i1 false
}

define dso_local zeroext i1 @"?equal@apart@@YA_NW4Kind@@AEAUSingle@1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  store i32 %a0, ptr %v38, align 4
  store ptr %a1, ptr %v39, align 8
  %t0 = load i32, ptr %v38, align 4
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call i32 @"??BSingle@apart@@QEBA?AW4Kind@@XZ"(ptr %t1)
  %t3 = icmp eq i32 %t0, %t2
  ret i1 %t3
}

define dso_local zeroext i1 @"?unequal@apart@@YA_NW4Kind@@AEAUSingle@1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  store i32 %a0, ptr %v41, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = load i32, ptr %v41, align 4
  %t1 = load ptr, ptr %v42, align 8
  %t2 = call i32 @"??BSingle@apart@@QEBA?AW4Kind@@XZ"(ptr %t1)
  %t3 = icmp ne i32 %t0, %t2
  ret i1 %t3
}

define dso_local zeroext i1 @"??8@YA_N$$QEAW4Mark@@AEAPEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v98 = alloca [1 x i8], align 1
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca [1 x i8], align 1
  %v101 = alloca [3 x i32], align 4
  %v102 = alloca ptr, align 8
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [8 x i8], align 8
  %v106 = alloca i32, align 4
  %v107 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BBoth@@QEBA?AW4Kind@@XZ"(ptr %v98)
  %t1 = icmp ne i32 0, %t0
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load i32, ptr @"?called@@3HA", align 4
  %t4 = icmp ne i32 %t3, 1
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t6 = call i32 @"??BBoth@@QEBA?AW4Kind@@XZ"(ptr %v98)
  %t7 = icmp eq i32 1, %t6
  %t8 = xor i1 %t7, true
  br i1 %t8, label %L6, label %L5
L5:
  %t9 = load i32, ptr @"?called@@3HA", align 4
  %t10 = icmp ne i32 %t9, 2
  br label %L6
L6:
  %t11 = phi i1 [ true, %L4 ], [ %t10, %L5 ]
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t12 = call i32 @"??BSingle@@QEBA?AW4Kind@@XZ"(ptr %v99)
  %t13 = icmp ne i32 1, %t12
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = load i32, ptr @"?called@@3HA", align 4
  %t15 = icmp ne i32 %t14, 3
  br label %L10
L10:
  %t16 = phi i1 [ true, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t17 = call i32 @"??BSingle@@QEBA?AW4Kind@@XZ"(ptr %v99)
  %t18 = icmp eq i32 1, %t17
  %t19 = xor i1 %t18, true
  br i1 %t19, label %L14, label %L13
L13:
  %t20 = load i32, ptr @"?called@@3HA", align 4
  %t21 = icmp ne i32 %t20, 4
  br label %L14
L14:
  %t22 = phi i1 [ true, %L12 ], [ %t21, %L13 ]
  br i1 %t22, label %L15, label %L16
L15:
  ret i32 4
L16:
  %t23 = call zeroext i1 @"?equal@apart@@YA_NW4Kind@@AEAUSingle@1@@Z"(i32 1, ptr %v100)
  %t24 = xor i1 %t23, true
  br i1 %t24, label %L18, label %L17
L17:
  %t25 = load i32, ptr @"?called@@3HA", align 4
  %t26 = icmp ne i32 %t25, 5
  br label %L18
L18:
  %t27 = phi i1 [ true, %L16 ], [ %t26, %L17 ]
  br i1 %t27, label %L19, label %L20
L19:
  ret i32 5
L20:
  %t28 = call zeroext i1 @"?unequal@apart@@YA_NW4Kind@@AEAUSingle@1@@Z"(i32 1, ptr %v100)
  br i1 %t28, label %L22, label %L21
L21:
  %t29 = load i32, ptr @"?called@@3HA", align 4
  %t30 = icmp ne i32 %t29, 6
  br label %L22
L22:
  %t31 = phi i1 [ true, %L20 ], [ %t30, %L21 ]
  br i1 %t31, label %L23, label %L24
L23:
  ret i32 6
L24:
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 12, i1 false)
  store i32 10, ptr %v101, align 4
  %t32 = getelementptr inbounds i8, ptr %v101, i64 4
  store i32 11, ptr %t32, align 4
  %t33 = getelementptr inbounds i8, ptr %v101, i64 8
  store i32 12, ptr %t33, align 4
  store ptr %v101, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v103, i8 0, i64 4, i1 false)
  store i32 1, ptr %v103, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  store i32 2, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v105, i8 0, i64 8, i1 false)
  store ptr %v101, ptr %v105, align 8
  store i32 0, ptr @"?called@@3HA", align 4
  %t34 = call zeroext i1 @"??BIndex@@QEBA_NXZ"(ptr %v103)
  %t35 = load ptr, ptr %v102, align 8
  %t36 = zext i1 %t34 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp ne i32 %t39, 11
  br i1 %t40, label %L26, label %L25
L25:
  %t41 = load i32, ptr @"?called@@3HA", align 4
  %t42 = icmp ne i32 %t41, 1
  br label %L26
L26:
  %t43 = phi i1 [ true, %L24 ], [ %t42, %L25 ]
  br i1 %t43, label %L27, label %L28
L27:
  ret i32 7
L28:
  %t44 = load ptr, ptr %v102, align 8
  %t45 = call zeroext i1 @"??BIndex@@QEBA_NXZ"(ptr %v103)
  %t46 = zext i1 %t45 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t44, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = icmp ne i32 %t49, 11
  br i1 %t50, label %L30, label %L29
L29:
  %t51 = load i32, ptr @"?called@@3HA", align 4
  %t52 = icmp ne i32 %t51, 2
  br label %L30
L30:
  %t53 = phi i1 [ true, %L28 ], [ %t52, %L29 ]
  br i1 %t53, label %L31, label %L32
L31:
  ret i32 8
L32:
  %t54 = call i32 @"??BIndex@@QEAAHXZ"(ptr %v104)
  %t55 = load ptr, ptr %v102, align 8
  %t56 = sext i32 %t54 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = icmp ne i32 %t59, 12
  br i1 %t60, label %L34, label %L33
L33:
  %t61 = load i32, ptr @"?called@@3HA", align 4
  %t62 = icmp ne i32 %t61, 9
  br label %L34
L34:
  %t63 = phi i1 [ true, %L32 ], [ %t62, %L33 ]
  br i1 %t63, label %L35, label %L36
L35:
  ret i32 9
L36:
  %t64 = call ptr @"??BPointer@@QEGAAPEAHXZ"(ptr %v105)
  %t65 = sext i32 1 to i64
  %t66 = mul i64 %t65, 4
  %t67 = getelementptr inbounds i8, ptr %t64, i64 %t66
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp ne i32 %t68, 11
  br i1 %t69, label %L38, label %L37
L37:
  %t70 = load i32, ptr @"?called@@3HA", align 4
  %t71 = icmp ne i32 %t70, 10
  br label %L38
L38:
  %t72 = phi i1 [ true, %L36 ], [ %t71, %L37 ]
  br i1 %t72, label %L39, label %L40
L39:
  ret i32 10
L40:
  %t73 = call ptr @"??BPointer@@QEGAAPEAHXZ"(ptr %v105)
  %t74 = sext i32 2 to i64
  %t75 = mul i64 %t74, 4
  %t76 = getelementptr inbounds i8, ptr %t73, i64 %t75
  %t77 = load i32, ptr %t76, align 4
  %t78 = icmp ne i32 %t77, 12
  br i1 %t78, label %L42, label %L41
L41:
  %t79 = load i32, ptr @"?called@@3HA", align 4
  %t80 = icmp ne i32 %t79, 11
  br label %L42
L42:
  %t81 = phi i1 [ true, %L40 ], [ %t80, %L41 ]
  br i1 %t81, label %L43, label %L44
L43:
  ret i32 11
L44:
  %t82 = call ptr @"??BPointer@@QEGAAPEAHXZ"(ptr %v105)
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 4
  %t85 = getelementptr inbounds i8, ptr %t82, i64 %t84
  %t86 = icmp ne ptr %t85, %v101
  br i1 %t86, label %L46, label %L45
L45:
  %t87 = load i32, ptr @"?called@@3HA", align 4
  %t88 = icmp ne i32 %t87, 12
  br label %L46
L46:
  %t89 = phi i1 [ true, %L44 ], [ %t88, %L45 ]
  br i1 %t89, label %L47, label %L48
L47:
  ret i32 12
L48:
  %t90 = call i32 @"??$assigns@AEBUTied@@AEBU1@@@YAHXZ"()
  %t91 = icmp ne i32 %t90, 0
  br i1 %t91, label %L49, label %L50
L49:
  ret i32 13
L50:
  %t92 = call i32 @"??$assigns@AEBUTied@@_N@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 1
  br i1 %t93, label %L51, label %L52
L51:
  ret i32 14
L52:
  %t94 = call i32 @"??$adds@AEBUTied@@AEBU1@@@YAHXZ"()
  %t95 = icmp ne i32 %t94, 0
  br i1 %t95, label %L53, label %L54
L53:
  ret i32 15
L54:
  %t96 = call i32 @"??$indexes@AEBUIndex@@AEAPEAH@@YAHXZ"()
  %t97 = icmp ne i32 %t96, 1
  br i1 %t97, label %L55, label %L56
L55:
  ret i32 16
L56:
  %t98 = call i32 @"??$indexes@AEAUPointer@@W4Kind@@@@YAHXZ"()
  %t99 = icmp ne i32 %t98, 1
  br i1 %t99, label %L57, label %L58
L57:
  ret i32 17
L58:
  %t100 = call i32 @"??$indexes@AEBUPointer@@W4Kind@@@@YAHXZ"()
  %t101 = icmp ne i32 %t100, 0
  br i1 %t101, label %L59, label %L60
L59:
  ret i32 18
L60:
  %t102 = call i32 @"??$equals@W4Mark@@AEAPEAH@@YAHXZ"()
  %t103 = icmp ne i32 %t102, 1
  br i1 %t103, label %L61, label %L62
L61:
  ret i32 19
L62:
  %t104 = call i32 @"??$equals@AEAW4Mark@@AEAPEAH@@YAHXZ"()
  %t105 = icmp ne i32 %t104, 0
  br i1 %t105, label %L63, label %L64
L63:
  ret i32 20
L64:
  %t106 = call i32 @"??$equals@W4Kind@@AEAPEAH@@YAHXZ"()
  %t107 = icmp ne i32 %t106, 0
  br i1 %t107, label %L65, label %L66
L65:
  ret i32 21
L66:
  store i32 0, ptr @"?called@@3HA", align 4
  store i32 0, ptr %m0, align 4
  %t108 = call zeroext i1 @"??8@YA_N$$QEAW4Mark@@AEAPEAH@Z"(ptr %m0, ptr %v102)
  %t109 = xor i1 %t108, true
  br i1 %t109, label %L68, label %L67
L67:
  %t110 = load i32, ptr @"?called@@3HA", align 4
  %t111 = icmp ne i32 %t110, 1
  br label %L68
L68:
  %t112 = phi i1 [ true, %L66 ], [ %t111, %L67 ]
  br i1 %t112, label %L69, label %L70
L69:
  ret i32 22
L70:
  store i32 3, ptr %v106, align 4
  %t113 = call ptr @"??0Text@@QEAA@H@Z"(ptr %v107, i32 1)
  %t114 = call ptr @"??BText@@QEBAPEBDXZ"(ptr %v107)
  %t115 = icmp ne ptr %t114, null
  %t116 = zext i1 %t115 to i8
  store i8 %t116, ptr %m1, align 1
  %t117 = load i32, ptr %v106, align 4
  %t118 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m2, i32 %t117)
  %t119 = call zeroext i1 @"??Y@YA_N$$QEAUText@@AEB_N@Z"(ptr %m2, ptr %m1)
  %t120 = xor i1 %t119, true
  br i1 %t120, label %L72, label %L71
L71:
  %t121 = load i32, ptr @"?called@@3HA", align 4
  %t122 = icmp ne i32 %t121, 102
  br label %L72
L72:
  %t123 = phi i1 [ true, %L70 ], [ %t122, %L71 ]
  br i1 %t123, label %L74, label %L73
L73:
  %t124 = load i32, ptr %v106, align 4
  %t125 = icmp ne i32 %t124, 3
  br label %L74
L74:
  %t126 = phi i1 [ true, %L72 ], [ %t125, %L73 ]
  br i1 %t126, label %L75, label %L76
L75:
  ret i32 23
L76:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??BSingle@apart@@QEBA?AW4Kind@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i32 1
}

$"??BSingle@apart@@QEBA?AW4Kind@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BBoth@@QEBA?AW4Kind@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i32 1
}

$"??BBoth@@QEBA?AW4Kind@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BSingle@@QEBA?AW4Kind@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret i32 1
}

$"??BSingle@@QEBA?AW4Kind@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BIndex@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t3, 0
  ret i1 %t4
}

$"??BIndex@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BIndex@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 7
  store i32 %t1, ptr @"?called@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??BIndex@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPointer@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  ret ptr %t3
}

$"??BPointer@@QEGAAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigns@AEBUTied@@AEBU1@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$assigns@AEBUTied@@AEBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigns@AEBUTied@@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$assigns@AEBUTied@@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$adds@AEBUTied@@AEBU1@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$adds@AEBUTied@@AEBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$indexes@AEBUIndex@@AEAPEAH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$indexes@AEBUIndex@@AEAPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$indexes@AEAUPointer@@W4Kind@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$indexes@AEAUPointer@@W4Kind@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$indexes@AEBUPointer@@W4Kind@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$indexes@AEBUPointer@@W4Kind@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$equals@W4Mark@@AEAPEAH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$equals@W4Mark@@AEAPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$equals@AEAW4Mark@@AEAPEAH@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$equals@AEAW4Mark@@AEAPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$equals@W4Kind@@AEAPEAH@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$equals@W4Kind@@AEAPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BText@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret ptr @.str.0
}

$"??BText@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Y@YA_N$$QEAUText@@AEB_N@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  store ptr %a1, ptr %v95, align 8
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  %t2 = load ptr, ptr %v95, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i8 %t3 to i1
  ret i1 %t4
}

$"??Y@YA_N$$QEAUText@@AEB_N@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

