target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?said@n7@@3IA" = internal global i32 0, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

@"?said@n9@@3IA" = internal global i32 0, align 4

@"?said@n10@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@N@n2@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$f@UA@n2@@@n2@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@AEAHH@n4@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@UA@n4@@U12@@n4@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@UB@n4@@U12@@n4@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$f@UC@n4@@U12@@n4@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$f@AEAHW4E@n4@@@n4@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@AEAH@n5@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@UA@n5@@@n5@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$f@UB@n5@@@n5@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$f@AEAUC@n5@@@n5@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.0)
  %t1 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t2 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t3 = call i32 @"??$f3@AEAUC2@n6@@@n6@@YAHXZ"()
  %t4 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t3)
  %t5 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t6 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t7 = call i32 @"??$g@H@?$S6@AEAUC2@n6@@@n6@@SAHXZ"()
  %t8 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t7)
  %t9 = zext i1 false to i32
  %t10 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t9)
  %t11 = zext i1 false to i32
  %t12 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t11)
  %t13 = zext i1 false to i32
  %t14 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t13)
  %t15 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t16 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t17 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t18 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t19 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.4)
  %t20 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t21 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t22 = call i32 @"??$f3@$$QEAN@n6@@YAHXZ"()
  %t23 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t22)
  %t24 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t25 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t26 = call i32 @"??$g@H@?$S6@$$QEAN@n6@@SAHXZ"()
  %t27 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t26)
  %t28 = zext i1 false to i32
  %t29 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t28)
  %t30 = zext i1 false to i32
  %t31 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t30)
  %t32 = zext i1 false to i32
  %t33 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t32)
  %t34 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t35 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t36 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t37 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t38 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.5)
  %t39 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t40 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t41 = call i32 @"??$f3@$$QEBUC2@n6@@@n6@@YAHXZ"()
  %t42 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t41)
  %t43 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t44 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t45 = call i32 @"??$g@H@?$S6@$$QEBUC2@n6@@@n6@@SAHXZ"()
  %t46 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t45)
  %t47 = zext i1 false to i32
  %t48 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t47)
  %t49 = zext i1 false to i32
  %t50 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t49)
  %t51 = zext i1 false to i32
  %t52 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t51)
  %t53 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t54 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t55 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t56 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t57 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.6)
  %t58 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t59 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t60 = call i32 @"??$f3@UC2@n6@@@n6@@YAHXZ"()
  %t61 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t60)
  %t62 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t63 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t64 = call i32 @"??$g@H@?$S6@UC2@n6@@@n6@@SAHXZ"()
  %t65 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t64)
  %t66 = zext i1 true to i32
  %t67 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t66)
  %t68 = zext i1 true to i32
  %t69 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t68)
  %t70 = zext i1 true to i32
  %t71 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t70)
  %t72 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t73 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t74 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 2)
  %t75 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t76 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.7)
  %t77 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t78 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t79 = call i32 @"??$f3@H@n6@@YAHXZ"()
  %t80 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t79)
  %t81 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t82 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t83 = call i32 @"??$g@H@?$S6@H@n6@@SAHXZ"()
  %t84 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t83)
  %t85 = zext i1 true to i32
  %t86 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t85)
  %t87 = zext i1 true to i32
  %t88 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t87)
  %t89 = zext i1 true to i32
  %t90 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t89)
  %t91 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t92 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t93 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 2)
  %t94 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t95 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.8)
  %t96 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t97 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t98 = call i32 @"??$f3@$$CBUC2@n6@@@n6@@YAHXZ"()
  %t99 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t98)
  %t100 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t101 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t102 = call i32 @"??$g@H@?$S6@$$CBUC2@n6@@@n6@@SAHXZ"()
  %t103 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t102)
  %t104 = zext i1 true to i32
  %t105 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t104)
  %t106 = zext i1 true to i32
  %t107 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t106)
  %t108 = zext i1 true to i32
  %t109 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t108)
  %t110 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t111 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 1)
  %t112 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 2)
  %t113 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t114 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.9)
  %t115 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t116 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t117 = call i32 @"??$f3@$$BY01H@n6@@YAHXZ"()
  %t118 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t117)
  %t119 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t120 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t121 = call i32 @"??$g@H@?$S6@$$BY01H@n6@@SAHXZ"()
  %t122 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t121)
  %t123 = zext i1 false to i32
  %t124 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t123)
  %t125 = zext i1 false to i32
  %t126 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t125)
  %t127 = zext i1 false to i32
  %t128 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t127)
  %t129 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t130 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t131 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t132 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  %t133 = call i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr @.str.1, ptr @.str.10)
  %t134 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t135 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t136 = call i32 @"??$f3@$$A6AHXZ@n6@@YAHXZ"()
  %t137 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t136)
  %t138 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t139 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t140 = call i32 @"??$g@H@?$S6@$$A6AHXZ@n6@@SAHXZ"()
  %t141 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t140)
  %t142 = zext i1 false to i32
  %t143 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t142)
  %t144 = zext i1 false to i32
  %t145 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t144)
  %t146 = zext i1 false to i32
  %t147 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 %t146)
  %t148 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t149 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t150 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.2, i32 0)
  %t151 = call i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp eq i64 8, %t0
  %t2 = sext i32 1 to i64
  %t3 = icmp eq i64 8, %t2
  %t4 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n7@@YAHPEBD_N111111111@Z"(ptr @.str.11, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext %t3, i1 zeroext %t1)
  ret i32 0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  call void @"??$p@UC1@n8@@@n8@@YAXXZ"()
  call void @"??$p@AEAUC1@n8@@@n8@@YAXXZ"()
  call void @"??$p@UC0@n8@@@n8@@YAXXZ"()
  call void @"??$p@UD@n8@@@n8@@YAXXZ"()
  call void @"??$p@AEBUD@n8@@@n8@@YAXXZ"()
  call void @"??$p@UE@n8@@@n8@@YAXXZ"()
  call void @"??$p@UF@n8@@@n8@@YAXXZ"()
  call void @"??$p@H@n8@@YAXXZ"()
  call void @"??$p@AEAH@n8@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  call void @"??$p@$$QEAUC1@n9@@$$A6AHH@Z@n9@@YAXXZ"()
  call void @"??$p@UC1@n9@@$$A6AHH@Z@n9@@YAXXZ"()
  call void @"??$p@$$A6AHXZAEAUC1@n9@@@n9@@YAXXZ"()
  call void @"??$p@AEAUC1@n9@@$$A6AHXZ@n9@@YAXXZ"()
  call void @"??$p@AEAUS0@n9@@AEBN@n9@@YAXXZ"()
  call void @"??$p@AEAUS0@n9@@AEBH@n9@@YAXXZ"()
  call void @"??$p@$$QEBUS0@n9@@UC1@2@@n9@@YAXXZ"()
  call void @"??$p@$$QEBUS1@n9@@N@n9@@YAXXZ"()
  call void @"??$p@AEBUS1@n9@@N@n9@@YAXXZ"()
  call void @"??$p@$$QEAUS1@n9@@UC1@2@@n9@@YAXXZ"()
  call void @"??$p@AEBUS2@n9@@$$A6AHH@Z@n9@@YAXXZ"()
  call void @"??$p@$$QEAUS2@n9@@$$A6AHH@Z@n9@@YAXXZ"()
  call void @"??$p@$$QEAUS0@n9@@US1@2@@n9@@YAXXZ"()
  call void @"??$p@AEAUS0@n9@@US1@2@@n9@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  call void @"??$p@AEAUC3@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@AEAUC3@n10@@AEAU12@@n10@@YAXXZ"()
  call void @"??$p@UC3@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@$$CBUC3@n10@@AEAU12@@n10@@YAXXZ"()
  call void @"??$p@UC4@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@UC5@n10@@H@n10@@YAXXZ"()
  call void @"??$p@UC5@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@AEBUC5@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@UC6@n10@@U12@@n10@@YAXXZ"()
  call void @"??$p@UC6@n10@@H@n10@@YAXXZ"()
  call void @"??$p@AEAHH@n10@@YAXXZ"()
  call void @"??$p@HH@n10@@YAXXZ"()
  call void @"??$p@AEAHUC5@n10@@@n10@@YAXXZ"()
  call void @"??$p@AEAPEAHPEAH@n10@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v392 = alloca i32, align 4
  store i32 7, ptr %v392, align 4
  %t0 = load i32, ptr %v392, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v392, align 4
  %t4 = load i32, ptr %v392, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v392, align 4
  %t8 = load i32, ptr %v392, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v392, align 4
  %t12 = load i32, ptr %v392, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v392, align 4
  %t16 = load i32, ptr %v392, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v392, align 4
  %t20 = load i32, ptr %v392, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v392, align 4
  %t24 = load i32, ptr %v392, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v392, align 4
  %t28 = load i32, ptr %v392, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n6@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v392, align 4
  %t32 = load i32, ptr %v392, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n7@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v392, align 4
  %t36 = load i32, ptr %v392, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n7@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v392, align 4
  %t40 = load i32, ptr %v392, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n8@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v392, align 4
  %t44 = load i32, ptr %v392, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n8@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v392, align 4
  %t48 = load i32, ptr %v392, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n9@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v392, align 4
  %t52 = load i32, ptr %v392, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n9@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v392, align 4
  %t56 = load i32, ptr %v392, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n10@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v392, align 4
  %t60 = load i32, ptr %v392, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n10@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v392, align 4
  %t64 = load i32, ptr %v392, align 4
  ret i32 %t64
}

