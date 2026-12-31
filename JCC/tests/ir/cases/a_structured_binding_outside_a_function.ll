target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?$S1@@3PAHA", ptr align 4 @"?g@@3PAHA", i64 12, i1 false)
  ret void
}

@"?$S1@@3PAHA" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?$S2@@3PAHA", ptr align 4 @"?g@@3PAHA", i64 12, i1 false)
  ret void
}

@"?$S2@@3PAHA" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?$S3@@3QBHB", ptr align 4 @"?g@@3PAHA", i64 12, i1 false)
  ret void
}

@"?$S3@@3QBHB" = internal global [12 x i8] zeroinitializer, align 4

@"?$S4@@3AEAY02HEA" = dso_local constant ptr @"?g@@3PAHA", align 8

@"?s@@3US@@A" = dso_local global [8 x i8] c"\02\00\00\00\05\00\00\00", align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?$S5@@3US@@A", ptr align 4 @"?s@@3US@@A", i64 8, i1 false)
  ret void
}

@"?$S5@@3US@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?$S6@@3AEAUS@@EA" = dso_local constant ptr @"?s@@3US@@A", align 8

define internal void @"global.init.4"() {
L0:
  %t0 = call i64 @"?make@N@@YA?AUT@1@XZ"()
  store i64 %t0, ptr @"?$S7@N@@3UT@1@A", align 4
  ret void
}

@"?$S7@N@@3UT@1@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call i64 @"?make@N@@YA?AUT@1@XZ"()
  store i64 %t0, ptr @"?$RT1@$S8@@3AEBUT@N@@EB", align 4
  store ptr @"?$RT1@$S8@@3AEBUT@N@@EB", ptr @"?$S8@@3AEBUT@N@@EB", align 8
  ret void
}

@"?$RT1@$S8@@3AEBUT@N@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?$S8@@3AEBUT@N@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 @"?$S9@@3PAHA", ptr align 4 @"?g@@3PAHA", i64 12, i1 false)
  ret void
}

@"?$S9@@3PAHA" = internal global [12 x i8] zeroinitializer, align 4

@"?$S10@@3UValues@@A" = dso_local global [8 x i8] c"\07\00\00\00\08\00\00\00", align 4

define internal void @"global.init.7"() {
L0:
  %t0 = call i32 @"??$get@$0A@@Values@@QEAAHXZ"(ptr @"?$S10@@3UValues@@A")
  store i32 %t0, ptr @"?$RT1@va@@3$$QEAHEA", align 4
  store ptr @"?$RT1@va@@3$$QEAHEA", ptr @"?va@@3$$QEAHEA", align 8
  ret void
}

@"?va@@3$$QEAHEA" = dso_local global ptr null, align 8

@"?$RT1@va@@3$$QEAHEA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.8"() {
L0:
  %t0 = call i32 @"??$get@$00@Values@@QEAAHXZ"(ptr @"?$S10@@3UValues@@A")
  store i32 %t0, ptr @"?$RT1@vb@@3$$QEAHEA", align 4
  store ptr @"?$RT1@vb@@3$$QEAHEA", ptr @"?vb@@3$$QEAHEA", align 8
  ret void
}

@"?vb@@3$$QEAHEA" = dso_local global ptr null, align 8

@"?$RT1@vb@@3$$QEAHEA" = internal global [4 x i8] zeroinitializer, align 4

@"?refs@@3URefs@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"?$S11@@3AEAURefs@@EA" = dso_local constant ptr @"?refs@@3URefs@@A", align 8

define internal void @"global.init.9"() {
L0:
  %t0 = load ptr, ptr @"?$S11@@3AEAURefs@@EA", align 8
  %t1 = call ptr @"??$get@$0A@@Refs@@QEAAAEAHXZ"(ptr %t0)
  store ptr %t1, ptr @"?rx@@3AEAHEA", align 8
  ret void
}

@"?rx@@3AEAHEA" = dso_local global ptr null, align 8

define internal void @"global.init.10"() {
L0:
  %t0 = load ptr, ptr @"?$S11@@3AEAURefs@@EA", align 8
  %t1 = call ptr @"??$get@$00@Refs@@QEAAAEAHXZ"(ptr %t0)
  store ptr %t1, ptr @"?ry@@3AEAHEA", align 8
  ret void
}

