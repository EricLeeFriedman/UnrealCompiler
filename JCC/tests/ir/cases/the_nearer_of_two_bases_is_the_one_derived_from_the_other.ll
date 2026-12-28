target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHUP1@@@Z"(i32 %a0) {
L0:
  %v33 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v33, align 4
  ret i32 1
}

define dso_local i32 @"?f@@YAHUP2@@@Z"(i32 %a0) {
L0:
  %v35 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 2
}

define dso_local i32 @"?g@@YAHAEBUP1@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAH$$QEAUP2@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 2
}

define dso_local i32 @"?h@@YAHPEAUP1@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 1
}

define dso_local i32 @"?h@@YAHPEBUP2@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 2
}

define dso_local i32 @"?k@@YAHPEQD@@H@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  ret i32 1
}

define dso_local i32 @"?k@@YAHPEQE@@H@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  ret i32 2
}

define dso_local i32 @"?m@@YAHPEQQ@@H@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  ret i32 1
}

define dso_local i32 @"?m@@YAHPEQE@@H@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  ret i32 2
}

define dso_local i32 @"?n@@YAHPEQR2@@H@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 1
}

define dso_local i32 @"?n@@YAHPEQR3@@H@Z"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  ret i32 2
}

define dso_local i32 @"?o@@YAHAEAUP1@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  ret i32 1
}

define dso_local i32 @"?o@@YAHAEAUQ@@@Z"(ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  ret i32 2
}

define dso_local i32 @"?o@@YAHAEAUP2@@@Z"(ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  ret i32 3
}

define dso_local i32 @"?o2@@YAHAEAUQ@@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  ret i32 2
}

define dso_local i32 @"?o2@@YAHAEAUP2@@@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  ret i32 3
}

define dso_local i32 @"?two@@YAHAEAUP1@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %a0, ptr %v73, align 8
  store i32 %a1, ptr %v74, align 4
  ret i32 1
}

define dso_local i32 @"?two@@YAHAEAUP2@@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %a0, ptr %v76, align 8
  store i32 %a1, ptr %v77, align 4
  ret i32 2
}

define dso_local i32 @"?tw@@YAHAEAUP1@@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %a0, ptr %v79, align 8
  store i32 %a1, ptr %v80, align 4
  ret i32 1
}

define dso_local i32 @"?tw@@YAHAEAUP2@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr %a0, ptr %v82, align 8
  store i32 %a1, ptr %v83, align 4
  ret i32 2
}

define dso_local i32 @"?f@twice@@YAHUA@1@@Z"(i32 %a0) {
L0:
  %v151 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v151, align 4
  ret i32 1
}

define dso_local i32 @"?f@twice@@YAHUB@1@@Z"(i64 %a0) {
L0:
  %v153 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v153, align 4
  ret i32 2
}

define dso_local i32 @"?g@twice@@YAHAEBUA@1@@Z"(ptr %a0) {
L0:
  %v155 = alloca ptr, align 8
  store ptr %a0, ptr %v155, align 8
  ret i32 1
}

define dso_local i32 @"?g@twice@@YAHAEBUB@1@@Z"(ptr %a0) {
L0:
  %v157 = alloca ptr, align 8
  store ptr %a0, ptr %v157, align 8
  ret i32 2
}

define dso_local i32 @"?h@twice@@YAHPEAUA@1@@Z"(ptr %a0) {
L0:
  %v159 = alloca ptr, align 8
  store ptr %a0, ptr %v159, align 8
  ret i32 1
}

define dso_local i32 @"?h@twice@@YAHPEAUB@1@@Z"(ptr %a0) {
L0:
  %v161 = alloca ptr, align 8
  store ptr %a0, ptr %v161, align 8
  ret i32 2
}

define dso_local i32 @"?h@twice@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v163 = alloca ptr, align 8
  store ptr %a0, ptr %v163, align 8
  ret i32 3
}

define dso_local i32 @"?f@lists@@YAHU?$initializer_list@UP1@@@std@@@Z"(ptr %a0) {
L0:
  %v173 = alloca ptr, align 8
  store ptr %a0, ptr %v173, align 8
  ret i32 1
}

define dso_local i32 @"?f@lists@@YAHU?$initializer_list@UP2@@@std@@@Z"(ptr %a0) {
L0:
  %v175 = alloca ptr, align 8
  store ptr %a0, ptr %v175, align 8
  ret i32 2
}

define dso_local i32 @"?g@lists@@YAHU?$initializer_list@UQ@@@std@@@Z"(ptr %a0) {
L0:
  %v177 = alloca ptr, align 8
  store ptr %a0, ptr %v177, align 8
  ret i32 1
}