define dso_local i32 @"?run_ends_quietly@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@N@n2@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@N@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n2@@@n2@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UA@n2@@@n2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAHH@n4@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@AEAHH@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n4@@U12@@n4@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UA@n4@@U12@@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@n4@@U12@@n4@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UB@n4@@U12@@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UC@n4@@U12@@n4@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UC@n4@@U12@@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAHW4E@n4@@@n4@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@AEAHW4E@n4@@@n4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@n5@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@AEAH@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UA@n5@@@n5@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UA@n5@@@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UB@n5@@@n5@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@UB@n5@@@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUC@n5@@@n5@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 2, %L1 ], [ 1, %L2 ]
  ret i32 %t0
}

$"??$f@AEAUC@n5@@@n5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@PEBD@n6@@YAHPEBD0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v99 = alloca ptr, align 8
  %v404 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  store ptr %a1, ptr %v404, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v99, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v99, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load ptr, ptr %v404, align 8
  call void @"?say@n6@@YAXPEBD@Z"(ptr %t8)
  ret i32 0
}

$"??$printf@PEBD@n6@@YAHPEBD0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v99 = alloca ptr, align 8
  %v404 = alloca i32, align 4
  store ptr %a0, ptr %v99, align 8
  store i32 %a1, ptr %v404, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v99, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v99, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v404, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n6@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@AEAUC2@n6@@@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f3@AEAUC2@n6@@@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@AEAUC2@n6@@@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@?$S6@AEAUC2@n6@@@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n6@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v99, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v99, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n6@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$QEAN@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f3@$$QEAN@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@$$QEAN@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@?$S6@$$QEAN@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$QEBUC2@n6@@@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f3@$$QEBUC2@n6@@@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@$$QEBUC2@n6@@@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@?$S6@$$QEBUC2@n6@@@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@UC2@n6@@@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f3@UC2@n6@@@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@UC2@n6@@@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@H@?$S6@UC2@n6@@@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@H@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f3@H@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@H@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@H@?$S6@H@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$CBUC2@n6@@@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$f3@$$CBUC2@n6@@@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@$$CBUC2@n6@@@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$g@H@?$S6@$$CBUC2@n6@@@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$BY01H@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f3@$$BY01H@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@$$BY01H@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@?$S6@$$BY01H@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$A6AHXZ@n6@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$f3@$$A6AHXZ@n6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$S6@$$A6AHXZ@n6@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$g@H@?$S6@$$A6AHXZ@n6@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N_N@n7@@YAHPEBD_N111111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9, i1 zeroext %a10) comdat {
L0:
  %v180 = alloca ptr, align 8
  %v404 = alloca i8, align 1
  %v405 = alloca i8, align 1
  %v406 = alloca i8, align 1
  %v407 = alloca i8, align 1
  %v408 = alloca i8, align 1
  %v409 = alloca i8, align 1
  %v410 = alloca i8, align 1
  %v411 = alloca i8, align 1
  %v412 = alloca i8, align 1
  %v413 = alloca i8, align 1
  store ptr %a0, ptr %v180, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v404, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v405, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v406, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v407, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v408, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v409, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v410, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v411, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v412, align 1
  %t9 = zext i1 %a10 to i8
  store i8 %t9, ptr %v413, align 1
  br label %L1
L1:
  %t10 = load ptr, ptr %v180, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %L2, label %L3
L2:
  %t14 = load ptr, ptr %v180, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v180, align 8
  %t16 = load i8, ptr %t14, align 1
  %t17 = sext i8 %t16 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t17)
  br label %L1