@"?ry@@3AEAHEA" = dso_local global ptr null, align 8

define internal void @"global.init.11"() {
L0:
  %t0 = load ptr, ptr @"?rx@@3AEAHEA", align 8
  store ptr %t0, ptr @"?bound_to_a_name@@3AEAHEA", align 8
  ret void
}

@"?bound_to_a_name@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i64 @"?make@N@@YA?AUT@1@XZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local i32 @"?sum@N@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?$S7@N@@3UT@1@A", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?$S7@N@@3UT@1@A", align 4
  %t2 = load i32, ptr @"?$S7@N@@3UT@1@A", align 4
  %t3 = getelementptr inbounds i8, ptr @"?$S7@N@@3UT@1@A", i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i64 @"?make_counted@@YA?AUCounted@@XZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr @"static.104.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.104.0", align 4
  %t2 = load i32, ptr @"static.104.0", align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i32 @"?kept@@YAHH@Z"(i32 %a0) {
L0:
  %v105 = alloca i32, align 4
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  store i32 %a0, ptr %v105, align 4
  %t0 = load atomic i32, ptr @"static.107.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.107.1.guard")
  %t4 = load atomic i32, ptr @"static.107.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v107 = getelementptr inbounds i8, ptr @"static.107.1", i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v107, ptr align 4 @"?g@@3PAHA", i64 12, i1 false)
  call void @_Init_thread_footer(ptr @"static.107.1.guard")
  br label %L3
L3:
  store ptr @"static.107.1", ptr %v108, align 8
  %t6 = getelementptr inbounds i8, ptr @"static.107.1", i64 4
  store ptr %t6, ptr %v109, align 8
  %t7 = getelementptr inbounds i8, ptr @"static.107.1", i64 8
  store ptr %t7, ptr %v110, align 8
  %t8 = load atomic i32, ptr @"static.111.2.guard" unordered, align 4
  %t9 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp sgt i32 %t8, %t10
  br i1 %t11, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.111.2.guard")
  %t12 = load atomic i32, ptr @"static.111.2.guard" unordered, align 4
  %t13 = icmp eq i32 %t12, -1
  br i1 %t13, label %L5, label %L6
L5:
  %v111 = getelementptr inbounds i8, ptr @"static.111.2", i64 0
  %t14 = call i64 @"?make_counted@@YA?AUCounted@@XZ"()
  store i64 %t14, ptr %v111, align 4
  call void @_Init_thread_footer(ptr @"static.111.2.guard")
  br label %L6
L6:
  store ptr @"static.111.2", ptr %v112, align 8
  %t15 = getelementptr inbounds i8, ptr @"static.111.2", i64 4
  store ptr %t15, ptr %v113, align 8
  %t16 = load atomic i32, ptr @"static.114.3.guard" unordered, align 4
  %t17 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp sgt i32 %t16, %t18
  br i1 %t19, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.114.3.guard")
  %t20 = load atomic i32, ptr @"static.114.3.guard" unordered, align 4
  %t21 = icmp eq i32 %t20, -1
  br i1 %t21, label %L8, label %L9
L8:
  %v114 = getelementptr inbounds i8, ptr @"static.114.3", i64 0
  store ptr @"?g@@3PAHA", ptr %v114, align 8
  call void @_Init_thread_footer(ptr @"static.114.3.guard")
  br label %L9
L9:
  %t22 = load ptr, ptr @"static.114.3", align 8
  store ptr %t22, ptr %v115, align 8
  %t23 = load ptr, ptr @"static.114.3", align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  store ptr %t24, ptr %v116, align 8
  %t25 = load ptr, ptr @"static.114.3", align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  store ptr %t26, ptr %v117, align 8
  %t27 = load i32, ptr %v105, align 4
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %L10, label %L11
L10:
  %t29 = load i32, ptr %v105, align 4
  %t30 = load ptr, ptr %v108, align 8
  store i32 %t29, ptr %t30, align 4
  %t31 = load i32, ptr %v105, align 4
  %t32 = load ptr, ptr %v112, align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t33, %t31
  store i32 %t34, ptr %t32, align 4
  %t35 = load i32, ptr %v105, align 4
  %t36 = load ptr, ptr %v115, align 8
  store i32 %t35, ptr %t36, align 4
  br label %L11
