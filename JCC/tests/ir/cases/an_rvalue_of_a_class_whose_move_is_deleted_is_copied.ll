target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 0, align 4

@"?seen@nonconst@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?implicit_ones@@YAHXZ"() {
L0:
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca [8 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [16 x i8], align 4
  %v73 = alloca [16 x i8], align 4
  %v74 = alloca [12 x i8], align 4
  %v75 = alloca [12 x i8], align 4
  %v76 = alloca [16 x i8], align 8
  %v77 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0No@@QEAA@XZ"(ptr %v65)
  %t1 = getelementptr inbounds i8, ptr %v65, i64 4
  %t2 = call ptr @"??0L@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$mv@UH1@@@@YA$$QEAUH1@@AEAU0@@Z"(ptr %v65)
  %t4 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %v66, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v66, i64 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %t5, ptr %t6)
  %t8 = load i32, ptr @"?log@@3HA", align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = getelementptr inbounds i8, ptr %v66, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr @"?log@@3HA", align 4
  %t13 = call ptr @"??$mv@UH1@@@@YA$$QEAUH1@@AEAU0@@Z"(ptr %v65)
  %t14 = call ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %v66, ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %v66, i64 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 4
  %t17 = call ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %t15, ptr %t16)
  %t18 = load i32, ptr @"?log@@3HA", align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = getelementptr inbounds i8, ptr %v66, i64 4
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr @"?log@@3HA", align 4
  %t23 = call ptr @"??0L@@QEAA@XZ"(ptr %v67)
  %t24 = getelementptr inbounds i8, ptr %v67, i64 4
  %t25 = call ptr @"??0No@@QEAA@XZ"(ptr %t24)
  %t26 = call ptr @"??$mv@UH2@@@@YA$$QEAUH2@@AEAU0@@Z"(ptr %v67)
  %t27 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %v68, ptr %t26)
  %t28 = getelementptr inbounds i8, ptr %v68, i64 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 4
  %t30 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t28, ptr %t29)
  %t31 = load i32, ptr @"?log@@3HA", align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = load i32, ptr %v68, align 4
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr @"?log@@3HA", align 4
  %t35 = call ptr @"??$mv@UH2@@@@YA$$QEAUH2@@AEAU0@@Z"(ptr %v67)
  %t36 = call ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %v68, ptr %t35)
  %t37 = getelementptr inbounds i8, ptr %v68, i64 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 4
  %t39 = call ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %t37, ptr %t38)
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = load i32, ptr %v68, align 4
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr @"?log@@3HA", align 4
  %t44 = call ptr @"??$mv@UH2@@@@YA$$QEAUH2@@AEAU0@@Z"(ptr %v67)
  %t45 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %v69, ptr %t44)
  %t46 = getelementptr inbounds i8, ptr %v69, i64 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 4
  %t48 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t46, ptr %t47)
  %t49 = load i32, ptr @"?log@@3HA", align 4
  %t50 = mul nsw i32 %t49, 3
  %t51 = call i32 @"lambda.0"(ptr %v69)
  %t52 = add nsw i32 %t50, %t51
  store i32 %t52, ptr @"?log@@3HA", align 4
  %t53 = call ptr @"??$mv@V<lambda_1>@?3??implicit_ones@@YAHXZ@@@YA$$QEAV<lambda_1>@?3??implicit_ones@@YAHXZ@AEAV0?3??1@YAHXZ@@Z"(ptr %v69)
  %t54 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %v71, ptr %t53)
  %t55 = getelementptr inbounds i8, ptr %v71, i64 4
  %t56 = getelementptr inbounds i8, ptr %t53, i64 4
  %t57 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t55, ptr %t56)
  %t58 = load i32, ptr @"?log@@3HA", align 4
  %t59 = mul nsw i32 %t58, 3
  %t60 = call i32 @"lambda.0"(ptr %v71)
  %t61 = add nsw i32 %t59, %t60
  store i32 %t61, ptr @"?log@@3HA", align 4
  %t62 = call ptr @"??0L@@QEAA@XZ"(ptr %v72)
  %t63 = getelementptr inbounds i8, ptr %v72, i64 4
  %t64 = call ptr @"??0No@@QEAA@XZ"(ptr %t63)
  %t65 = getelementptr inbounds i8, ptr %t63, i64 4
  %t66 = call ptr @"??0No@@QEAA@XZ"(ptr %t65)
  %t67 = getelementptr inbounds i8, ptr %v72, i64 12
  %t68 = call ptr @"??0L@@QEAA@XZ"(ptr %t67)
  %t69 = call ptr @"??$mv@UH3@@@@YA$$QEAUH3@@AEAU0@@Z"(ptr %v72)
  %t70 = call ptr @"??0H3@@QEAA@AEBU0@@Z"(ptr %v73, ptr %t69)
  %t71 = load i32, ptr @"?log@@3HA", align 4
  %t72 = mul nsw i32 %t71, 3
  %t73 = getelementptr inbounds i8, ptr %v73, i64 12
  %t74 = load i32, ptr %t73, align 4
  %t75 = add nsw i32 %t72, %t74
  store i32 %t75, ptr @"?log@@3HA", align 4
  %t76 = call ptr @"??$mv@UH3@@@@YA$$QEAUH3@@AEAU0@@Z"(ptr %v72)
  %t77 = call ptr @"??4H3@@QEAAAEAU0@AEBU0@@Z"(ptr %v73, ptr %t76)
  %t78 = load i32, ptr @"?log@@3HA", align 4
  %t79 = mul nsw i32 %t78, 3
  %t80 = getelementptr inbounds i8, ptr %v73, i64 12
  %t81 = load i32, ptr %t80, align 4
  %t82 = add nsw i32 %t79, %t81
  %t83 = load i32, ptr %v73, align 4
  %t84 = add nsw i32 %t82, %t83
  store i32 %t84, ptr @"?log@@3HA", align 4
  %t85 = call ptr @"??0No@@QEAA@XZ"(ptr %v74)
  %t86 = getelementptr inbounds i8, ptr %v74, i64 4
  %t87 = call ptr @"??0L@@QEAA@XZ"(ptr %t86)
  %t88 = getelementptr inbounds i8, ptr %v74, i64 8
  %t89 = call ptr @"??0L@@QEAA@XZ"(ptr %t88)
  %t90 = call ptr @"??$mv@UH4@@@@YA$$QEAUH4@@AEAU0@@Z"(ptr %v74)
  %t91 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %v75, ptr %t90)
  %t92 = getelementptr inbounds i8, ptr %v75, i64 4
  %t93 = getelementptr inbounds i8, ptr %t90, i64 4
  %t94 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %t92, ptr %t93)
  %t95 = getelementptr inbounds i8, ptr %v75, i64 8
  %t96 = getelementptr inbounds i8, ptr %t90, i64 8
  %t97 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %t95, ptr %t96)
  %t98 = load i32, ptr @"?log@@3HA", align 4
  %t99 = mul nsw i32 %t98, 3
  %t100 = getelementptr inbounds i8, ptr %v75, i64 8
  %t101 = load i32, ptr %t100, align 4
  %t102 = add nsw i32 %t99, %t101
  %t103 = getelementptr inbounds i8, ptr %v75, i64 4
  %t104 = load i32, ptr %t103, align 4
  %t105 = add nsw i32 %t102, %t104
  store i32 %t105, ptr @"?log@@3HA", align 4
  %t106 = call ptr @"??$mv@UH4@@@@YA$$QEAUH4@@AEAU0@@Z"(ptr %v74)
  %t107 = call ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %v75, ptr %t106)
  %t108 = getelementptr inbounds i8, ptr %v75, i64 4
  %t109 = getelementptr inbounds i8, ptr %t106, i64 4
  %t110 = call ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %t108, ptr %t109)
  %t111 = getelementptr inbounds i8, ptr %v75, i64 8
  %t112 = getelementptr inbounds i8, ptr %t106, i64 8
  %t113 = call ptr @"??4L@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t111, ptr %t112)
  %t114 = load i32, ptr @"?log@@3HA", align 4
  %t115 = mul nsw i32 %t114, 3
  %t116 = getelementptr inbounds i8, ptr %v75, i64 8
  %t117 = load i32, ptr %t116, align 4
  %t118 = add nsw i32 %t115, %t117
  %t119 = getelementptr inbounds i8, ptr %v75, i64 4
  %t120 = load i32, ptr %t119, align 4
  %t121 = add nsw i32 %t118, %t120
  store i32 %t121, ptr @"?log@@3HA", align 4
  %t122 = call ptr @"??0L@@QEAA@XZ"(ptr %v76)
  %t123 = getelementptr inbounds i8, ptr %v76, i64 8
  store ptr @"?log@@3HA", ptr %t123, align 8
  %t124 = call ptr @"??$mv@UH6@@@@YA$$QEAUH6@@AEAU0@@Z"(ptr %v76)
  %t125 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %v77, ptr %t124)
  %t126 = getelementptr inbounds i8, ptr %v77, i64 8
  %t127 = getelementptr inbounds i8, ptr %t124, i64 8
  %t128 = load ptr, ptr %t127, align 8
  store ptr %t128, ptr %t126, align 8
  %t129 = load i32, ptr @"?log@@3HA", align 4
  %t130 = mul nsw i32 %t129, 3
  %t131 = load i32, ptr %v77, align 4
  %t132 = add nsw i32 %t130, %t131
  store i32 %t132, ptr @"?log@@3HA", align 4
  %t133 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t133
}

