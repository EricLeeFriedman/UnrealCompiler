target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@n0@@3UX@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?b1@n0@@3UB1@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?b2@n0@@3UB2@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?b3@n0@@3UB3@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?b4@n0@@3UB4@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?fb@n0@@YAHJ@Z"(i32 %a0) {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  ret i32 1
}

define dso_local i32 @"?fb@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v78 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v78, align 1
  ret i32 2
}

define dso_local i32 @"?plus@n4@@YAHH@Z"(i32 %a0) {
L0:
  %v280 = alloca i32, align 4
  store i32 %a0, ptr %v280, align 4
  %t0 = load i32, ptr %v280, align 4
  %t1 = add nsw i32 %t0, 50
  ret i32 %t1
}

define dso_local ptr @"??Jn4@@YAA6AHH@ZPEAUU1@0@UO2@0@@Z"(ptr %a0, i8 %a1) {
L0:
  %v284 = alloca ptr, align 8
  %v285 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v284, align 8
  store i8 %a1, ptr %v285, align 1
  ret ptr @"?plus@n4@@YAHH@Z"
}

define dso_local ptr @"??Jn4@@YAA6AHH@ZUU1@0@AEAUO4@0@@Z"(i32 %a0, ptr %a1) {
L0:
  %v287 = alloca [4 x i8], align 4
  %v288 = alloca ptr, align 8
  store i32 %a0, ptr %v287, align 4
  store ptr %a1, ptr %v288, align 8
  ret ptr @"?plus@n4@@YAHH@Z"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v324 = alloca i32, align 4
  store i32 7, ptr %v324, align 4
  %t0 = call i32 @"?t0@n0@@YAHXZ"()
  %t1 = load i32, ptr %v324, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v324, align 4
  %t3 = call i32 @"?t1@n0@@YAHXZ"()
  %t4 = load i32, ptr %v324, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v324, align 4
  %t6 = call i32 @"?t2@n0@@YAHXZ"()
  %t7 = load i32, ptr %v324, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v324, align 4
  %t9 = call i32 @"?t3@n0@@YAHXZ"()
  %t10 = load i32, ptr %v324, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v324, align 4
  %t12 = call i32 @"?t4@n0@@YAHXZ"()
  %t13 = load i32, ptr %v324, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v324, align 4
  %t15 = call i32 @"?t5@n0@@YAHXZ"()
  %t16 = load i32, ptr %v324, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v324, align 4
  %t18 = call i32 @"?t6@n0@@YAHXZ"()
  %t19 = load i32, ptr %v324, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v324, align 4
  %t21 = call i32 @"?t7@n0@@YAHXZ"()
  %t22 = load i32, ptr %v324, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v324, align 4
  %t24 = call i32 @"?t8@n0@@YAHXZ"()
  %t25 = load i32, ptr %v324, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v324, align 4
  %t27 = call i32 @"?t9@n0@@YAHXZ"()
  %t28 = load i32, ptr %v324, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v324, align 4
  %t30 = call i32 @"?t0@n1@@YAHXZ"()
  %t31 = load i32, ptr %v324, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v324, align 4
  %t33 = call i32 @"?t1@n1@@YAHXZ"()
  %t34 = load i32, ptr %v324, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v324, align 4
  %t36 = call i32 @"?t2@n1@@YAHXZ"()
  %t37 = load i32, ptr %v324, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v324, align 4
  %t39 = call i32 @"?t3@n1@@YAHXZ"()
  %t40 = load i32, ptr %v324, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v324, align 4
  %t42 = call i32 @"?t4@n1@@YAHXZ"()
  %t43 = load i32, ptr %v324, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v324, align 4
  %t45 = call i32 @"?t5@n1@@YAHXZ"()
  %t46 = load i32, ptr %v324, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v324, align 4
  %t48 = call i32 @"?t6@n1@@YAHXZ"()
  %t49 = load i32, ptr %v324, align 4
  %t50 = call i32 @"?add@@YAIIH@Z"(i32 %t49, i32 %t48)
  store i32 %t50, ptr %v324, align 4
  %t51 = call i32 @"?t7@n1@@YAHXZ"()
  %t52 = load i32, ptr %v324, align 4
  %t53 = call i32 @"?add@@YAIIH@Z"(i32 %t52, i32 %t51)
  store i32 %t53, ptr %v324, align 4
  %t54 = call i32 @"?t8@n1@@YAHXZ"()
  %t55 = load i32, ptr %v324, align 4
  %t56 = call i32 @"?add@@YAIIH@Z"(i32 %t55, i32 %t54)
  store i32 %t56, ptr %v324, align 4
  %t57 = call i32 @"?t9@n1@@YAHXZ"()
  %t58 = load i32, ptr %v324, align 4
  %t59 = call i32 @"?add@@YAIIH@Z"(i32 %t58, i32 %t57)
  store i32 %t59, ptr %v324, align 4
  %t60 = call i32 @"?t0@n2@@YAHXZ"()
  %t61 = load i32, ptr %v324, align 4
  %t62 = call i32 @"?add@@YAIIH@Z"(i32 %t61, i32 %t60)
  store i32 %t62, ptr %v324, align 4
  %t63 = call i32 @"?t1@n2@@YAHXZ"()
  %t64 = load i32, ptr %v324, align 4
  %t65 = call i32 @"?add@@YAIIH@Z"(i32 %t64, i32 %t63)
  store i32 %t65, ptr %v324, align 4
  %t66 = call i32 @"?t2@n2@@YAHXZ"()
  %t67 = load i32, ptr %v324, align 4
  %t68 = call i32 @"?add@@YAIIH@Z"(i32 %t67, i32 %t66)
  store i32 %t68, ptr %v324, align 4
  %t69 = call i32 @"?t3@n2@@YAHXZ"()
  %t70 = load i32, ptr %v324, align 4
  %t71 = call i32 @"?add@@YAIIH@Z"(i32 %t70, i32 %t69)
  store i32 %t71, ptr %v324, align 4
  %t72 = call i32 @"?t4@n2@@YAHXZ"()
  %t73 = load i32, ptr %v324, align 4
  %t74 = call i32 @"?add@@YAIIH@Z"(i32 %t73, i32 %t72)
  store i32 %t74, ptr %v324, align 4
  %t75 = call i32 @"?t5@n2@@YAHXZ"()
  %t76 = load i32, ptr %v324, align 4
  %t77 = call i32 @"?add@@YAIIH@Z"(i32 %t76, i32 %t75)
  store i32 %t77, ptr %v324, align 4
  %t78 = call i32 @"?t6@n2@@YAHXZ"()
  %t79 = load i32, ptr %v324, align 4
  %t80 = call i32 @"?add@@YAIIH@Z"(i32 %t79, i32 %t78)
  store i32 %t80, ptr %v324, align 4
  %t81 = call i32 @"?t7@n2@@YAHXZ"()
  %t82 = load i32, ptr %v324, align 4
  %t83 = call i32 @"?add@@YAIIH@Z"(i32 %t82, i32 %t81)
  store i32 %t83, ptr %v324, align 4
  %t84 = call i32 @"?t0@n3@@YAHXZ"()
  %t85 = load i32, ptr %v324, align 4
  %t86 = call i32 @"?add@@YAIIH@Z"(i32 %t85, i32 %t84)
  store i32 %t86, ptr %v324, align 4
  %t87 = call i32 @"?t1@n3@@YAHXZ"()
  %t88 = load i32, ptr %v324, align 4
  %t89 = call i32 @"?add@@YAIIH@Z"(i32 %t88, i32 %t87)
  store i32 %t89, ptr %v324, align 4
  %t90 = call i32 @"?t2@n3@@YAHXZ"()
  %t91 = load i32, ptr %v324, align 4
  %t92 = call i32 @"?add@@YAIIH@Z"(i32 %t91, i32 %t90)
  store i32 %t92, ptr %v324, align 4
  %t93 = call i32 @"?t3@n3@@YAHXZ"()
  %t94 = load i32, ptr %v324, align 4
  %t95 = call i32 @"?add@@YAIIH@Z"(i32 %t94, i32 %t93)
  store i32 %t95, ptr %v324, align 4
  %t96 = call i32 @"?t4@n3@@YAHXZ"()
  %t97 = load i32, ptr %v324, align 4
  %t98 = call i32 @"?add@@YAIIH@Z"(i32 %t97, i32 %t96)
  store i32 %t98, ptr %v324, align 4
  %t99 = call i32 @"?t0@n4@@YAHXZ"()
  %t100 = load i32, ptr %v324, align 4
  %t101 = call i32 @"?add@@YAIIH@Z"(i32 %t100, i32 %t99)
  store i32 %t101, ptr %v324, align 4
  %t102 = call i32 @"?t1@n4@@YAHXZ"()
  %t103 = load i32, ptr %v324, align 4
  %t104 = call i32 @"?add@@YAIIH@Z"(i32 %t103, i32 %t102)
  store i32 %t104, ptr %v324, align 4
  %t105 = call i32 @"?t2@n4@@YAHXZ"()
  %t106 = load i32, ptr %v324, align 4
  %t107 = call i32 @"?add@@YAIIH@Z"(i32 %t106, i32 %t105)
  store i32 %t107, ptr %v324, align 4
  %t108 = call i32 @"?t3@n4@@YAHXZ"()
  %t109 = load i32, ptr %v324, align 4
  %t110 = call i32 @"?add@@YAIIH@Z"(i32 %t109, i32 %t108)
  store i32 %t110, ptr %v324, align 4
  %t111 = call i32 @"?t4@n4@@YAHXZ"()
  %t112 = load i32, ptr %v324, align 4
  %t113 = call i32 @"?add@@YAIIH@Z"(i32 %t112, i32 %t111)
  store i32 %t113, ptr %v324, align 4
  %t114 = call i32 @"?t5@n4@@YAHXZ"()
  %t115 = load i32, ptr %v324, align 4
  %t116 = call i32 @"?add@@YAIIH@Z"(i32 %t115, i32 %t114)
  store i32 %t116, ptr %v324, align 4
  %t117 = call i32 @"?t6@n4@@YAHXZ"()
  %t118 = load i32, ptr %v324, align 4
  %t119 = call i32 @"?add@@YAIIH@Z"(i32 %t118, i32 %t117)
  store i32 %t119, ptr %v324, align 4
  %t120 = call i32 @"?t8@n4@@YAHXZ"()
  %t121 = load i32, ptr %v324, align 4
  %t122 = call i32 @"?add@@YAIIH@Z"(i32 %t121, i32 %t120)
  store i32 %t122, ptr %v324, align 4
  %t123 = load i32, ptr %v324, align 4
  %t124 = and i32 %t123, 2147483647
  ret i32 %t124
}