L3:
  %t18 = load i8, ptr %v404, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v405, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t23)
  %t24 = load i8, ptr %v406, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t26)
  %t27 = load i8, ptr %v407, align 1
  %t28 = trunc i8 %t27 to i1
  %t29 = zext i1 %t28 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t29)
  %t30 = load i8, ptr %v408, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t32)
  %t33 = load i8, ptr %v409, align 1
  %t34 = trunc i8 %t33 to i1
  %t35 = zext i1 %t34 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t35)
  %t36 = load i8, ptr %v410, align 1
  %t37 = trunc i8 %t36 to i1
  %t38 = zext i1 %t37 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t38)
  %t39 = load i8, ptr %v411, align 1
  %t40 = trunc i8 %t39 to i1
  %t41 = zext i1 %t40 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t41)
  %t42 = load i8, ptr %v412, align 1
  %t43 = trunc i8 %t42 to i1
  %t44 = zext i1 %t43 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t44)
  %t45 = load i8, ptr %v413, align 1
  %t46 = trunc i8 %t45 to i1
  %t47 = zext i1 %t46 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t47)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N_N@n7@@YAHPEBD_N111111111@Z" = comdat any

define linkonce_odr dso_local void @"??$p@UC1@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@UC1@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@UC1@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC1@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@AEAUC1@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@AEAUC1@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC0@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@UC0@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@UC0@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@UD@n8@@@n8@@YAHH@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 %t0)
  ret void
}