define dso_local i32 @"?own_copies@@YAHXZ"() {
L0:
  %v180 = alloca [8 x i8], align 4
  %v181 = alloca [8 x i8], align 4
  %v182 = alloca [24 x i8], align 4
  %v183 = alloca [24 x i8], align 4
  call void @"??$go@UA@@@@YAXXZ"()
  call void @"??$go@UB@@@@YAXXZ"()
  call void @"??$go@UR@@@@YAXXZ"()
  call void @"??$go@UU@@@@YAXXZ"()
  call void @"??$go@U?$Q@UNo@@@@@@YAXXZ"()
  call void @"??$go@U?$Q@H@@@@YAXXZ"()
  %t0 = call ptr @"??0K@@QEAA@XZ"(ptr %v180)
  %t1 = call ptr @"??0K@@QEAA@XZ"(ptr %v181)
  %t2 = call ptr @"??$mv@UK@@@@YA$$QEAUK@@AEAU0@@Z"(ptr %v180)
  %t3 = call ptr @"??4K@@QEAAAEAU0@AEBU0@@Z"(ptr %v181, ptr %t2)
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = getelementptr inbounds i8, ptr %v181, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr @"?log@@3HA", align 4
  %t9 = call ptr @"??0A@@QEAA@XZ"(ptr %v182)
  %t10 = getelementptr inbounds i8, ptr %v182, i64 8
  %t11 = call ptr @"??0B@@QEAA@XZ"(ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %v182, i64 16
  %t13 = call ptr @"??0?$Q@UNo@@@@QEAA@XZ"(ptr %t12)
  %t14 = call ptr @"??$mv@UHolds@@@@YA$$QEAUHolds@@AEAU0@@Z"(ptr %v182)
  %t15 = call ptr @"??0Holds@@QEAA@$$QEAU0@@Z"(ptr %v183, ptr %t14)
  %t16 = load i32, ptr @"?log@@3HA", align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = getelementptr inbounds i8, ptr %v183, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr @"?log@@3HA", align 4
  %t21 = load i32, ptr @"?log@@3HA", align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = getelementptr inbounds i8, ptr %v183, i64 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t22, %t25
  store i32 %t26, ptr @"?log@@3HA", align 4
  %t27 = load i32, ptr @"?log@@3HA", align 4
  %t28 = mul nsw i32 %t27, 3
  %t29 = getelementptr inbounds i8, ptr %v183, i64 16
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t28, %t31
  store i32 %t32, ptr @"?log@@3HA", align 4
  %t33 = call ptr @"??$mv@UHolds@@@@YA$$QEAUHolds@@AEAU0@@Z"(ptr %v183)
  %t34 = call ptr @"??4Holds@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v182, ptr %t33)
  %t35 = load i32, ptr @"?log@@3HA", align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = getelementptr inbounds i8, ptr %v182, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  store i32 %t39, ptr @"?log@@3HA", align 4
  %t40 = load i32, ptr @"?log@@3HA", align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = getelementptr inbounds i8, ptr %v182, i64 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t41, %t44
  store i32 %t45, ptr @"?log@@3HA", align 4
  %t46 = load i32, ptr @"?log@@3HA", align 4
  %t47 = mul nsw i32 %t46, 3
  %t48 = getelementptr inbounds i8, ptr %v182, i64 16
  %t49 = getelementptr inbounds i8, ptr %t48, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t47, %t50
  store i32 %t51, ptr @"?log@@3HA", align 4
  %t52 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t52
}

define dso_local void @"?take@nonconst@@YAXUC1@1@@Z"(ptr %a0) {
L0:
  %v233 = alloca ptr, align 8
  store ptr %a0, ptr %v233, align 8
  %t0 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load ptr, ptr %v233, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@nonconst@@3HA", align 4
  ret void
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v240 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v240, align 8
  %t0 = load ptr, ptr %v240, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v244 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v244, align 8
  %t0 = load ptr, ptr %v244, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?copies_of_nonconst@nonconst@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v236 = alloca [4 x i8], align 4
  %v237 = alloca [4 x i8], align 4
  %v238 = alloca [4 x i8], align 4
  %v239 = alloca [4 x i8], align 4
  %v241 = alloca [4 x i8], align 4
  %v242 = alloca [4 x i8], align 4
  %v243 = alloca [4 x i8], align 4
  %v245 = alloca [8 x i8], align 4
  %v246 = alloca [8 x i8], align 4
  %v247 = alloca [8 x i8], align 4
  %v248 = alloca [8 x i8], align 4
  %v249 = alloca [4 x i8], align 4
  %v250 = alloca [4 x i8], align 4
  %v251 = alloca [4 x i8], align 4
  %v252 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call ptr @"??$?0H@C1@nonconst@@QEAA@$$QEAH@Z"(ptr %v236, ptr %m0)
  %t1 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v237, ptr %v236)
  %t2 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v238, ptr %v236)
  %t3 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %m1, ptr %v236)
  call void @"?take@nonconst@@YAXUC1@1@@Z"(ptr %m1)
  %t4 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v239, ptr %v236)
  store i32 1, ptr %m2, align 4
  %t5 = call ptr @"??$?0H@Mem@nonconst@@QEAA@$$QEAH@Z"(ptr %v241, ptr %m2)
  %t6 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v242, ptr %v241)
  %t7 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v243, ptr %v241)
  store i32 1, ptr %m3, align 4
  %t8 = call ptr @"??$?0H@Arr@nonconst@@QEAA@$$QEAH@Z"(ptr %v245, ptr %m3)
  %t9 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v246, ptr %v245)
  %t10 = getelementptr inbounds i8, ptr %v246, i64 4
  %t11 = getelementptr inbounds i8, ptr %v245, i64 4
  %t12 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %t10, ptr %t11)
  %t13 = call ptr @"??0Un@nonconst@@QEAA@XZ"(ptr %v247)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v248, ptr align 4 %v247, i64 4, i1 false)
  %t14 = getelementptr inbounds i8, ptr %v248, i64 4
  %t15 = getelementptr inbounds i8, ptr %v247, i64 4
  %t16 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %t14, ptr %t15)
  store i32 1, ptr %m4, align 4
  %t17 = call ptr @"??$?0H@C1@nonconst@@QEAA@$$QEAH@Z"(ptr %v249, ptr %m4)
  %t18 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v250, ptr %v249)
  %t19 = call ptr @"??0Con@nonconst@@QEAA@XZ"(ptr %v251)
  %t20 = call ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %v252, ptr %v251)
  %t21 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t22 = mul nsw i32 %t21, 7
  %t23 = load i32, ptr %v237, align 4
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr @"?seen@nonconst@@3HA", align 4
  %t25 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t26 = mul nsw i32 %t25, 7
  %t27 = load i32, ptr %v238, align 4
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr @"?seen@nonconst@@3HA", align 4
  %t29 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t30 = mul nsw i32 %t29, 7
  %t31 = call i32 @"lambda.1"(ptr %v239)
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr @"?seen@nonconst@@3HA", align 4
  %t33 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t34 = mul nsw i32 %t33, 7
  %t35 = load i32, ptr %v242, align 4
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr @"?seen@nonconst@@3HA", align 4
  %t37 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t38 = mul nsw i32 %t37, 7
  %t39 = call i32 @"lambda.2"(ptr %v243)
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr @"?seen@nonconst@@3HA", align 4
  %t41 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr %v246, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t42, %t46
  store i32 %t47, ptr @"?seen@nonconst@@3HA", align 4
  %t48 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t49 = mul nsw i32 %t48, 7
  %t50 = getelementptr inbounds i8, ptr %v248, i64 4
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t49, %t51
  store i32 %t52, ptr @"?seen@nonconst@@3HA", align 4
  %t53 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t54 = mul nsw i32 %t53, 7
  %t55 = load i32, ptr %v250, align 4
  %t56 = add nsw i32 %t54, %t55
  store i32 %t56, ptr @"?seen@nonconst@@3HA", align 4
  %t57 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  %t58 = mul nsw i32 %t57, 7
  %t59 = load i32, ptr %v252, align 4
  %t60 = add nsw i32 %t58, %t59
  store i32 %t60, ptr @"?seen@nonconst@@3HA", align 4
  %t61 = load i32, ptr @"?seen@nonconst@@3HA", align 4
  ret i32 %t61
}

