target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@conversions@@YAHPEQC@1@H@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 2
}

define dso_local i32 @"?f@conversions@@YAHPEQB@1@H@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 1
}

define dso_local i32 @"?g@conversions@@YAHPEQB@1@H@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 3
}

define dso_local i32 @"?g@conversions@@YAHPEQD@1@H@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 1
}

define dso_local i32 @"?h@conversions@@YAHP8C@1@EAAXXZ@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v38, align 8
  store i32 0, ptr %v40, align 4
  %t0 = load ptr, ptr %v38, align 8
  call void %t0(ptr %v40)
  %t1 = load i32, ptr %v40, align 4
  ret i32 %t1
}

define dso_local i32 @"?t0@conversions@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@conversions@@YAHPEQB@1@H@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?t1@conversions@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@conversions@@YAHPEQB@1@H@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?t2@conversions@@YAHXZ"() {
L0:
  %v87 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BX@conversions@@QEAAP8B@1@EAAXXZXZ"(ptr %v87)
  %t1 = call i32 @"?h@conversions@@YAHP8C@1@EAAXXZ@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?t3@conversions@@YAHXZ"() {
L0:
  %v89 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BE1@conversions@@QEAAPEAUA@1@XZ"(ptr %v89)
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?t4@conversions@@YAHXZ"() {
L0:
  %v91 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i32 0, ptr %v92, align 4
  %t0 = call ptr @"??BE1@conversions@@QEAAPEAUA@1@XZ"(ptr %v91)
  %t1 = load i32, ptr %v92, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?t5@conversions@@YAHXZ"() {
L0:
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca [1 x i8], align 1
  store i32 7, ptr %v94, align 4
  %t0 = call ptr @"??BD1@conversions@@QEAAPEBU01@XZ"(ptr %v94)
  %t1 = call i32 @"??BDPtr@conversions@@QEAAPESD1@1@HXZ"(ptr %v95)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load atomic volatile i32, ptr %t3 acquire, align 4
  ret i32 %t4
}

define dso_local i32 @"?t6@conversions@@YAHXZ"() {
L0:
  %v97 = alloca [1 x i8], align 1
  %v98 = alloca ptr, align 8
  store ptr null, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = call i32 @"??$g@H@G@conversions@@QEAAHPEAPEAHH@Z"(ptr %v97, ptr %t0, i32 0)
  ret i32 %t1
}

define dso_local i32 @"?t7@conversions@@YAHXZ"() {
L0:
  %v100 = alloca [1 x i8], align 1
  %v101 = alloca [1 x i8], align 1
  %v102 = alloca ptr, align 8
  %t0 = call ptr @"??$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@0@AEAUR0@0@@Z"(ptr %v101, ptr %v100)
  store ptr %t0, ptr %v102, align 8
  %t1 = load ptr, ptr %v102, align 8
  %t2 = load float, ptr %t1, align 4
  %t3 = fptosi float %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?t8@conversions@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  %v105 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call ptr @"??$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@1@@Z"(ptr %m0, ptr %v104)
  store ptr %t0, ptr %v105, align 8
  %t1 = load ptr, ptr %v105, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?t9@conversions@@YAHXZ"() {
L0:
  %v107 = alloca [1 x i8], align 1
  %v108 = alloca i32, align 4
  store i32 0, ptr %v108, align 4
  %t0 = call ptr @"??BE1@conversions@@QEAAPEAUA@1@XZ"(ptr %v107)
  %t1 = load i32, ptr %v108, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 4, ptr %t3, align 4
  ret i32 1
}

define dso_local i32 @"?t10@conversions@@YAHXZ"() {
L0:
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  store i32 7, ptr %v110, align 4
  store i32 0, ptr %v111, align 4
  %t0 = call ptr @"??BD1@conversions@@QEAAPEBU01@XZ"(ptr %v110)
  %t1 = load i32, ptr %v111, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?t11@conversions@@YAHXZ"() {
L0:
  %v113 = alloca [4 x i8], align 4
  %v114 = alloca ptr, align 8
  %v115 = alloca [1 x i8], align 1
  store i32 7, ptr %v113, align 4
  store ptr %v113, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = call i32 @"??BDPtr@conversions@@QEAAPESD1@1@HXZ"(ptr %v115)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load atomic volatile i32, ptr %t3 acquire, align 4
  ret i32 %t4
}

define dso_local i32 @"?t0@written_out@@YAHXZ"() {
L0:
  %v131 = alloca [4 x i8], align 4
  %v132 = alloca ptr, align 8
  %v133 = alloca [1 x i8], align 1
  store i32 7, ptr %v131, align 4
  store ptr %v131, ptr %v132, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = call i32 @"??BEPtr@written_out@@QEAAPEQD1@1@HXZ"(ptr %v133)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?t1@written_out@@YAHXZ"() {
L0:
  %v135 = alloca [4 x i8], align 4
  %v136 = alloca ptr, align 8
  %v137 = alloca [1 x i8], align 1
  store i32 7, ptr %v135, align 4
  store ptr %v135, ptr %v136, align 8
  %t0 = load ptr, ptr %v136, align 8
  %t1 = call i32 @"??BDPtr@written_out@@QEAAPESD1@1@HXZ"(ptr %v137)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load atomic volatile i32, ptr %t3 acquire, align 4
  ret i32 %t4
}

define dso_local i32 @"?t2@written_out@@YAHXZ"() {
L0:
  %v139 = alloca [4 x i8], align 4
  %v140 = alloca ptr, align 8
  %v141 = alloca [4 x i8], align 4
  store i32 7, ptr %v139, align 4
  store ptr %v139, ptr %v140, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v141, i8 0, i64 4, i1 false)
  store i32 -1, ptr %v141, align 4
  store i32 0, ptr %v141, align 4
  %t0 = load ptr, ptr %v140, align 8
  %t1 = call i32 @"??BFPtr@written_out@@QEBAPEQD1@1@HXZ"(ptr %v141)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 9, ptr %t3, align 4
  %t4 = load i32, ptr %v139, align 4
  ret i32 %t4
}