define internal i32 @"?t0@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$?8UA@n0@@@A@n0@@QEAA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v320 = alloca i32, align 4
  %v321 = alloca i32, align 4
  store i32 %a0, ptr %v320, align 4
  store i32 %a1, ptr %v321, align 4
  %t0 = load i32, ptr %v320, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v321, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$?GUAm@n0@@@Am@n0@@QEAA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$?8UAc@n0@@@Ac@n0@@QEBA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$?B$00@B1@n0@@QEAA_NXZ"(ptr @"?b1@n0@@3UB1@1@A")
  call void @"??6X@n0@@QEAAX_N@Z"(ptr @"?x@n0@@3UX@1@A", i1 zeroext %t0)
  %t1 = load i32, ptr @"?x@n0@@3UX@1@A", align 4
  ret i32 %t1
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??BB2@n0@@QEAA_NXZ"(ptr @"?b2@n0@@3UB2@1@A")
  call void @"??6X@n0@@QEAAX_N@Z"(ptr @"?x@n0@@3UX@1@A", i1 zeroext %t0)
  %t1 = load i32, ptr @"?x@n0@@3UX@1@A", align 4
  ret i32 %t1
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??BB3@n0@@QEAA_NXZ"(ptr @"?b3@n0@@3UB3@1@A")
  call void @"??6X@n0@@QEAAX_N@Z"(ptr @"?x@n0@@3UX@1@A", i1 zeroext %t0)
  %t1 = load i32, ptr @"?x@n0@@3UX@1@A", align 4
  ret i32 %t1
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$?B$00@B1@n0@@QEAA_NXZ"(ptr @"?b1@n0@@3UB1@1@A")
  %t1 = call i32 @"?fb@n0@@YAH_N@Z"(i1 zeroext %t0)
  ret i32 %t1
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$?B$00@B4@n0@@QEAA_NXZ"(ptr @"?b4@n0@@3UB4@1@A")
  %t1 = call i32 @"?fb@n0@@YAH_N@Z"(i1 zeroext %t0)
  ret i32 %t1
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@$0A@@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@$0?0@n0@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t0@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$?8UA@n1@@@A@n1@@QEAA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v129 = alloca [1 x i8], align 1
  %v130 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?8UA@n1@@@A@n1@@QEAA_NU01@@Z"(ptr %v129, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$?8UAc@n1@@@Ac@n1@@QEBA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v133 = alloca [1 x i8], align 1
  %v134 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?8UAc@n1@@@Ac@n1@@QEBA_NU01@@Z"(ptr %v133, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v136 = alloca [1 x i8], align 1
  %v137 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?8UAc@n1@@@Ac@n1@@QEBA_NU01@@Z"(ptr %v136, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %v139 = alloca [1 x i8], align 1
  %v140 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?8UAr@n1@@@Ar@n1@@QEBA_NAEBU01@@Z"(ptr %v139, ptr %v140)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define internal i32 @"?t6@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?8UAr@n1@@@Ar@n1@@QEBA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define internal i32 @"?t7@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??8An@n1@@QEBA_NU01@@Z"(ptr %m0, i8 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t8@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?8H@Ac@n1@@QEBA_NH@Z"(ptr %m0, i32 1)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define internal i32 @"?t9@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v145 = alloca [4 x i8], align 4
  %v146 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v146, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call zeroext i1 @"??$?8UAe@n1@@@Ae@n1@@QEBA_NU01@@Z"(ptr %v145, i32 %t0)
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t0@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c1@H@n2@@YAHPEAY00D@Z"(ptr null)
  ret i32 %t0
}