define dso_local i32 @"?hidden_move@@YAHXZ"() {
L0:
  %v267 = alloca [8 x i8], align 4
  %v268 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Hidden@@QEAA@XZ"(ptr %v267)
  %t1 = call ptr @"??$mv@UHidden@@@@YA$$QEAUHidden@@AEAU0@@Z"(ptr %v267)
  %t2 = call ptr @"??0Hidden@@QEAA@AEBU0@@Z"(ptr %v268, ptr %t1)
  %t3 = call ptr @"??$mv@UHidden@@@@YA$$QEAUHidden@@AEAU0@@Z"(ptr %v268)
  %t4 = call ptr @"??4Hidden@@QEAAAEAU0@AEBU0@@Z"(ptr %v267, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v267, i64 4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v296 = alloca ptr, align 8
  %v297 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v296, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v297, align 8
  %t0 = load ptr, ptr %v297, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v296, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?closures@@YAHXZ"() {
L0:
  %v296 = alloca [4 x i8], align 4
  %v297 = alloca [4 x i8], align 4
  %v298 = alloca [8 x i8], align 4
  %v299 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0No@@QEAA@XZ"(ptr %v296)
  %t1 = call ptr @"??0L@@QEAA@XZ"(ptr %v297)
  %t2 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %v298, ptr %v296)
  %t3 = getelementptr inbounds i8, ptr %v298, i64 4
  %t4 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v297)
  %t5 = call ptr @"??$mv@V<lambda_1>@?1??closures@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??closures@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %v298)
  %t6 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %v299, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %v299, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = call i32 @"lambda.3"(ptr %v299)
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?implicit_ones@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?own_copies@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 17
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?copies_of_nonconst@nonconst@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?hidden_move@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?closures@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0H3@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??0H3@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4H3@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??4H3@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holds@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = getelementptr inbounds i8, ptr %other, i64 16
  %t6 = call ptr @"??0?$Q@UNo@@@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  ret ptr %this
}