define dso_local i32 @"?t3@written_out@@YAHXZ"() {
L0:
  %v143 = alloca [1 x i8], align 1
  %v144 = alloca i32, align 4
  %v145 = alloca [4 x i8], align 4
  %t0 = call i32 @"??BEPtr@written_out@@QEAAPEQD1@1@HXZ"(ptr %v143)
  store i32 %t0, ptr %v144, align 4
  store i32 5, ptr %v145, align 4
  %t1 = load i32, ptr %v144, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v145, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"??BF@named@@QEAAPEQD1@1@HXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

define dso_local i32 @"?t0@named@@YAHXZ"() {
L0:
  %v159 = alloca [4 x i8], align 4
  %v160 = alloca ptr, align 8
  %v161 = alloca [1 x i8], align 1
  store i32 7, ptr %v159, align 4
  store ptr %v159, ptr %v160, align 8
  %t0 = load ptr, ptr %v160, align 8
  %t1 = call i32 @"??BEPtr@named@@QEAAPEQD1@1@HXZ"(ptr %v161)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?t1@named@@YAHXZ"() {
L0:
  %v163 = alloca [1 x i8], align 1
  %v164 = alloca i32, align 4
  %v165 = alloca [4 x i8], align 4
  %t0 = call i32 @"??BEPtr@named@@QEAAPEQD1@1@HXZ"(ptr %v163)
  store i32 %t0, ptr %v164, align 4
  store i32 5, ptr %v165, align 4
  %t1 = load i32, ptr %v164, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v165, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?t0@ordered@@YAHXZ"() {
L0:
  %v224 = alloca [1 x i8], align 1
  %v225 = alloca i32, align 4
  %t0 = call i32 @"??$?6H@ordered@@YAHAEAUA@0@PEAH@Z"(ptr %v224, ptr %v225)
  ret i32 %t0
}

define dso_local i32 @"?t2@ordered@@YAHXZ"() {
L0:
  %v227 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?HH@?$Q@H@ordered@@QEBAHH@Z"(ptr %v227, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t3@ordered@@YAHXZ"() {
L0:
  %v229 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?UH@?$Q@H@ordered@@QEAAHH@Z"(ptr %v229, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t4@ordered@@YAHXZ"() {
L0:
  %v231 = alloca [1 x i8], align 1
  %v232 = alloca i32, align 4
  %t0 = call i32 @"??$?IHH@V@ordered@@QEAAHPEAH@Z"(ptr %v231, ptr %v232)
  ret i32 %t0
}

define dso_local i32 @"?t0@deduced@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$g@UA@deduced@@@deduced@@YAHUA@0@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?t1@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@UA@deduced@@@deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t2@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@UA@deduced@@@deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t3@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$n@UA@deduced@@@deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t4@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$o@UP@deduced@@@deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t5@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@U?$Z@F@deduced@@@deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t6@deduced@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$r@UW@deduced@@@deduced@@YAHUW@0@@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v316 = alloca i32, align 4
  store i32 0, ptr %v316, align 4
  %t0 = load i32, ptr %v316, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?t0@conversions@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v316, align 4
  %t4 = load i32, ptr %v316, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"?t1@conversions@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v316, align 4
  %t8 = load i32, ptr %v316, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"?t2@conversions@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v316, align 4
  %t12 = load i32, ptr %v316, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"?t3@conversions@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v316, align 4
  %t16 = load i32, ptr %v316, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"?t4@conversions@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v316, align 4
  %t20 = load i32, ptr %v316, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"?t5@conversions@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v316, align 4
  %t24 = load i32, ptr %v316, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = call i32 @"?t6@conversions@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v316, align 4
  %t28 = load i32, ptr %v316, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = call i32 @"?t7@conversions@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v316, align 4
  %t32 = load i32, ptr %v316, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = call i32 @"?t8@conversions@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v316, align 4
  %t36 = load i32, ptr %v316, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = call i32 @"?t9@conversions@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v316, align 4
  %t40 = load i32, ptr %v316, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = call i32 @"?t10@conversions@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v316, align 4
  %t44 = load i32, ptr %v316, align 4
  %t45 = mul nsw i32 %t44, 3
  %t46 = call i32 @"?t11@conversions@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v316, align 4
  %t48 = call i32 @"?t0@written_out@@YAHXZ"()
  %t49 = mul nsw i32 2, %t48
  %t50 = load i32, ptr %v316, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v316, align 4
  %t52 = call i32 @"?t1@written_out@@YAHXZ"()
  %t53 = mul nsw i32 3, %t52
  %t54 = load i32, ptr %v316, align 4
  %t55 = add nsw i32 %t54, %t53
  store i32 %t55, ptr %v316, align 4
  %t56 = call i32 @"?t2@written_out@@YAHXZ"()
  %t57 = mul nsw i32 4, %t56
  %t58 = load i32, ptr %v316, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v316, align 4
  %t60 = call i32 @"?t3@written_out@@YAHXZ"()
  %t61 = mul nsw i32 5, %t60
  %t62 = load i32, ptr %v316, align 4
  %t63 = add nsw i32 %t62, %t61
  store i32 %t63, ptr %v316, align 4
  %t64 = call i32 @"?t0@named@@YAHXZ"()
  %t65 = mul nsw i32 6, %t64
  %t66 = load i32, ptr %v316, align 4
  %t67 = add nsw i32 %t66, %t65
  store i32 %t67, ptr %v316, align 4
  %t68 = call i32 @"?t1@named@@YAHXZ"()
  %t69 = mul nsw i32 7, %t68
  %t70 = load i32, ptr %v316, align 4
  %t71 = add nsw i32 %t70, %t69
  store i32 %t71, ptr %v316, align 4
  %t72 = call i32 @"?t0@ordered@@YAHXZ"()
  %t73 = mul nsw i32 8, %t72
  %t74 = load i32, ptr %v316, align 4
  %t75 = add nsw i32 %t74, %t73
  store i32 %t75, ptr %v316, align 4
  %t76 = call i32 @"?t2@ordered@@YAHXZ"()
  %t77 = mul nsw i32 9, %t76
  %t78 = load i32, ptr %v316, align 4
  %t79 = add nsw i32 %t78, %t77
  store i32 %t79, ptr %v316, align 4
  %t80 = call i32 @"?t3@ordered@@YAHXZ"()
  %t81 = mul nsw i32 10, %t80
  %t82 = load i32, ptr %v316, align 4
  %t83 = add nsw i32 %t82, %t81
  store i32 %t83, ptr %v316, align 4
  %t84 = call i32 @"?t4@ordered@@YAHXZ"()
  %t85 = mul nsw i32 11, %t84
  %t86 = load i32, ptr %v316, align 4
  %t87 = add nsw i32 %t86, %t85
  store i32 %t87, ptr %v316, align 4
  %t88 = call i32 @"?t0@deduced@@YAHXZ"()
  %t89 = mul nsw i32 12, %t88
  %t90 = load i32, ptr %v316, align 4
  %t91 = add nsw i32 %t90, %t89
  store i32 %t91, ptr %v316, align 4
  %t92 = call i32 @"?t1@deduced@@YAHXZ"()
  %t93 = mul nsw i32 13, %t92
  %t94 = load i32, ptr %v316, align 4
  %t95 = add nsw i32 %t94, %t93
  store i32 %t95, ptr %v316, align 4
  %t96 = call i32 @"?t2@deduced@@YAHXZ"()
  %t97 = mul nsw i32 14, %t96
  %t98 = load i32, ptr %v316, align 4
  %t99 = add nsw i32 %t98, %t97
  store i32 %t99, ptr %v316, align 4
  %t100 = call i32 @"?t3@deduced@@YAHXZ"()
  %t101 = mul nsw i32 15, %t100
  %t102 = load i32, ptr %v316, align 4
  %t103 = add nsw i32 %t102, %t101
  store i32 %t103, ptr %v316, align 4
  %t104 = call i32 @"?t4@deduced@@YAHXZ"()
  %t105 = mul nsw i32 16, %t104
  %t106 = load i32, ptr %v316, align 4
  %t107 = add nsw i32 %t106, %t105
  store i32 %t107, ptr %v316, align 4
  %t108 = call i32 @"?t5@deduced@@YAHXZ"()
  %t109 = mul nsw i32 17, %t108
  %t110 = load i32, ptr %v316, align 4
  %t111 = add nsw i32 %t110, %t109
  store i32 %t111, ptr %v316, align 4
  %t112 = call i32 @"?t6@deduced@@YAHXZ"()
  %t113 = mul nsw i32 18, %t112
  %t114 = load i32, ptr %v316, align 4
  %t115 = add nsw i32 %t114, %t113
  store i32 %t115, ptr %v316, align 4
  %t116 = load i32, ptr %v316, align 4
  %t117 = and i32 %t116, 2147483647
  ret i32 %t117
}

define linkonce_odr dso_local ptr @"??BX@conversions@@QEAAP8B@1@EAAXXZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fb@B@conversions@@QEAAXXZ"
}

$"??BX@conversions@@QEAAP8B@1@EAAXXZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BE1@conversions@@QEAAPEAUA@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 9, ptr @"?b@?1???BE1@conversions@@QEAAPEAUA@2@XZ@4UB@2@A", align 4
  ret ptr @"?b@?1???BE1@conversions@@QEAAPEAUA@2@XZ@4UB@2@A"
}