define dso_local i32 @"?g@lists@@YAHU?$initializer_list@UP2@@@std@@@Z"(ptr %a0) {
L0:
  %v179 = alloca ptr, align 8
  store ptr %a0, ptr %v179, align 8
  ret i32 2
}

define dso_local i32 @"?h@lists@@YAHAEAY01$$CBUP1@@@Z"(ptr %a0) {
L0:
  %v181 = alloca ptr, align 8
  store ptr %a0, ptr %v181, align 8
  ret i32 1
}

define dso_local i32 @"?h@lists@@YAHAEAY01$$CBUP2@@@Z"(ptr %a0) {
L0:
  %v183 = alloca ptr, align 8
  store ptr %a0, ptr %v183, align 8
  ret i32 2
}

define dso_local i32 @"?k@lists@@YAHAEAY01$$CBUA@twice@@@Z"(ptr %a0) {
L0:
  %v185 = alloca ptr, align 8
  store ptr %a0, ptr %v185, align 8
  ret i32 1
}

define dso_local i32 @"?k@lists@@YAHAEAY01$$CBUB@twice@@@Z"(ptr %a0) {
L0:
  %v187 = alloca ptr, align 8
  store ptr %a0, ptr %v187, align 8
  ret i32 2
}

define dso_local i32 @"?m@lists@@YAHU?$initializer_list@PEBUP1@@@std@@@Z"(ptr %a0) {
L0:
  %v189 = alloca ptr, align 8
  store ptr %a0, ptr %v189, align 8
  ret i32 1
}

