target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cnt@@3HA" = dso_local global i32 0, align 4

@"?v@@3W4V@@A" = dso_local global i8 1, align 1

@"?u@@3W4U@@A" = dso_local global i32 1, align 4

@"?x@@3W4X@@A" = dso_local global i16 1, align 2

@"?o@@3W4O@@A" = dso_local global i32 1, align 4

@"?w@@3W4W@@A" = dso_local global i32 0, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local zeroext i1 @"??8@YA_NAEBUK@@AEBW4V@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v39, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = icmp eq i32 %t3, %t6
  ret i1 %t7
}

define dso_local zeroext i1 @"??M@YA_NAEBUK@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_NW4V@@W4W@@@Z"(i8 %a0, i32 %a1) {
L0:
  %v44 = alloca i8, align 1
  %v45 = alloca i32, align 4
  store i8 %a0, ptr %v44, align 1
  store i32 %a1, ptr %v45, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_NW4O@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 8
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 false
}

define dso_local zeroext i1 @"??M@YA_NAEBW4O@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 16
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??9@YA_NW4O@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 1024
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"??H@YAHUK@@W4U@@@Z"(i32 %a0, i32 %a1) {
L0:
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 32
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i32 5
}

define dso_local i32 @"??U@YAHW4U@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 64
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i32 6
}

define dso_local i32 @"??I@YAHW4X@@H@Z"(i16 %a0, i32 %a1) {
L0:
  %v62 = alloca i16, align 2
  %v63 = alloca i32, align 4
  store i16 %a0, ptr %v62, align 2
  store i32 %a1, ptr %v63, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 128
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i32 7
}