$"??BE1@conversions@@QEAAPEAUA@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BD1@conversions@@QEAAPEBU01@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BD1@conversions@@QEAAPEBU01@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BDPtr@conversions@@QEAAPESD1@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BDPtr@conversions@@QEAAPESD1@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@G@conversions@@QEAAHPEAPEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  store i32 %a1, ptr %v58, align 4
  ret i32 1
}

$"??$g@H@G@conversions@@QEAAHPEAPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@0@AEAUR0@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  store ptr %a1, ptr %v78, align 8
  ret ptr @"?b@?1???$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@1@AEAUR0@1@@Z@4MA"
}

$"??$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@0@AEAUR0@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  ret ptr @"?a@?1???$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@2@@Z@4HA"
}

$"??$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BEPtr@written_out@@QEAAPEQD1@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BEPtr@written_out@@QEAAPEQD1@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??BDPtr@written_out@@QEAAPESD1@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BDPtr@written_out@@QEAAPESD1@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??BFPtr@written_out@@QEBAPEQD1@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BFPtr@written_out@@QEBAPEQD1@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??BEPtr@named@@QEAAPEQD1@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BEPtr@named@@QEAAPEQD1@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?6H@ordered@@YAHAEAUA@0@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v178 = alloca ptr, align 8
  %v179 = alloca ptr, align 8
  store ptr %a0, ptr %v178, align 8
  store ptr %a1, ptr %v179, align 8
  ret i32 2
}