$"??0Holds@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Holds@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  %t2 = getelementptr inbounds i8, ptr %other, i64 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = getelementptr inbounds i8, ptr %other, i64 16
  %t6 = call ptr @"??4?$Q@UNo@@@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  ret ptr %this
}

$"??4Holds@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0No@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0No@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH1@@@@YA$$QEAUH1@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UH1@@@@YA$$QEAUH1@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0No@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0L@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4No@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4No@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4L@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4L@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH2@@@@YA$$QEAUH2@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UH2@@@@YA$$QEAUH2@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?3??implicit_ones@@YAHXZ@@@YA$$QEAV<lambda_1>@?3??implicit_ones@@YAHXZ@AEAV0?3??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?3??implicit_ones@@YAHXZ@@@YA$$QEAV<lambda_1>@?3??implicit_ones@@YAHXZ@AEAV0?3??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH3@@@@YA$$QEAUH3@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UH3@@@@YA$$QEAUH3@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH4@@@@YA$$QEAUH4@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UH4@@@@YA$$QEAUH4@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0L@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4L@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 7
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4L@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UH6@@@@YA$$QEAUH6@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UH6@@@@YA$$QEAUH6@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$go@UA@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [8 x i8], align 4
  %v172 = alloca [8 x i8], align 4
  %v173 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v171)
  %t2 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v172, ptr %t1)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = getelementptr inbounds i8, ptr %v172, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?log@@3HA", align 4
  %t8 = call ptr @"??0A@@QEAA@XZ"(ptr %v173)
  %t9 = call ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %v172)
  %t10 = call ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %v173, ptr %t9)
  %t11 = load i32, ptr @"?log@@3HA", align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = getelementptr inbounds i8, ptr %v173, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr @"?log@@3HA", align 4
  ret void
}