define internal i32 @"?t1@n2@@YAHXZ"() {
L0:
  %t0 = call i32 (...) @"??$c1@J@n2@@YAHZZ"(i32 0)
  ret i32 %t0
}

define internal i32 @"?t2@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c2@H@n2@@YAHHPEAY00D@Z"(i32 1, ptr null)
  ret i32 %t0
}

define internal i32 @"?t3@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$c2@N@n2@@YAHNPEAY00D@Z"(double 0x3FF0000000000000, ptr null)
  ret i32 %t0
}

define internal i32 @"?t4@n2@@YAHXZ"() {
L0:
  %v199 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@?$S@$0A@@n2@@QEAAHHPEAY0A@H@Z"(ptr %v199, i32 1, ptr null)
  ret i32 %t0
}

define internal i32 @"?t5@n2@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define internal i32 @"?t6@n2@@YAHXZ"() {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal i32 @"?t7@n2@@YAHXZ"() {
L0:
  %v203 = alloca [0 x i32], align 4
  %t0 = call i32 @"??$c4@$$BY0A@H@n2@@YAHAEAY0A@H@Z"(ptr %v203)
  ret i32 %t0
}

define internal i32 @"?t0@n3@@YAHXZ"() {
L0:
  %v243 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %v243, i32 3)
  %t1 = call ptr @"??$Make@H@n3@@YAPEAU?$TB@H@0@AEBUFDef@Base@0@@Z"(ptr %v243)
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal i32 @"?t1@n3@@YAHXZ"() {
L0:
  %v245 = alloca [4 x i8], align 4
  %v246 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %v246, i32 3)
  %t1 = call ptr @"??$Make@H@n3@@YAPEAU?$TB@H@0@AEBUFDef@Base@0@@Z"(ptr %v246)
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal i32 @"?t2@n3@@YAHXZ"() {
L0:
  %v248 = alloca [4 x i8], align 4
  %v249 = alloca [4 x i8], align 4
  %v250 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %v250, i32 3)
  %t1 = call ptr @"??$Make@H@n3@@YAPEAU?$TB@H@0@AEBUFDef@Base@0@@Z"(ptr %v250)
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define internal i32 @"?t3@n3@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$CopyIt@F@n3@@YAPEAU?$TB@F@0@H@Z"(i32 4)
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t4@n3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = call i32 @"??$UseIt@F@n3@@YAHAEBUFDef@Base@0@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t0@n4@@YAHXZ"() {
L0:
  %v301 = alloca [8 x i8], align 4
  %v302 = alloca [1 x i8], align 1
  store i32 4, ptr %v301, align 4
  %t0 = getelementptr inbounds i8, ptr %v301, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ"(ptr %v302)
  %t2 = call i32 %t1(ptr %v301, i32 3)
  ret i32 %t2
}