define dso_local zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %a0, i32 %a1) {
L0:
  %v65 = alloca i16, align 2
  %v66 = alloca i32, align 4
  store i16 %a0, ptr %v65, align 2
  store i32 %a1, ptr %v66, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 256
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??O@YA_NW4U@@W4X@@@Z"(i32 %a0, i16 %a1) {
L0:
  %v68 = alloca i32, align 4
  %v69 = alloca i16, align 2
  store i32 %a0, ptr %v68, align 4
  store i16 %a1, ptr %v69, align 2
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 512
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??P@YA_NAEBUK@@W4U@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v72, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 2048
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local i32 @"?c@@YAHH@Z"(i32 %a0) {
L0:
  %v88 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v88, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v90, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t4 = load i32, ptr %v90, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t1 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp eq i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = call i32 @"?c@@YAHH@Z"(i32 %t5)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t8 = zext i8 %t7 to i32
  %t9 = zext i8 0 to i32
  %t10 = icmp eq i32 %t8, %t9
  %t11 = zext i1 %t10 to i32
  %t12 = call i32 @"?c@@YAHH@Z"(i32 %t11)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t14 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t15 = zext i8 %t13 to i32
  %t16 = zext i8 %t14 to i32
  %t17 = icmp ne i32 %t15, %t16
  %t18 = zext i1 %t17 to i32
  %t19 = call i32 @"?c@@YAHH@Z"(i32 %t18)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t21 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t22 = zext i8 %t20 to i32
  %t23 = zext i8 %t21 to i32
  %t24 = icmp slt i32 %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = call i32 @"?c@@YAHH@Z"(i32 %t25)
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t28 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t29 = call zeroext i1 @"??8@YA_NW4O@@0@Z"(i32 %t28, i32 %t27)
  %t30 = zext i1 %t29 to i32
  %t31 = call i32 @"?c@@YAHH@Z"(i32 %t30)
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t33 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t34 = call zeroext i1 @"??9@YA_NW4O@@0@Z"(i32 %t33, i32 %t32)
  %t35 = zext i1 %t34 to i32
  %t36 = call i32 @"?c@@YAHH@Z"(i32 %t35)
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t38 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t39 = icmp sgt i32 %t37, %t38
  %t40 = zext i1 %t39 to i32
  %t41 = call i32 @"?c@@YAHH@Z"(i32 %t40)
  call void @"?told@@YAXH@Z"(i32 %t41)
  %t42 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t43 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t44 = icmp eq i32 %t42, %t43
  %t45 = zext i1 %t44 to i32
  %t46 = call i32 @"?c@@YAHH@Z"(i32 %t45)
  call void @"?told@@YAXH@Z"(i32 %t46)
  %t47 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t48 = icmp eq i32 %t47, 1
  %t49 = zext i1 %t48 to i32
  %t50 = call i32 @"?c@@YAHH@Z"(i32 %t49)
  call void @"?told@@YAXH@Z"(i32 %t50)
  %t51 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t52 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t53 = icmp slt i32 %t51, %t52
  %t54 = zext i1 %t53 to i32
  %t55 = call i32 @"?c@@YAHH@Z"(i32 %t54)
  call void @"?told@@YAXH@Z"(i32 %t55)
  %t56 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t57 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t58 = call i32 @"??U@YAHW4U@@0@Z"(i32 %t57, i32 %t56)
  %t59 = call i32 @"?c@@YAHH@Z"(i32 %t58)
  call void @"?told@@YAXH@Z"(i32 %t59)
  %t60 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t61 = or i32 %t60, 1
  %t62 = call i32 @"?c@@YAHH@Z"(i32 %t61)
  call void @"?told@@YAXH@Z"(i32 %t62)
  %t63 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t64 = sext i16 %t63 to i32
  %t65 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t66 = call i32 @"??I@YAHW4X@@H@Z"(i16 %t65, i32 %t64)
  %t67 = call i32 @"?c@@YAHH@Z"(i32 %t66)
  call void @"?told@@YAXH@Z"(i32 %t67)
  %t68 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t69 = call i32 @"??I@YAHW4X@@H@Z"(i16 %t68, i32 1)
  %t70 = call i32 @"?c@@YAHH@Z"(i32 %t69)
  call void @"?told@@YAXH@Z"(i32 %t70)
  %t71 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t72 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t73 = call i32 @"??I@YAHW4X@@H@Z"(i16 %t72, i32 %t71)
  %t74 = call i32 @"?c@@YAHH@Z"(i32 %t73)
  call void @"?told@@YAXH@Z"(i32 %t74)
  %t75 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t76 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t75, i32 1)
  %t77 = zext i1 %t76 to i32
  %t78 = call i32 @"?c@@YAHH@Z"(i32 %t77)
  call void @"?told@@YAXH@Z"(i32 %t78)
  %t79 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t80 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t81 = sext i16 %t79 to i32
  %t82 = sext i16 %t80 to i32
  %t83 = icmp eq i32 %t81, %t82
  %t84 = zext i1 %t83 to i32
  %t85 = call i32 @"?c@@YAHH@Z"(i32 %t84)
  call void @"?told@@YAXH@Z"(i32 %t85)
  %t86 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t87 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t88 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t87, i32 %t86)
  %t89 = zext i1 %t88 to i32
  %t90 = call i32 @"?c@@YAHH@Z"(i32 %t89)
  call void @"?told@@YAXH@Z"(i32 %t90)
  %t91 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t92 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t93 = sext i16 %t91 to i32
  %t94 = icmp sgt i32 %t93, %t92
  %t95 = zext i1 %t94 to i32
  %t96 = call i32 @"?c@@YAHH@Z"(i32 %t95)
  call void @"?told@@YAXH@Z"(i32 %t96)
  %t97 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t98 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t99 = call zeroext i1 @"??O@YA_NW4U@@W4X@@@Z"(i32 %t98, i16 %t97)
  %t100 = zext i1 %t99 to i32
  %t101 = call i32 @"?c@@YAHH@Z"(i32 %t100)
  call void @"?told@@YAXH@Z"(i32 %t101)
  %t102 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t103 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t104 = icmp sgt i32 %t102, %t103
  %t105 = zext i1 %t104 to i32
  %t106 = call i32 @"?c@@YAHH@Z"(i32 %t105)
  call void @"?told@@YAXH@Z"(i32 %t106)
  %t107 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t108 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t109 = icmp sge i32 %t107, %t108
  %t110 = zext i1 %t109 to i32
  %t111 = call i32 @"?c@@YAHH@Z"(i32 %t110)
  call void @"?told@@YAXH@Z"(i32 %t111)
  %t112 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t113 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t114 = sext i16 %t113 to i32
  %t115 = icmp sge i32 %t112, %t114
  %t116 = zext i1 %t115 to i32
  %t117 = call i32 @"?c@@YAHH@Z"(i32 %t116)
  call void @"?told@@YAXH@Z"(i32 %t117)
  %t118 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t119 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t120 = zext i8 %t118 to i32
  %t121 = zext i8 %t119 to i32
  %t122 = icmp sgt i32 %t120, %t121
  %t123 = zext i1 %t122 to i32
  %t124 = call i32 @"?c@@YAHH@Z"(i32 %t123)
  call void @"?told@@YAXH@Z"(i32 %t124)
  %t125 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t126 = call ptr @"??0K@@QEAA@W4V@@@Z"(ptr %m0, i8 %t125)
  %t127 = call zeroext i1 @"??8@YA_NAEBUK@@AEBW4V@@@Z"(ptr %m0, ptr @"?v@@3W4V@@A")
  %t128 = zext i1 %t127 to i32
  %t129 = call i32 @"?c@@YAHH@Z"(i32 %t128)
  call void @"?told@@YAXH@Z"(i32 %t129)
  %t130 = load i32, ptr @"?w@@3W4W@@A", align 4
  %t131 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t132 = call zeroext i1 @"??8@YA_NW4V@@W4W@@@Z"(i8 %t131, i32 %t130)
  %t133 = zext i1 %t132 to i32
  %t134 = call i32 @"?c@@YAHH@Z"(i32 %t133)
  call void @"?told@@YAXH@Z"(i32 %t134)
  %t135 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t136 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t137 = call ptr @"??0K@@QEAA@W4U@@@Z"(ptr %m1, i32 %t136)
  %t138 = load i32, ptr %m1, align 4
  %t139 = call i32 @"??H@YAHUK@@W4U@@@Z"(i32 %t138, i32 %t135)
  %t140 = call i32 @"?c@@YAHH@Z"(i32 %t139)
  call void @"?told@@YAXH@Z"(i32 %t140)
  %t141 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t142 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t143 = sext i16 %t141 to i32
  %t144 = sext i16 %t142 to i32
  %t145 = icmp slt i32 %t143, %t144
  %t146 = zext i1 %t145 to i32
  %t147 = call i32 @"?c@@YAHH@Z"(i32 %t146)
  call void @"?told@@YAXH@Z"(i32 %t147)
  %t148 = trunc i32 1 to i16
  %t149 = sext i16 %t148 to i32
  %t150 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t151 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t150, i32 %t149)
  %t152 = zext i1 %t151 to i32
  %t153 = call i32 @"?c@@YAHH@Z"(i32 %t152)
  call void @"?told@@YAXH@Z"(i32 %t153)
  %t154 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t155 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t154, i32 1)
  %t156 = zext i1 %t155 to i32
  %t157 = call i32 @"?c@@YAHH@Z"(i32 %t156)
  call void @"?told@@YAXH@Z"(i32 %t157)
  %t158 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t159 = call zeroext i1 @"??8@YA_NW4O@@0@Z"(i32 %t158, i32 0)
  %t160 = zext i1 %t159 to i32
  %t161 = call i32 @"?c@@YAHH@Z"(i32 %t160)
  call void @"?told@@YAXH@Z"(i32 %t161)
  %t162 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t163 = sitofp i32 %t162 to double
  %t164 = fcmp olt double %t163, 0x4004000000000000
  %t165 = zext i1 %t164 to i32
  %t166 = call i32 @"?c@@YAHH@Z"(i32 %t165)
  call void @"?told@@YAXH@Z"(i32 %t166)
  %t167 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t168 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t169 = call i32 @"??$eq@W4V@@W41@@@YAHW4V@@0@Z"(i8 %t168, i8 %t167)
  %t170 = call i32 @"?c@@YAHH@Z"(i32 %t169)
  call void @"?told@@YAXH@Z"(i32 %t170)
  %t171 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t172 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t173 = call i32 @"??$eq@W4O@@W41@@@YAHW4O@@0@Z"(i32 %t172, i32 %t171)
  %t174 = call i32 @"?c@@YAHH@Z"(i32 %t173)
  call void @"?told@@YAXH@Z"(i32 %t174)
  %t175 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t176 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t177 = call i32 @"??$eq@W4X@@W41@@@YAHW4X@@0@Z"(i16 %t176, i16 %t175)
  %t178 = call i32 @"?c@@YAHH@Z"(i32 %t177)
  call void @"?told@@YAXH@Z"(i32 %t178)
  %t179 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t180 = call i32 @"??$eq@W4X@@H@@YAHW4X@@H@Z"(i16 %t179, i32 1)
  %t181 = call i32 @"?c@@YAHH@Z"(i32 %t180)
  call void @"?told@@YAXH@Z"(i32 %t181)
  %t182 = load i32, ptr @"?w@@3W4W@@A", align 4
  %t183 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t184 = call i32 @"??$eq@W4V@@W4W@@@@YAHW4V@@W4W@@@Z"(i8 %t183, i32 %t182)
  %t185 = call i32 @"?c@@YAHH@Z"(i32 %t184)
  call void @"?told@@YAXH@Z"(i32 %t185)
  %t186 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t187 = load i32, ptr @"?w@@3W4W@@A", align 4
  %t188 = call i32 @"??$eq@W4W@@W4V@@@@YAHW4W@@W4V@@@Z"(i32 %t187, i8 %t186)
  %t189 = call i32 @"?c@@YAHH@Z"(i32 %t188)
  call void @"?told@@YAXH@Z"(i32 %t189)
  %t190 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t191 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t192 = call i32 @"??$eq@W4U@@W4X@@@@YAHW4U@@W4X@@@Z"(i32 %t191, i16 %t190)
  %t193 = call i32 @"?c@@YAHH@Z"(i32 %t192)
  call void @"?told@@YAXH@Z"(i32 %t193)
  %t194 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t195 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t196 = call i32 @"??$lt@W4U@@W41@@@YAHW4U@@0@Z"(i32 %t195, i32 %t194)
  %t197 = call i32 @"?c@@YAHH@Z"(i32 %t196)
  call void @"?told@@YAXH@Z"(i32 %t197)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t1 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t2 = call i32 @"??$lt@W4V@@W41@@@YAHW4V@@0@Z"(i8 %t1, i8 %t0)
  %t3 = call i32 @"?c@@YAHH@Z"(i32 %t2)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = load i32, ptr @"?w@@3W4W@@A", align 4
  %t5 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t6 = call i32 @"??$lt@W4V@@W4W@@@@YAHW4V@@W4W@@@Z"(i8 %t5, i32 %t4)
  %t7 = call i32 @"?c@@YAHH@Z"(i32 %t6)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t9 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t10 = call i32 @"??$lt@W4O@@W41@@@YAHW4O@@0@Z"(i32 %t9, i32 %t8)
  %t11 = call i32 @"?c@@YAHH@Z"(i32 %t10)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t13 = call i32 @"??$eq@W4V@@H@@YAHW4V@@H@Z"(i8 %t12, i32 1)
  %t14 = call i32 @"?c@@YAHH@Z"(i32 %t13)
  call void @"?told@@YAXH@Z"(i32 %t14)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v97, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@W4V@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v29, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v29, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@@QEAA@W4V@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@W4U@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  %t3 = add nsw i32 %t2, 20
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K@@QEAA@W4U@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4V@@W41@@@YAHW4V@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca i8, align 1
  %v77 = alloca i8, align 1
  %v80 = alloca i32, align 4
  store i8 %a0, ptr %v76, align 1
  store i8 %a1, ptr %v77, align 1
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i8, ptr %v76, align 1
  %t1 = load i8, ptr %v77, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp eq i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v80, align 4
  %t6 = load i32, ptr @"?cnt@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v80, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$eq@W4V@@W41@@@YAHW4V@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4O@@W41@@@YAHW4O@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  store i32 %a1, ptr %v77, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load i32, ptr %v76, align 4
  %t2 = call zeroext i1 @"??8@YA_NW4O@@0@Z"(i32 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v80, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$eq@W4O@@W41@@@YAHW4O@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4X@@W41@@@YAHW4X@@0@Z"(i16 %a0, i16 %a1) comdat {
L0:
  %v76 = alloca i16, align 2
  %v77 = alloca i16, align 2
  %v80 = alloca i32, align 4
  store i16 %a0, ptr %v76, align 2
  store i16 %a1, ptr %v77, align 2
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i16, ptr %v76, align 2
  %t1 = load i16, ptr %v77, align 2
  %t2 = sext i16 %t0 to i32
  %t3 = sext i16 %t1 to i32
  %t4 = icmp eq i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v80, align 4
  %t6 = load i32, ptr @"?cnt@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v80, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$eq@W4X@@W41@@@YAHW4X@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4X@@H@@YAHW4X@@H@Z"(i16 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca i16, align 2
  %v77 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i16 %a0, ptr %v76, align 2
  store i32 %a1, ptr %v77, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load i16, ptr %v76, align 2
  %t2 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v80, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$eq@W4X@@H@@YAHW4X@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4V@@W4W@@@@YAHW4V@@W4W@@@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca i8, align 1
  %v77 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i8 %a0, ptr %v76, align 1
  store i32 %a1, ptr %v77, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load i8, ptr %v76, align 1
  %t2 = call zeroext i1 @"??8@YA_NW4V@@W4W@@@Z"(i8 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v80, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$eq@W4V@@W4W@@@@YAHW4V@@W4W@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4W@@W4V@@@@YAHW4W@@W4V@@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca i8, align 1
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  store i8 %a1, ptr %v77, align 1
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = load i8, ptr %v77, align 1
  %t2 = call zeroext i1 @"??8@YA_NW4V@@W4W@@@Z"(i8 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v80, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$eq@W4W@@W4V@@@@YAHW4W@@W4V@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4U@@W4X@@@@YAHW4U@@W4X@@@Z"(i32 %a0, i16 %a1) comdat {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca i16, align 2
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  store i16 %a1, ptr %v77, align 2
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = load i16, ptr %v77, align 2
  %t2 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v80, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v80, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$eq@W4U@@W4X@@@@YAHW4U@@W4X@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@W4U@@W41@@@YAHW4U@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = load i32, ptr %v84, align 4
  %t2 = icmp slt i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v87, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v87, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$lt@W4U@@W41@@@YAHW4U@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@W4V@@W41@@@YAHW4V@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v83 = alloca i8, align 1
  %v84 = alloca i8, align 1
  %v87 = alloca i32, align 4
  store i8 %a0, ptr %v83, align 1
  store i8 %a1, ptr %v84, align 1
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i8, ptr %v83, align 1
  %t1 = load i8, ptr %v84, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp slt i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v87, align 4
  %t6 = load i32, ptr @"?cnt@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v87, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$lt@W4V@@W41@@@YAHW4V@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@W4V@@W4W@@@@YAHW4V@@W4W@@@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v83 = alloca i8, align 1
  %v84 = alloca i32, align 4
  store i8 %a0, ptr %v83, align 1
  store i32 %a1, ptr %v84, align 4
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$lt@W4V@@W4W@@@@YAHW4V@@W4W@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lt@W4O@@W41@@@YAHW4O@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$lt@W4O@@W41@@@YAHW4O@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$eq@W4V@@H@@YAHW4V@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca i8, align 1
  %v77 = alloca i32, align 4
  store i8 %a0, ptr %v76, align 1
  store i32 %a1, ptr %v77, align 4
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

$"??$eq@W4V@@H@@YAHW4V@@H@Z" = comdat any