$"??$go@UA@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@UB@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [8 x i8], align 4
  %v172 = alloca [8 x i8], align 4
  %v173 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@UB@@@@YA$$QEAUB@@AEAU0@@Z"(ptr %v171)
  %t2 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v172, ptr %t1)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = getelementptr inbounds i8, ptr %v172, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?log@@3HA", align 4
  %t8 = call ptr @"??0B@@QEAA@XZ"(ptr %v173)
  %t9 = call ptr @"??$mv@UB@@@@YA$$QEAUB@@AEAU0@@Z"(ptr %v172)
  %t10 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v173, ptr %t9)
  %t11 = load i32, ptr @"?log@@3HA", align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = getelementptr inbounds i8, ptr %v173, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr @"?log@@3HA", align 4
  ret void
}

$"??$go@UB@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@UR@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [16 x i8], align 8
  %v172 = alloca [16 x i8], align 8
  %v173 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0R@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@UR@@@@YA$$QEAUR@@AEAU0@@Z"(ptr %v171)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v172, ptr align 8 %t1, i64 12, i1 false)
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v172, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?log@@3HA", align 4
  %t7 = call ptr @"??0R@@QEAA@XZ"(ptr %v173)
  %t8 = call ptr @"??$mv@UR@@@@YA$$QEAUR@@AEAU0@@Z"(ptr %v172)
  %t9 = call ptr @"??4R@@QEAAAEAU0@AEBU0@@Z"(ptr %v173, ptr %t8)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = getelementptr inbounds i8, ptr %v173, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr @"?log@@3HA", align 4
  ret void
}