$"??$p@UD@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUD@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@AEBUD@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext true, i32 %t0)
  ret void
}

$"??$p@AEBUD@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@UE@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@UE@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n8@@@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@UF@n8@@@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@UF@n8@@@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@H@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@H@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAH@n8@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@AEAH@n8@@YAHJ@Z"(i32 0)
  %t1 = call i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 %t0)
  ret void
}

$"??$p@AEAH@n8@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUC1@n9@@$$A6AHH@Z@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEAUC1@n9@@$$A6AHH@Z@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC1@n9@@$$A6AHH@Z@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC1@n9@@$$A6AHH@Z@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$A6AHXZAEAUC1@n9@@@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$A6AHXZAEAUC1@n9@@@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC1@n9@@$$A6AHXZ@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEAUC1@n9@@$$A6AHXZ@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUS0@n9@@AEBN@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEAUS0@n9@@AEBN@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUS0@n9@@AEBH@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEAUS0@n9@@AEBH@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEBUS0@n9@@UC1@2@@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEBUS0@n9@@UC1@2@@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEBUS1@n9@@N@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEBUS1@n9@@N@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUS1@n9@@N@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEBUS1@n9@@N@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUS1@n9@@UC1@2@@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEAUS1@n9@@UC1@2@@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUS2@n9@@$$A6AHH@Z@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEBUS2@n9@@$$A6AHH@Z@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUS2@n9@@$$A6AHH@Z@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEAUS2@n9@@$$A6AHH@Z@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$QEAUS0@n9@@US1@2@@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$QEAUS0@n9@@US1@2@@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUS0@n9@@US1@2@@n9@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr @.str.13, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@AEAUS0@n9@@US1@2@@n9@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC3@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@AEAUC3@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAUC3@n10@@AEAU12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@AEAUC3@n10@@AEAU12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC3@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@UC3@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$CBUC3@n10@@AEAU12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@$$CBUC3@n10@@AEAU12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC4@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@UC4@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC5@n10@@H@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 1)
  ret void
}

$"??$p@UC5@n10@@H@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC5@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@UC5@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEBUC5@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@AEBUC5@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC6@n10@@U12@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@UC6@n10@@U12@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC6@n10@@H@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@UC6@n10@@H@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAHH@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@AEAHH@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@HH@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext false, i32 0)
  ret void
}