define dso_local i32 @"?m@lists@@YAHU?$initializer_list@PEBUP2@@@std@@@Z"(ptr %a0) {
L0:
  %v191 = alloca ptr, align 8
  store ptr %a0, ptr %v191, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [16 x i8], align 4
  %v202 = alloca i32, align 4
  store i32 0, ptr %v202, align 4
  %t0 = load i32, ptr %v202, align 4
  %t1 = mul i32 %t0, 3
  %t2 = zext i1 false to i32
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v202, align 4
  %t4 = load i32, ptr %v202, align 4
  %t5 = mul i32 %t4, 3
  %t6 = zext i1 true to i32
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v202, align 4
  %t8 = load i32, ptr %v202, align 4
  %t9 = mul i32 %t8, 3
  %t10 = zext i1 false to i32
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v202, align 4
  %t12 = load i32, ptr %v202, align 4
  %t13 = mul i32 %t12, 3
  %t14 = zext i1 true to i32
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v202, align 4
  %t16 = load i32, ptr %v202, align 4
  %t17 = mul i32 %t16, 3
  %t18 = zext i1 true to i32
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v202, align 4
  %t20 = load i32, ptr %v202, align 4
  %t21 = mul i32 %t20, 3
  %t22 = zext i1 false to i32
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v202, align 4
  %t24 = load i32, ptr %v202, align 4
  %t25 = mul i32 %t24, 3
  %t26 = zext i1 false to i32
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v202, align 4
  %t28 = load i32, ptr %v202, align 4
  %t29 = mul i32 %t28, 3
  %t30 = zext i1 true to i32
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v202, align 4
  %t32 = load i32, ptr %v202, align 4
  %t33 = mul i32 %t32, 3
  %t34 = zext i1 false to i32
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v202, align 4
  %t36 = load i32, ptr %v202, align 4
  %t37 = mul i32 %t36, 3
  %t38 = zext i1 false to i32
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v202, align 4
  %t40 = load i32, ptr %v202, align 4
  %t41 = mul i32 %t40, 3
  %t42 = zext i1 false to i32
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v202, align 4
  %t44 = load i32, ptr %v202, align 4
  %t45 = mul i32 %t44, 3
  %t46 = zext i1 false to i32
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v202, align 4
  %t48 = load i32, ptr %v202, align 4
  %t49 = mul i32 %t48, 3
  %t50 = zext i1 false to i32
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v202, align 4
  %t52 = load i32, ptr %v202, align 4
  %t53 = mul i32 %t52, 3
  %t54 = zext i1 false to i32
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v202, align 4
  %t56 = load i32, ptr %v202, align 4
  %t57 = mul i32 %t56, 3
  %t58 = zext i1 true to i32
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v202, align 4
  %t60 = load i32, ptr %v202, align 4
  %t61 = mul i32 %t60, 3
  %t62 = zext i1 false to i32
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v202, align 4
  %t64 = load i32, ptr %v202, align 4
  %t65 = mul i32 %t64, 3
  %t66 = icmp eq i32 0, -1
  %t67 = add i32 0, 4
  %t68 = select i1 %t66, i32 -1, i32 %t67
  %t69 = call i32 @"?k@@YAHPEQD@@H@Z"(i32 %t68)
  %t70 = add i32 %t65, %t69
  store i32 %t70, ptr %v202, align 4
  %t71 = load i32, ptr %v202, align 4
  %t72 = mul i32 %t71, 3
  %t73 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  %t74 = getelementptr inbounds i8, ptr %t73, i64 4
  %t75 = call i32 @"?o2@@YAHAEAUQ@@@Z"(ptr %t74)
  %t76 = add i32 %t72, %t75
  store i32 %t76, ptr %v202, align 4
  %t77 = load i32, ptr %v202, align 4
  %t78 = mul i32 %t77, 3
  %t79 = call ptr @"??BConv@@QEBAAEAUD@@XZ"(ptr %m0)
  %t80 = getelementptr inbounds i8, ptr %t79, i64 4
  %t81 = call i32 @"?o2@@YAHAEAUQ@@@Z"(ptr %t80)
  %t82 = add i32 %t78, %t81
  store i32 %t82, ptr %v202, align 4
  %t83 = load i32, ptr %v202, align 4
  %t84 = mul i32 %t83, 3
  %t85 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  %t86 = call i32 @"?two@@YAHAEAUP1@@H@Z"(ptr %t85, i32 1)
  %t87 = add i32 %t84, %t86
  store i32 %t87, ptr %v202, align 4
  %t88 = load i32, ptr %v202, align 4
  %t89 = mul i32 %t88, 3
  %t90 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  %t91 = getelementptr inbounds i8, ptr %t90, i64 4
  %t92 = call i32 @"?tw@@YAHAEAUP2@@H@Z"(ptr %t91, i32 1)
  %t93 = add i32 %t89, %t92
  store i32 %t93, ptr %v202, align 4
  %t94 = load i32, ptr %v202, align 4
  %t95 = mul i32 %t94, 3
  %t96 = call ptr @"??$ref@US@@@@YAAEAUS@@XZ"()
  %t97 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  %t98 = getelementptr inbounds i8, ptr %t97, i64 4
  %t99 = call i32 @"?y@S@@QEAAHAEAUQ@@@Z"(ptr %t96, ptr %t98)
  %t100 = add i32 %t95, %t99
  store i32 %t100, ptr %v202, align 4
  %t101 = load i32, ptr %v202, align 4
  %t102 = mul i32 %t101, 3
  %t103 = call ptr @"??$ref@UC@twice@@@@YAAEAUC@twice@@XZ"()
  %t104 = getelementptr inbounds i8, ptr %t103, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t104, i64 8, i1 false)
  %t105 = load i64, ptr %m1, align 4
  %t106 = call i32 @"?f@twice@@YAHUB@1@@Z"(i64 %t105)
  %t107 = add i32 %t102, %t106
  store i32 %t107, ptr %v202, align 4
  %t108 = load i32, ptr %v202, align 4
  %t109 = mul i32 %t108, 3
  %t110 = call ptr @"??$ref@UC@twice@@@@YAAEAUC@twice@@XZ"()
  %t111 = getelementptr inbounds i8, ptr %t110, i64 4
  %t112 = call i32 @"?g@twice@@YAHAEBUB@1@@Z"(ptr %t111)
  %t113 = add i32 %t109, %t112
  store i32 %t113, ptr %v202, align 4
  %t114 = load i32, ptr %v202, align 4
  %t115 = mul i32 %t114, 3
  %t116 = call ptr @"??$ref@UC@twice@@@@YAAEAUC@twice@@XZ"()
  %t117 = icmp eq ptr %t116, null
  %t118 = getelementptr inbounds i8, ptr %t116, i64 4
  %t119 = select i1 %t117, ptr null, ptr %t118
  %t120 = call i32 @"?h@twice@@YAHPEAUB@1@@Z"(ptr %t119)
  %t121 = add i32 %t115, %t120
  store i32 %t121, ptr %v202, align 4
  %t122 = load i32, ptr %v202, align 4
  %t123 = mul i32 %t122, 3
  %t124 = zext i1 false to i32
  %t125 = add i32 %t123, %t124
  store i32 %t125, ptr %v202, align 4
  %t126 = load i32, ptr %v202, align 4
  %t127 = mul i32 %t126, 3
  %t128 = zext i1 true to i32
  %t129 = add i32 %t127, %t128
  store i32 %t129, ptr %v202, align 4
  %t130 = load i32, ptr %v202, align 4
  %t131 = mul i32 %t130, 3
  %t132 = zext i1 false to i32
  %t133 = add i32 %t131, %t132
  store i32 %t133, ptr %v202, align 4
  %t134 = load i32, ptr %v202, align 4
  %t135 = mul i32 %t134, 3
  %t136 = zext i1 false to i32
  %t137 = add i32 %t135, %t136
  store i32 %t137, ptr %v202, align 4
  %t138 = load i32, ptr %v202, align 4
  %t139 = mul i32 %t138, 3
  %t140 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  %t141 = getelementptr inbounds i8, ptr %t140, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t141, i64 8, i1 false)
  %t142 = getelementptr inbounds i8, ptr %m3, i64 8
  %t143 = call ptr @"??$ref@UE@@@@YAAEAUE@@XZ"()
  %t144 = getelementptr inbounds i8, ptr %t143, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t142, ptr align 4 %t144, i64 8, i1 false)
  store ptr %m3, ptr %m2, align 8
  %t145 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t145, align 8
  %t146 = call i32 @"?g@lists@@YAHU?$initializer_list@UQ@@@std@@@Z"(ptr %m2)
  %t147 = add i32 %t139, %t146
  store i32 %t147, ptr %v202, align 4
  %t148 = load i32, ptr %v202, align 4
  %t149 = mul i32 %t148, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 16, i1 false)
  %t150 = call ptr @"??$ref@UB@twice@@@@YAAEAUB@twice@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %t150, i64 8, i1 false)
  %t151 = getelementptr inbounds i8, ptr %m4, i64 8
  %t152 = call ptr @"??$ref@UB@twice@@@@YAAEAUB@twice@@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t151, ptr align 4 %t152, i64 8, i1 false)
  %t153 = call i32 @"?k@lists@@YAHAEAY01$$CBUB@twice@@@Z"(ptr %m4)
  %t154 = add i32 %t149, %t153
  store i32 %t154, ptr %v202, align 4
  %t155 = load i32, ptr %v202, align 4
  ret i32 %t155
}