L11:
  %t37 = load ptr, ptr %v108, align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = load ptr, ptr %v109, align 8
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t38, %t40
  %t42 = load ptr, ptr %v110, align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = load ptr, ptr %v112, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  %t48 = load ptr, ptr %v113, align 8
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  %t51 = load ptr, ptr %v115, align 8
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t50, %t52
  ret i32 %t53
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  store i32 0, ptr %v119, align 4
  store i32 40, ptr @"?$S1@@3PAHA", align 4
  store i32 50, ptr @"?$S2@@3PAHA", align 4
  %t0 = load ptr, ptr @"?$S4@@3AEAY02HEA", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 20, ptr %t1, align 4
  %t2 = trunc i32 1 to i8
  %t3 = load i8, ptr @"?$S5@@3US@@A", align 1
  %t4 = and i8 %t3, -8
  %t5 = and i8 %t2, 7
  %t6 = shl i8 %t5, 0
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr @"?$S5@@3US@@A", align 1
  %t8 = load ptr, ptr @"?$S6@@3AEAUS@@EA", align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 9, ptr %t9, align 4
  %t10 = load i32, ptr @"?$S1@@3PAHA", align 4
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  %t16 = getelementptr inbounds i8, ptr @"?$S1@@3PAHA", i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr @"?$S2@@3PAHA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = getelementptr inbounds i8, ptr @"?$S2@@3PAHA", i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr @"?$S3@@3QBHB", align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = getelementptr inbounds i8, ptr @"?$S3@@3QBHB", i64 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v119, align 4
  %t29 = load i32, ptr %v119, align 4
  %t30 = mul nsw i32 %t29, 100
  %t31 = load ptr, ptr @"?$S4@@3AEAY02HEA", align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t33, %t37
  %t39 = load ptr, ptr @"?$S4@@3AEAY02HEA", align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t38, %t41
  store i32 %t42, ptr %v119, align 4
  %t43 = load i32, ptr %v119, align 4
  %t44 = mul nsw i32 %t43, 100
  %t45 = load i8, ptr @"?$S5@@3US@@A", align 1
  %t46 = trunc i8 %t45 to i3
  %t47 = sext i3 %t46 to i32
  %t48 = add nsw i32 %t44, %t47
  %t49 = getelementptr inbounds i8, ptr @"?$S5@@3US@@A", i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t48, %t50
  %t52 = load ptr, ptr @"?$S6@@3AEAUS@@EA", align 8
  %t53 = load i8, ptr %t52, align 1
  %t54 = trunc i8 %t53 to i3
  %t55 = sext i3 %t54 to i32
  %t56 = add nsw i32 %t51, %t55
  %t57 = load ptr, ptr @"?$S6@@3AEAUS@@EA", align 8
  %t58 = getelementptr inbounds i8, ptr %t57, i64 4
  %t59 = load i32, ptr %t58, align 4
  %t60 = add nsw i32 %t56, %t59
  %t61 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t60, %t62
  %t64 = load i8, ptr @"?s@@3US@@A", align 1
  %t65 = trunc i8 %t64 to i3
  %t66 = sext i3 %t65 to i32
  %t67 = add nsw i32 %t63, %t66
  store i32 %t67, ptr %v119, align 4
  %t68 = load i32, ptr %v119, align 4
  %t69 = mul nsw i32 %t68, 100
  %t70 = call i32 @"?sum@N@@YAHXZ"()
  %t71 = add nsw i32 %t69, %t70
  %t72 = getelementptr inbounds i8, ptr @"?$S7@N@@3UT@1@A", i64 4
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  %t75 = load ptr, ptr @"?$S8@@3AEBUT@N@@EB", align 8
  %t76 = load i32, ptr %t75, align 4
  %t77 = add nsw i32 %t74, %t76
  %t78 = load ptr, ptr @"?$S8@@3AEBUT@N@@EB", align 8
  %t79 = getelementptr inbounds i8, ptr %t78, i64 4
  %t80 = load i32, ptr %t79, align 4
  %t81 = add nsw i32 %t77, %t80
  %t82 = load i32, ptr @"?$S9@@3PAHA", align 4
  %t83 = add nsw i32 %t81, %t82
  %t84 = getelementptr inbounds i8, ptr @"?$S9@@3PAHA", i64 4
  %t85 = load i32, ptr %t84, align 4
  %t86 = add nsw i32 %t83, %t85
  %t87 = getelementptr inbounds i8, ptr @"?$S9@@3PAHA", i64 8
  %t88 = load i32, ptr %t87, align 4
  %t89 = add nsw i32 %t86, %t88
  store i32 %t89, ptr %v119, align 4
  %t90 = load ptr, ptr @"?va@@3$$QEAHEA", align 8
  %t91 = load i32, ptr %t90, align 4
  %t92 = add nsw i32 %t91, 10
  store i32 %t92, ptr %t90, align 4
  %t93 = load ptr, ptr @"?ry@@3AEAHEA", align 8
  store i32 30, ptr %t93, align 4
  %t94 = load ptr, ptr @"?bound_to_a_name@@3AEAHEA", align 8
  store i32 25, ptr %t94, align 4
  %t95 = load i32, ptr %v119, align 4
  %t96 = mul nsw i32 %t95, 100
  %t97 = load ptr, ptr @"?va@@3$$QEAHEA", align 8
  %t98 = load i32, ptr %t97, align 4
  %t99 = add nsw i32 %t96, %t98
  %t100 = load ptr, ptr @"?vb@@3$$QEAHEA", align 8
  %t101 = load i32, ptr %t100, align 4
  %t102 = add nsw i32 %t99, %t101
  %t103 = sext i32 0 to i64
  %t104 = mul i64 %t103, 4
  %t105 = getelementptr inbounds i8, ptr @"?refs@@3URefs@@A", i64 %t104
  %t106 = load i32, ptr %t105, align 4
  %t107 = add nsw i32 %t102, %t106
  %t108 = sext i32 1 to i64
  %t109 = mul i64 %t108, 4
  %t110 = getelementptr inbounds i8, ptr @"?refs@@3URefs@@A", i64 %t109
  %t111 = load i32, ptr %t110, align 4
  %t112 = add nsw i32 %t107, %t111
  %t113 = load ptr, ptr @"?rx@@3AEAHEA", align 8
  %t114 = load i32, ptr %t113, align 4
  %t115 = add nsw i32 %t112, %t114
  store i32 %t115, ptr %v119, align 4
  %t116 = call i32 @"?kept@@YAHH@Z"(i32 0)
  store i32 %t116, ptr %v120, align 4
  %t117 = call i32 @"?kept@@YAHH@Z"(i32 10)
  store i32 %t117, ptr %v121, align 4
  %t118 = load i32, ptr %v120, align 4
  %t119 = mul nsw i32 %t118, 10000
  %t120 = load i32, ptr %v121, align 4
  %t121 = mul nsw i32 %t120, 100
  %t122 = add nsw i32 %t119, %t121
  %t123 = call i32 @"?kept@@YAHH@Z"(i32 0)
  %t124 = add nsw i32 %t122, %t123
  %t125 = load i32, ptr %v119, align 4
  %t126 = add nsw i32 %t125, %t124
  store i32 %t126, ptr %v119, align 4
  %t127 = load i32, ptr %v119, align 4
  ret i32 %t127
}

define linkonce_odr dso_local i32 @"??$get@$0A@@Values@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"??$get@$0A@@Values@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@$00@Values@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

$"??$get@$00@Values@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@Refs@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$get@$0A@@Refs@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@Refs@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$get@$00@Refs@@QEAAAEAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.104.0" = internal global i32 0, align 4

@"static.107.1" = internal global [12 x i8] zeroinitializer, align 4

@"static.107.1.guard" = internal global i32 0, align 4

@"static.111.2" = internal global [8 x i8] zeroinitializer, align 4

@"static.111.2.guard" = internal global i32 0, align 4

@"static.114.3" = internal global ptr null, align 8

@"static.114.3.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