$"??$p@HH@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAHUC5@n10@@@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext false, i1 zeroext false, i32 0)
  ret void
}

$"??$p@AEAHUC5@n10@@@n10@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@AEAPEAHPEAH@n10@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr @.str.12, i1 zeroext true, i1 zeroext true, i32 2)
  ret void
}

$"??$p@AEAPEAHPEAH@n10@@YAXXZ" = comdat any

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v96, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  ret void
}

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v177 = alloca i32, align 4
  store i32 %a0, ptr %v177, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v177, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$f@UC1@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@UC1@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i32 %a3) comdat {
L0:
  %v216 = alloca ptr, align 8
  %v404 = alloca i8, align 1
  %v405 = alloca i8, align 1
  %v406 = alloca i32, align 4
  store ptr %a0, ptr %v216, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v404, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v405, align 1
  store i32 %a3, ptr %v406, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v216, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v216, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v216, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i8, ptr %v404, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr %v405, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t15)
  %t16 = load i32, ptr %v406, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t16)
  ret i32 0
}

$"??$printf@_N_NH@n8@@YAHPEBD_N1H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUC1@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@AEAUC1@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UC0@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@UC0@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UD@n8@@@n8@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v260 = alloca i32, align 4
  store i32 %a0, ptr %v260, align 4
  ret i32 1
}

$"??$f@UD@n8@@@n8@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEBUD@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@AEBUD@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UE@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@UE@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UF@n8@@@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@UF@n8@@@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@H@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAH@n8@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v256 = alloca i32, align 4
  store i32 %a0, ptr %v256, align 4
  ret i32 0
}

$"??$f@AEAH@n8@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v274 = alloca ptr, align 8
  %v404 = alloca i8, align 1
  %v405 = alloca i8, align 1
  %v406 = alloca i8, align 1
  %v407 = alloca i8, align 1
  store ptr %a0, ptr %v274, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v404, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v405, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v406, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v407, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v274, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v274, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v274, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v404, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v405, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v406, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v407, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n9@@YAHPEBD_N111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i32 %a3) comdat {
L0:
  %v339 = alloca ptr, align 8
  %v404 = alloca i8, align 1
  %v405 = alloca i8, align 1
  %v406 = alloca i32, align 4
  store ptr %a0, ptr %v339, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v404, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v405, align 1
  store i32 %a3, ptr %v406, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v339, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v339, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v339, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i8, ptr %v404, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr %v405, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t15)
  %t16 = load i32, ptr %v406, align 4
  call void @"?say@n10@@YAXH@Z"(i32 %t16)
  ret i32 0
}

$"??$printf@_N_NH@n10@@YAHPEBD_N1H@Z" = comdat any

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v213, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

define internal void @"?say@n9@@YAXH@Z"(i32 %a0) {
L0:
  %v271 = alloca i32, align 4
  store i32 %a0, ptr %v271, align 4
  %t0 = load i32, ptr @"?said@n9@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v271, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n9@@3IA", align 4
  ret void
}

define internal void @"?say@n10@@YAXH@Z"(i32 %a0) {
L0:
  %v336 = alloca i32, align 4
  store i32 %a0, ptr %v336, align 4
  %t0 = load i32, ptr @"?said@n10@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v336, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n10@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [4 x i8] c"C2&\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"%s: \00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.4 = private unnamed_addr constant [9 x i8] c"double&&\00", align 1

@.str.5 = private unnamed_addr constant [11 x i8] c"const C2&&\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"C2\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"int\00", align 1

@.str.8 = private unnamed_addr constant [9 x i8] c"const C2\00", align 1

@.str.9 = private unnamed_addr constant [7 x i8] c"int[2]\00", align 1

@.str.10 = private unnamed_addr constant [6 x i8] c"int()\00", align 1

@.str.11 = private unnamed_addr constant [24 x i8] c"%d%d%d%d %d%d%d%d %d%d\0A\00", align 1

@.str.12 = private unnamed_addr constant [8 x i8] c"%d%d%d \00", align 1

@.str.13 = private unnamed_addr constant [10 x i8] c"%d%d%d%d \00", align 1