define linkonce_odr dso_local ptr @"??$ref@UD@@@@YAAEAUD@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@UD@@@@YAAEAUD@@XZ@4PAU1@A", i64 %t1
  ret ptr %t2
}

$"??$ref@UD@@@@YAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BConv@@QEBAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$ref@UD@@@@YAAEAUD@@XZ"()
  ret ptr %t0
}

$"??BConv@@QEBAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$ref@US@@@@YAAEAUS@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @"?t@?1???$ref@US@@@@YAAEAUS@@XZ@4PAU1@A", i64 %t0
  ret ptr %t1
}

$"??$ref@US@@@@YAAEAUS@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?y@S@@QEAAHAEAUQ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  ret i32 1
}

$"?y@S@@QEAAHAEAUQ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$ref@UC@twice@@@@YAAEAUC@twice@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@UC@twice@@@@YAAEAUC@twice@@XZ@4PAU12@A", i64 %t1
  ret ptr %t2
}

$"??$ref@UC@twice@@@@YAAEAUC@twice@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$ref@UE@@@@YAAEAUE@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@UE@@@@YAAEAUE@@XZ@4PAU1@A", i64 %t1
  ret ptr %t2
}

$"??$ref@UE@@@@YAAEAUE@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$ref@UB@twice@@@@YAAEAUB@twice@@XZ"() comdat {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?t@?1???$ref@UB@twice@@@@YAAEAUB@twice@@XZ@4PAU12@A", i64 %t1
  ret ptr %t2
}

$"??$ref@UB@twice@@@@YAAEAUB@twice@@XZ" = comdat any

$"?t@?1???$ref@UD@@@@YAAEAUD@@XZ@4PAU1@A" = comdat any

@"?t@?1???$ref@UD@@@@YAAEAUD@@XZ@4PAU1@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?t@?1???$ref@US@@@@YAAEAUS@@XZ@4PAU1@A" = comdat any

@"?t@?1???$ref@US@@@@YAAEAUS@@XZ@4PAU1@A" = linkonce_odr dso_local global [2 x i8] zeroinitializer, comdat, align 1

$"?t@?1???$ref@UC@twice@@@@YAAEAUC@twice@@XZ@4PAU12@A" = comdat any

@"?t@?1???$ref@UC@twice@@@@YAAEAUC@twice@@XZ@4PAU12@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?t@?1???$ref@UE@@@@YAAEAUE@@XZ@4PAU1@A" = comdat any

@"?t@?1???$ref@UE@@@@YAAEAUE@@XZ@4PAU1@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 16

$"?t@?1???$ref@UB@twice@@@@YAAEAUB@twice@@XZ@4PAU12@A" = comdat any

@"?t@?1???$ref@UB@twice@@@@YAAEAUB@twice@@XZ@4PAU12@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