$"??$go@UR@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@UU@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [4 x i8], align 4
  %v172 = alloca [4 x i8], align 4
  %v173 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0U@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@UU@@@@YA$$QEAUU@@AEAU0@@Z"(ptr %v171)
  %t2 = call ptr @"??0U@@QEAA@AEBU0@@Z"(ptr %v172, ptr %t1)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load i32, ptr %v172, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr @"?log@@3HA", align 4
  %t7 = call ptr @"??0U@@QEAA@XZ"(ptr %v173)
  %t8 = call ptr @"??$mv@UU@@@@YA$$QEAUU@@AEAU0@@Z"(ptr %v172)
  %t9 = call ptr @"??4U@@QEAAAEAU0@AEBU0@@Z"(ptr %v173, ptr %t8)
  %t10 = load i32, ptr @"?log@@3HA", align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = load i32, ptr %v173, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr @"?log@@3HA", align 4
  call void @"??1U@@QEAA@XZ"(ptr %v173)
  call void @"??1U@@QEAA@XZ"(ptr %v172)
  call void @"??1U@@QEAA@XZ"(ptr %v171)
  ret void
}

$"??$go@UU@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@U?$Q@UNo@@@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [8 x i8], align 4
  %v172 = alloca [8 x i8], align 4
  %v173 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Q@UNo@@@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@U?$Q@UNo@@@@@@YA$$QEAU?$Q@UNo@@@@AEAU0@@Z"(ptr %v171)
  %t2 = call ptr @"??0?$Q@UNo@@@@QEAA@AEBU0@@Z"(ptr %v172, ptr %t1)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = getelementptr inbounds i8, ptr %v172, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?log@@3HA", align 4
  %t8 = call ptr @"??0?$Q@UNo@@@@QEAA@XZ"(ptr %v173)
  %t9 = call ptr @"??$mv@U?$Q@UNo@@@@@@YA$$QEAU?$Q@UNo@@@@AEAU0@@Z"(ptr %v172)
  %t10 = call ptr @"??4?$Q@UNo@@@@QEAAAEAU0@AEBU0@@Z"(ptr %v173, ptr %t9)
  %t11 = load i32, ptr @"?log@@3HA", align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = getelementptr inbounds i8, ptr %v173, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr @"?log@@3HA", align 4
  ret void
}