define internal i32 @"?t1@n4@@YAHXZ"() {
L0:
  %v304 = alloca [8 x i8], align 4
  %v305 = alloca [1 x i8], align 1
  store i32 4, ptr %v304, align 4
  %t0 = getelementptr inbounds i8, ptr %v304, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"??BO3@n4@@QEBAPEQA2@1@HXZ"(ptr %v305)
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v304, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"?t2@n4@@YAHXZ"() {
L0:
  %v307 = alloca [8 x i8], align 4
  %v308 = alloca [8 x i8], align 8
  store i32 4, ptr %v307, align 4
  %t0 = getelementptr inbounds i8, ptr %v307, i64 4
  store i32 2, ptr %t0, align 4
  store ptr @"?g@A2@n4@@QEBAHH@Z", ptr %v308, align 8
  %t1 = call ptr @"??BO4@n4@@QEAAAEAP8A2@1@EBAHH@ZXZ"(ptr %v308)
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call i32 %t2(ptr %v307, i32 5)
  ret i32 %t3
}

define internal i32 @"?t3@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v310 = alloca [4 x i8], align 4
  store i32 3, ptr %v310, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??Jn4@@YAA6AHH@ZPEAUU1@0@UO2@0@@Z"(ptr %v310, i8 %t0)
  %t2 = call i32 %t1(i32 3)
  ret i32 %t2
}