$"??$?6H@ordered@@YAHAEAUA@0@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@?$Q@H@ordered@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v187 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v187, align 4
  ret i32 1
}

$"??$?HH@?$Q@H@ordered@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?UH@?$Q@H@ordered@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v191 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v191, align 4
  ret i32 1
}

$"??$?UH@?$Q@H@ordered@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?IHH@V@ordered@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v220 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v220, align 8
  ret i32 3
}

$"??$?IHH@V@ordered@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@UA@deduced@@@deduced@@YAHUA@0@@Z"(i8 %a0) comdat {
L0:
  %v265 = alloca [1 x i8], align 1
  %v268 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v265, align 1
  %t0 = call ptr @"??0?$X@H@A@deduced@@QEAA@H@Z"(ptr %v268, i32 5)
  %t1 = load i32, ptr %v268, align 4
  ret i32 %t1
}

$"??$g@UA@deduced@@@deduced@@YAHUA@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UA@deduced@@@deduced@@YAHXZ"() comdat {
L0:
  %v272 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$X@J@A@deduced@@QEAA@J@Z"(ptr %v272, i32 5)
  %t1 = trunc i64 4 to i32
  %t2 = load i32, ptr %v272, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$k@UA@deduced@@@deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$m@UA@deduced@@@deduced@@YAHXZ"() comdat {
L0:
  %v276 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$X@H@A@deduced@@QEAA@H@Z"(ptr %v276, i32 5)
  %t1 = load i32, ptr %v276, align 4
  ret i32 %t1
}