$"??$go@U?$Q@UNo@@@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@U?$Q@H@@@@YAXXZ"() comdat {
L0:
  %v171 = alloca [8 x i8], align 4
  %v172 = alloca [8 x i8], align 4
  %v173 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$Q@H@@QEAA@XZ"(ptr %v171)
  %t1 = call ptr @"??$mv@U?$Q@H@@@@YA$$QEAU?$Q@H@@AEAU0@@Z"(ptr %v171)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v172, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v172, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr @"?log@@3HA", align 4
  %t7 = call ptr @"??0?$Q@H@@QEAA@XZ"(ptr %v173)
  %t8 = call ptr @"??$mv@U?$Q@H@@@@YA$$QEAU?$Q@H@@AEAU0@@Z"(ptr %v172)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v173, ptr align 4 %t8, i64 8, i1 false)
  %t9 = load i32, ptr @"?log@@3HA", align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = getelementptr inbounds i8, ptr %v173, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr @"?log@@3HA", align 4
  ret void
}

$"??$go@U?$Q@H@@@@YAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 8, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UK@@@@YA$$QEAUK@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UK@@@@YA$$QEAUK@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4K@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  %t0 = load ptr, ptr %v121, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4K@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0No@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0No@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 6, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@UNo@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0No@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Q@UNo@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UHolds@@@@YA$$QEAUHolds@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UHolds@@@@YA$$QEAUHolds@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@C1@nonconst@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v195 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v195, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@C1@nonconst@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@nonconst@@QEAA@AEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v190 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v190, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v190, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C0@nonconst@@QEAA@AEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Mem@nonconst@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v202 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v202, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 200, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@Mem@nonconst@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Arr@nonconst@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v209 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v209, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store i32 300, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0H@Arr@nonconst@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Un@nonconst@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Un@nonconst@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Con@nonconst@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Con@nonconst@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Hidden@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0No@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Hidden@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UHidden@@@@YA$$QEAUHidden@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UHidden@@@@YA$$QEAUHidden@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Hidden@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v258 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v258, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0No@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v258, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 10
  store i32 %t7, ptr %t3, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Hidden@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Hidden@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v260 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v260, align 8
  %t0 = load ptr, ptr %v260, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4Hidden@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@V<lambda_1>@?1??closures@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??closures@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@V<lambda_1>@?1??closures@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??closures@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v83, align 8
  %t3 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v83, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v95, align 8
  %t2 = call ptr @"??0No@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@UNo@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v160, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0No@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load ptr, ptr %v160, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 10
  store i32 %t7, ptr %t3, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Q@UNo@@@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4A@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4A@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4B@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Q@UNo@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v164, align 8
  %t0 = load ptr, ptr %v164, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4?$Q@UNo@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UA@@@@YA$$QEAUA@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UB@@@@YA$$QEAUB@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UB@@@@YA$$QEAUB@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?log@@3HA", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UR@@@@YA$$QEAUR@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UR@@@@YA$$QEAUR@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4R@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v112, align 8
  %t0 = load ptr, ptr %v112, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 %t3, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4R@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UU@@@@YA$$QEAUU@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@UU@@@@YA$$QEAUU@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0U@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v131, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v131, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0U@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4U@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v136 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v136, align 8
  %t0 = load ptr, ptr %v136, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4U@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@U?$Q@UNo@@@@@@YA$$QEAU?$Q@UNo@@@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@U?$Q@UNo@@@@@@YA$$QEAU?$Q@UNo@@@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Q@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Q@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@U?$Q@H@@@@YA$$QEAU?$Q@H@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  ret ptr %t0
}

$"??$mv@U?$Q@H@@@@YA$$QEAU?$Q@H@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C0@nonconst@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@nonconst@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