define internal i32 @"?t4@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v312 = alloca [12 x i8], align 4
  store i32 1, ptr %v312, align 4
  %t0 = getelementptr inbounds i8, ptr %v312, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = call ptr @"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ"(ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v312, i64 4
  %t4 = call i32 %t2(ptr %t3, i32 9)
  ret i32 %t4
}

define internal i32 @"?t5@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v314 = alloca [12 x i8], align 4
  store i32 1, ptr %v314, align 4
  %t0 = getelementptr inbounds i8, ptr %v314, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$call@UM2@n4@@@n4@@YAHPEAUM2@0@UO2@0@@Z"(ptr %v314, i8 %t2)
  %t4 = load i8, ptr %m1, align 1
  %t5 = icmp eq ptr %v314, null
  %t6 = getelementptr inbounds i8, ptr %v314, i64 4
  %t7 = select i1 %t5, ptr null, ptr %t6
  %t8 = call i32 @"??$call@UA2@n4@@@n4@@YAHPEAUA2@0@UO2@0@@Z"(ptr %t7, i8 %t4)
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

define internal i32 @"?t6@n4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v316 = alloca [4 x i8], align 4
  %v317 = alloca [8 x i8], align 8
  store i32 3, ptr %v316, align 4
  store ptr @"?g@A2@n4@@QEBAHH@Z", ptr %v317, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v316, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??Jn4@@YAA6AHH@ZUU1@0@AEAUO4@0@@Z"(i32 %t0, ptr %v317)
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define internal i32 @"?t8@n4@@YAHXZ"() {
L0:
  %v319 = alloca [8 x i8], align 4
  store i32 4, ptr %v319, align 4
  %t0 = getelementptr inbounds i8, ptr %v319, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

define linkonce_odr dso_local zeroext i1 @"??$?8UA@n0@@@A@n0@@QEAA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v15, align 1
  ret i1 true
}

$"??$?8UA@n0@@@A@n0@@QEAA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?GUAm@n0@@@Am@n0@@QEAA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  ret i1 true
}