$"??$m@UA@deduced@@@deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$n@UA@deduced@@@deduced@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$X@H@A@deduced@@QEAA@H@Z"(ptr %m0, i32 7)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$n@UA@deduced@@@deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$o@UP@deduced@@@deduced@@YAHXZ"() comdat {
L0:
  %v283 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v283, i8 0, i64 1, i1 false)
  store i8 97, ptr %v283, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$o@UP@deduced@@@deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@U?$Z@F@deduced@@@deduced@@YAHXZ"() comdat {
L0:
  %v304 = alloca [4 x i8], align 2
  %t0 = call ptr @"??0?$X@D@?$Z@F@deduced@@QEAA@D@Z"(ptr %v304, i8 97)
  %t1 = sext i32 10 to i64
  %t2 = mul i64 1, %t1
  %t3 = add i64 %t2, 2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$q@U?$Z@F@deduced@@@deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@UW@deduced@@@deduced@@YAHUW@0@@Z"(i32 %a0) comdat {
L0:
  %v306 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v306, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v309 = getelementptr inbounds i8, ptr @"?x@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4U?$X@H@A@1@A", i64 0
  %t6 = load i32, ptr %v306, align 4
  %t7 = call ptr @"??0?$X@H@A@deduced@@QEAA@H@Z"(ptr %v309, i32 %t6)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?x@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4U?$X@H@A@1@A", align 4
  ret i32 %t8
}

$"??$r@UW@deduced@@@deduced@@YAHUW@0@@Z" = comdat any

define linkonce_odr dso_local void @"?fb@B@conversions@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t0, align 4
  ret void
}

$"?fb@B@conversions@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$X@H@A@deduced@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v248 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v248, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v248, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$X@H@A@deduced@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$X@J@A@deduced@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v248 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v248, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v248, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$X@J@A@deduced@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$X@D@?$Z@F@deduced@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v299 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v299, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v299, align 1
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$X@D@?$Z@F@deduced@@QEAA@D@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?b@?1???BE1@conversions@@QEAAPEAUA@2@XZ@4UB@2@A" = comdat any

@"?b@?1???BE1@conversions@@QEAAPEAUA@2@XZ@4UB@2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?b@?1???$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@1@AEAUR0@1@@Z@4MA" = comdat any

@"?b@?1???$?DAEAU?$Q@UR0@conversions@@@conversions@@UR0@1@@conversions@@YAAEAMAEAU?$Q@UR0@conversions@@@1@AEAUR0@1@@Z@4MA" = linkonce_odr dso_local global float 0x4010000000000000, comdat, align 4

$"?a@?1???$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@2@@Z@4HA" = comdat any

@"?a@?1???$?DUR0@conversions@@@?$Q@UR0@conversions@@@conversions@@QEHAAAEAHAEAUR0@2@@Z@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?x@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4U?$X@H@A@1@A" = comdat any

@"?x@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4U?$X@H@A@1@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA" = comdat any

@"?$TSS0@?1???$r@UW@deduced@@@deduced@@YAHUW@1@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