$"??$?GUAm@n0@@@Am@n0@@QEAA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UAc@n0@@@Ac@n0@@QEBA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v39, align 1
  ret i1 true
}

$"??$?8UAc@n0@@@Ac@n0@@QEBA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B$00@B1@n0@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??$?B$00@B1@n0@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"??6X@n0@@QEAAX_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v47, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  ret void
}

$"??6X@n0@@QEAAX_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BB2@n0@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BB2@n0@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BB3@n0@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BB3@n0@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B$00@B4@n0@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??$?B$00@B4@n0@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@$0A@@n0@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$f1@$0A@@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f1@$0?0@n0@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$f1@$0?0@n0@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UA@n1@@@A@n1@@QEAA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v101, align 1
  ret i1 true
}

$"??$?8UA@n1@@@A@n1@@QEAA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UAc@n1@@@Ac@n1@@QEBA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v107, align 1
  ret i1 true
}

$"??$?8UAc@n1@@@Ac@n1@@QEBA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UAr@n1@@@Ar@n1@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v113, align 8
  ret i1 true
}

$"??$?8UAr@n1@@@Ar@n1@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8An@n1@@QEBA_NU01@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v118 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v118, align 1
  ret i1 true
}

$"??8An@n1@@QEBA_NU01@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8H@Ac@n1@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v107, align 4
  ret i1 true
}

$"??$?8H@Ac@n1@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UAe@n1@@@Ae@n1@@QEBA_NU01@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v123, align 4
  ret i1 true
}

$"??$?8UAe@n1@@@Ae@n1@@QEBA_NU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@H@n2@@YAHPEAY00D@Z"(ptr %a0) comdat {
L0:
  %v157 = alloca ptr, align 8
  store ptr %a0, ptr %v157, align 8
  ret i32 1
}

$"??$c1@H@n2@@YAHPEAY00D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@J@n2@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@J@n2@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@H@n2@@YAHHPEAY00D@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v164 = alloca i32, align 4
  %v165 = alloca ptr, align 8
  store i32 %a0, ptr %v164, align 4
  store ptr %a1, ptr %v165, align 8
  ret i32 1
}

$"??$c2@H@n2@@YAHHPEAY00D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c2@N@n2@@YAHNPEAY00D@Z"(double %a0, ptr %a1) comdat {
L0:
  %v169 = alloca double, align 8
  %v170 = alloca ptr, align 8
  store double %a0, ptr %v169, align 8
  store ptr %a1, ptr %v170, align 8
  ret i32 2
}

$"??$c2@N@n2@@YAHNPEAY00D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@?$S@$0A@@n2@@QEAAHHPEAY0A@H@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v178 = alloca i32, align 4
  %v179 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v178, align 4
  store ptr %a1, ptr %v179, align 8
  ret i32 3
}

$"??$f@H@?$S@$0A@@n2@@QEAAHHPEAY0A@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$$BY0A@H@n2@@YAHAEAY0A@H@Z"(ptr %a0) comdat {
L0:
  %v191 = alloca ptr, align 8
  store ptr %a0, ptr %v191, align 8
  %t0 = icmp ne i64 0, 0
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

$"??$c4@$$BY0A@H@n2@@YAHAEAY0A@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v210 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v210, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v210, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FDef@Base@n3@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Make@H@n3@@YAPEAU?$TB@H@0@AEBUFDef@Base@0@@Z"(ptr %a0) comdat {
L0:
  %v238 = alloca ptr, align 8
  store ptr %a0, ptr %v238, align 8
  %t0 = load ptr, ptr %v238, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?t@?1???$Make@H@n3@@YAPEAU?$TB@H@1@AEBUFDef@Base@1@@Z@4U21@A", align 4
  ret ptr @"?t@?1???$Make@H@n3@@YAPEAU?$TB@H@1@AEBUFDef@Base@1@@Z@4U21@A"
}

$"??$Make@H@n3@@YAPEAU?$TB@H@0@AEBUFDef@Base@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$CopyIt@F@n3@@YAPEAU?$TB@F@0@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v228 = alloca i32, align 4
  %v232 = alloca ptr, align 8
  store i32 %a0, ptr %v228, align 4
  %t0 = load i32, ptr %v228, align 4
  %t1 = call ptr @"??0FDef@Base@n3@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = call ptr @"??$Make@F@n3@@YAPEAU?$TB@F@0@AEBUFDef@Base@0@@Z"(ptr %m0)
  store ptr %t2, ptr %v232, align 8
  %t3 = load ptr, ptr %v232, align 8
  ret ptr %t3
}

$"??$CopyIt@F@n3@@YAPEAU?$TB@F@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$UseIt@F@n3@@YAHAEBUFDef@Base@0@@Z"(ptr %a0) comdat {
L0:
  %v234 = alloca ptr, align 8
  store ptr %a0, ptr %v234, align 8
  %t0 = load ptr, ptr %v234, align 8
  %t1 = call ptr @"??$Make@F@n3@@YAPEAU?$TB@F@0@AEBUFDef@Base@0@@Z"(ptr %t0)
  %t2 = icmp ne ptr %t1, null
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"??$UseIt@F@n3@@YAHAEBUFDef@Base@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f@A2@n4@@QEAAHH@Z"
}

$"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??BO3@n4@@QEBAPEQA2@1@HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BO3@n4@@QEBAPEQA2@1@HXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@A2@n4@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v258 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v258, align 4
  %t0 = load i32, ptr %v258, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t0, %t3
  ret i32 %t4
}

$"?g@A2@n4@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BO4@n4@@QEAAAEAP8A2@1@EBAHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BO4@n4@@QEAAAEAP8A2@1@EBAHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@UM2@n4@@@n4@@YAHPEAUM2@0@UO2@0@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v296 = alloca ptr, align 8
  %v297 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v296, align 8
  store i8 %a1, ptr %v297, align 1
  %t0 = load ptr, ptr %v296, align 8
  %t1 = call ptr @"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ"(ptr %v297)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = call i32 %t1(ptr %t2, i32 7)
  ret i32 %t3
}

$"??$call@UM2@n4@@@n4@@YAHPEAUM2@0@UO2@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@UA2@n4@@@n4@@YAHPEAUA2@0@UO2@0@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v296 = alloca ptr, align 8
  %v297 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v296, align 8
  store i8 %a1, ptr %v297, align 1
  %t0 = load ptr, ptr %v296, align 8
  %t1 = call ptr @"??BO2@n4@@QEBAP8A2@1@EAAHH@ZXZ"(ptr %v297)
  %t2 = call i32 %t1(ptr %t0, i32 7)
  ret i32 %t2
}

$"??$call@UA2@n4@@@n4@@YAHPEAUA2@0@UO2@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Make@F@n3@@YAPEAU?$TB@F@0@AEBUFDef@Base@0@@Z"(ptr %a0) comdat {
L0:
  %v238 = alloca ptr, align 8
  store ptr %a0, ptr %v238, align 8
  %t0 = load ptr, ptr %v238, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?t@?1???$Make@F@n3@@YAPEAU?$TB@F@1@AEBUFDef@Base@1@@Z@4U21@A", align 4
  ret ptr @"?t@?1???$Make@F@n3@@YAPEAU?$TB@F@1@AEBUFDef@Base@1@@Z@4U21@A"
}

$"??$Make@F@n3@@YAPEAU?$TB@F@0@AEBUFDef@Base@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@A2@n4@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v256 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v256, align 4
  %t0 = load i32, ptr %v256, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?f@A2@n4@@QEAAHH@Z" = comdat any

$"?t@?1???$Make@H@n3@@YAPEAU?$TB@H@1@AEBUFDef@Base@1@@Z@4U21@A" = comdat any

@"?t@?1???$Make@H@n3@@YAPEAU?$TB@H@1@AEBUFDef@Base@1@@Z@4U21@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?t@?1???$Make@F@n3@@YAPEAU?$TB@F@1@AEBUFDef@Base@1@@Z@4U21@A" = comdat any

@"?t@?1???$Make@F@n3@@YAPEAU?$TB@F@1@AEBUFDef@Base@1@@Z@4U21@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

