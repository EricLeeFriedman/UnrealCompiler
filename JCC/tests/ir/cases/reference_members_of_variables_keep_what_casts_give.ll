target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3IA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g1@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g1@@3UR@@A", i32 1)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@g1@@3UR@@A", ptr @"?g1@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g1@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g1@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g2@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g2@@3UR@@A", i32 2)
  %t1 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"?$RT1@g2@@3UR@@A", ptr @"?g2@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g2@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g2@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g3@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g3@@3UR@@A", i32 3)
  %t1 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"?$RT1@g3@@3UR@@A", ptr @"?g3@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g3@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g3@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g4@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"?$RT1@g4@@3UR@@A", i32 5)
  %t1 = call i32 @atexit(ptr @"static.end.3")
  store ptr @"?$RT1@g4@@3UR@@A", ptr @"?g4@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g4@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g4@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g5@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"?$RT1@g5@@3UR@@A", i32 6)
  %t1 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"?$RT1@g5@@3UR@@A", ptr @"?g5@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g5@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g5@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g6@@3US@@A", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?g6@@3US@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g6@@3US@@A", i32 7)
  %t1 = call i32 @atexit(ptr @"static.end.5")
  store ptr @"?$RT1@g6@@3US@@A", ptr @"?g6@@3US@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g6@@3US@@A", i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g6@@3US@@A", i64 16
  %t4 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT2@g6@@3US@@A", i32 8)
  %t5 = call i32 @atexit(ptr @"static.end.6")
  store ptr @"?$RT2@g6@@3US@@A", ptr %t3, align 8
  ret void
}

@"?g6@@3US@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g7@@3US@@A", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?g7@@3US@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g7@@3US@@A", i32 9)
  %t1 = call i32 @atexit(ptr @"static.end.7")
  store ptr @"?$RT1@g7@@3US@@A", ptr @"?g7@@3US@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g7@@3US@@A", i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g7@@3US@@A", i64 16
  %t4 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"?$RT2@g7@@3US@@A", i32 10)
  %t5 = call i32 @atexit(ptr @"static.end.8")
  %t6 = getelementptr inbounds i8, ptr @"?$RT2@g7@@3US@@A", i64 4
  store ptr %t6, ptr %t3, align 8
  ret void
}

@"?g7@@3US@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g8@@3PAUR@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?g8@@3PAUR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g8@@3PAUR@@A", i32 11)
  %t1 = call i32 @atexit(ptr @"static.end.9")
  store ptr @"?$RT1@g8@@3PAUR@@A", ptr @"?g8@@3PAUR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g8@@3PAUR@@A", i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g8@@3PAUR@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT2@g8@@3PAUR@@A", i32 12)
  %t5 = call i32 @atexit(ptr @"static.end.10")
  store ptr @"?$RT2@g8@@3PAUR@@A", ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t6, align 4
  ret void
}

@"?g8@@3PAUR@@A" = dso_local global [32 x i8] zeroinitializer, align 16

define internal void @"global.init.8"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g9@@3UR@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT1@g9@@3UR@@A", i32 13)
  %t1 = call i32 @atexit(ptr @"static.end.11")
  store ptr @"?$RT1@g9@@3UR@@A", ptr @"?g9@@3UR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g9@@3UR@@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?g9@@3UR@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.9"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?$RT1@g10@@3AEBUR@@EB", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr @"?$RT2@g10@@3AEBUR@@EB", i32 14)
  %t1 = call i32 @atexit(ptr @"static.end.12")
  store ptr @"?$RT2@g10@@3AEBUR@@EB", ptr @"?$RT1@g10@@3AEBUR@@EB", align 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@g10@@3AEBUR@@EB", i64 8
  store i32 1, ptr %t2, align 4
  store ptr @"?$RT1@g10@@3AEBUR@@EB", ptr @"?g10@@3AEBUR@@EB", align 8
  ret void
}

@"?$RT1@g10@@3AEBUR@@EB" = internal global [16 x i8] zeroinitializer, align 8

@"?g10@@3AEBUR@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %v44 = alloca [13 x i32], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [16 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca [24 x i8], align 8
  %v49 = alloca [2 x [16 x i8]], align 8
  %v50 = alloca ptr, align 8
  %v58 = alloca [9 x i32], align 4
  %v59 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 52, i1 false)
  %t0 = load ptr, ptr @"?g1@@3UR@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v44, align 4
  %t2 = getelementptr inbounds i8, ptr %v44, i64 4
  %t3 = load ptr, ptr @"?g2@@3UR@@A", align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v44, i64 8
  %t6 = load ptr, ptr @"?g3@@3UR@@A", align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %v44, i64 12
  %t9 = load ptr, ptr @"?g4@@3UR@@A", align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %v44, i64 16
  %t12 = load ptr, ptr @"?g5@@3UR@@A", align 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t11, align 4
  %t14 = getelementptr inbounds i8, ptr %v44, i64 20
  %t15 = load ptr, ptr @"?g6@@3US@@A", align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  %t17 = getelementptr inbounds i8, ptr %v44, i64 24
  %t18 = getelementptr inbounds i8, ptr @"?g6@@3US@@A", i64 16
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t17, align 4
  %t21 = getelementptr inbounds i8, ptr %v44, i64 28
  %t22 = load ptr, ptr @"?g7@@3US@@A", align 8
  %t23 = load i32, ptr %t22, align 4
  store i32 %t23, ptr %t21, align 4
  %t24 = getelementptr inbounds i8, ptr %v44, i64 32
  %t25 = getelementptr inbounds i8, ptr @"?g7@@3US@@A", i64 16
  %t26 = load ptr, ptr %t25, align 8
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %t24, align 4
  %t28 = getelementptr inbounds i8, ptr %v44, i64 36
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 16
  %t31 = getelementptr inbounds i8, ptr @"?g8@@3PAUR@@A", i64 %t30
  %t32 = load ptr, ptr %t31, align 8
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr %t28, align 4
  %t34 = getelementptr inbounds i8, ptr %v44, i64 40
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 16
  %t37 = getelementptr inbounds i8, ptr @"?g8@@3PAUR@@A", i64 %t36
  %t38 = load ptr, ptr %t37, align 8
  %t39 = load i32, ptr %t38, align 4
  store i32 %t39, ptr %t34, align 4
  %t40 = getelementptr inbounds i8, ptr %v44, i64 44
  %t41 = load ptr, ptr @"?g9@@3UR@@A", align 8
  %t42 = load i32, ptr %t41, align 4
  store i32 %t42, ptr %t40, align 4
  %t43 = getelementptr inbounds i8, ptr %v44, i64 48
  %t44 = load ptr, ptr @"?g10@@3AEBUR@@EB", align 8
  %t45 = load ptr, ptr %t44, align 8
  %t46 = load i32, ptr %t45, align 4
  store i32 %t46, ptr %t43, align 4
  store ptr %v44, ptr %m0, align 8
  %t47 = getelementptr inbounds i8, ptr %v44, i64 52
  store ptr %t47, ptr %m1, align 8
  br label %L1
L1:
  %t48 = load ptr, ptr %m0, align 8
  %t49 = load ptr, ptr %m1, align 8
  %t50 = icmp ne ptr %t48, %t49
  br i1 %t50, label %L2, label %L4
L2:
  %t51 = load ptr, ptr %m0, align 8
  %t52 = load i32, ptr %t51, align 4
  store i32 %t52, ptr %v45, align 4
  %t53 = load i32, ptr %v45, align 4
  call void @"?note@@YAXH@Z"(i32 %t53)
  br label %L3
L3:
  %t54 = load ptr, ptr %m0, align 8
  %t55 = getelementptr inbounds i8, ptr %t54, i64 4
  store ptr %t55, ptr %m0, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 16, i1 false)
  %t56 = call ptr @"??0P@@QEAA@H@Z"(ptr %m2, i32 21)
  store ptr %m2, ptr %v46, align 8
  %t57 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 1, ptr %t57, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 16, i1 false)
  %t58 = call ptr @"??0Q@@QEAA@H@Z"(ptr %m3, i32 22)
  store ptr %m3, ptr %v47, align 8
  %t59 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 1, ptr %t59, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 16, i1 false)
  %t60 = call ptr @"??0P@@QEAA@H@Z"(ptr %m4, i32 24)
  store ptr %m4, ptr %v48, align 8
  %t61 = getelementptr inbounds i8, ptr %v48, i64 8
  store i32 1, ptr %t61, align 4
  %t62 = getelementptr inbounds i8, ptr %v48, i64 16
  %t63 = call ptr @"??0Q@@QEAA@H@Z"(ptr %m5, i32 25)
  %t64 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t64, ptr %t62, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 16, i1 false)
  %t65 = call ptr @"??0P@@QEAA@H@Z"(ptr %m6, i32 26)
  store ptr %m6, ptr %v49, align 8
  %t66 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 1, ptr %t66, align 4
  %t67 = getelementptr inbounds i8, ptr %v49, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t67, i8 0, i64 16, i1 false)
  %t68 = call ptr @"??0P@@QEAA@H@Z"(ptr %m7, i32 27)
  store ptr %m7, ptr %t67, align 8
  %t69 = getelementptr inbounds i8, ptr %t67, i64 8
  store i32 2, ptr %t69, align 4
  %t70 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 8 %t70, i8 0, i64 16, i1 false)
  %t71 = call ptr @"??0P@@QEAA@H@Z"(ptr %m8, i32 29)
  store ptr %m8, ptr %t70, align 8
  %t72 = getelementptr inbounds i8, ptr %t70, i64 8
  store i32 1, ptr %t72, align 4
  store ptr %t70, ptr %v50, align 8
  call void @"??1P@@QEAA@XZ"(ptr %m8)
  %t73 = load ptr, ptr %v46, align 8
  %t74 = load i32, ptr %t73, align 4
  %t75 = load ptr, ptr %v47, align 8
  %t76 = load i32, ptr %t75, align 4
  %t77 = add nsw i32 %t74, %t76
  %t78 = load ptr, ptr %v48, align 8
  %t79 = load i32, ptr %t78, align 4
  %t80 = add nsw i32 %t77, %t79
  %t81 = getelementptr inbounds i8, ptr %v48, i64 16
  %t82 = load ptr, ptr %t81, align 8
  %t83 = load i32, ptr %t82, align 4
  %t84 = add nsw i32 %t80, %t83
  %t85 = sext i32 0 to i64
  %t86 = mul i64 %t85, 16
  %t87 = getelementptr inbounds i8, ptr %v49, i64 %t86
  %t88 = load ptr, ptr %t87, align 8
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t84, %t89
  %t91 = sext i32 1 to i64
  %t92 = mul i64 %t91, 16
  %t93 = getelementptr inbounds i8, ptr %v49, i64 %t92
  %t94 = load ptr, ptr %t93, align 8
  %t95 = load i32, ptr %t94, align 4
  %t96 = add nsw i32 %t90, %t95
  %t97 = load ptr, ptr %v50, align 8
  %t98 = getelementptr inbounds i8, ptr %t97, i64 8
  %t99 = load i32, ptr %t98, align 4
  %t100 = add nsw i32 %t96, %t99
  call void @"?note@@YAXH@Z"(i32 %t100)
  %t101 = load ptr, ptr %v50, align 8
  %t102 = icmp ne ptr %t101, null
  br i1 %t102, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t101, i64 16)
  br label %L6
L6:
  call void @"??1P@@QEAA@XZ"(ptr %m7)
  call void @"??1P@@QEAA@XZ"(ptr %m6)
  call void @"??1P@@QEAA@XZ"(ptr %m5)
  call void @"??1P@@QEAA@XZ"(ptr %m4)
  call void @"??1P@@QEAA@XZ"(ptr %m3)
  call void @"??1P@@QEAA@XZ"(ptr %m2)
  %t103 = load atomic i32, ptr @"static.51.0.guard" unordered, align 4
  %t104 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t105 = load i32, ptr %t104, align 4
  %t106 = icmp sgt i32 %t103, %t105
  br i1 %t106, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.51.0.guard")
  %t107 = load atomic i32, ptr @"static.51.0.guard" unordered, align 4
  %t108 = icmp eq i32 %t107, -1
  br i1 %t108, label %L8, label %L9
L8:
  %v51 = getelementptr inbounds i8, ptr @"static.51.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 16, i1 false)
  %t109 = call ptr @"??0P@@QEAA@H@Z"(ptr @"static.51.0.rt1", i32 31)
  %t110 = call i32 @atexit(ptr @"static.end.13")
  store ptr @"static.51.0.rt1", ptr %v51, align 8
  %t111 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 1, ptr %t111, align 4
  call void @_Init_thread_footer(ptr @"static.51.0.guard")
  br label %L9
L9:
  %t112 = load atomic i32, ptr @"static.52.1.guard" unordered, align 4
  %t113 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t114 = load i32, ptr %t113, align 4
  %t115 = icmp sgt i32 %t112, %t114
  br i1 %t115, label %L10, label %L12, !prof !{!"branch_weights", i32 1, i32 2000}
L10:
  call void @_Init_thread_header(ptr @"static.52.1.guard")
  %t116 = load atomic i32, ptr @"static.52.1.guard" unordered, align 4
  %t117 = icmp eq i32 %t116, -1
  br i1 %t117, label %L11, label %L12
L11:
  %v52 = getelementptr inbounds i8, ptr @"static.52.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 16, i1 false)
  %t118 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"static.52.1.rt1", i32 32)
  %t119 = call i32 @atexit(ptr @"static.end.14")
  store ptr @"static.52.1.rt1", ptr %v52, align 8
  %t120 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 1, ptr %t120, align 4
  call void @_Init_thread_footer(ptr @"static.52.1.guard")
  br label %L12
L12:
  %t121 = load atomic i32, ptr @"static.53.2.guard" unordered, align 4
  %t122 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t123 = load i32, ptr %t122, align 4
  %t124 = icmp sgt i32 %t121, %t123
  br i1 %t124, label %L13, label %L15, !prof !{!"branch_weights", i32 1, i32 2000}
L13:
  call void @_Init_thread_header(ptr @"static.53.2.guard")
  %t125 = load atomic i32, ptr @"static.53.2.guard" unordered, align 4
  %t126 = icmp eq i32 %t125, -1
  br i1 %t126, label %L14, label %L15
L14:
  %v53 = getelementptr inbounds i8, ptr @"static.53.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  %t127 = call ptr @"??0P@@QEAA@H@Z"(ptr @"static.53.2.rt1", i32 34)
  %t128 = call i32 @atexit(ptr @"static.end.15")
  store ptr @"static.53.2.rt1", ptr %v53, align 8
  %t129 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 1, ptr %t129, align 4
  %t130 = getelementptr inbounds i8, ptr %v53, i64 16
  %t131 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"static.53.2.rt2", i32 35)
  %t132 = call i32 @atexit(ptr @"static.end.16")
  %t133 = getelementptr inbounds i8, ptr @"static.53.2.rt2", i64 4
  store ptr %t133, ptr %t130, align 8
  call void @_Init_thread_footer(ptr @"static.53.2.guard")
  br label %L15
L15:
  %t134 = load atomic i32, ptr @"static.54.3.guard" unordered, align 4
  %t135 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t136 = load i32, ptr %t135, align 4
  %t137 = icmp sgt i32 %t134, %t136
  br i1 %t137, label %L16, label %L18, !prof !{!"branch_weights", i32 1, i32 2000}
L16:
  call void @_Init_thread_header(ptr @"static.54.3.guard")
  %t138 = load atomic i32, ptr @"static.54.3.guard" unordered, align 4
  %t139 = icmp eq i32 %t138, -1
  br i1 %t139, label %L17, label %L18
L17:
  %v54 = getelementptr inbounds i8, ptr @"static.54.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 16, i1 false)
  %t140 = call ptr @"??0P@@QEAA@H@Z"(ptr @"static.54.3.rt1", i32 36)
  %t141 = call i32 @atexit(ptr @"static.end.17")
  store ptr @"static.54.3.rt1", ptr %v54, align 8
  %t142 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 1, ptr %t142, align 4
  %t143 = getelementptr inbounds i8, ptr %v54, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t143, i8 0, i64 16, i1 false)
  %t144 = call ptr @"??0P@@QEAA@H@Z"(ptr @"static.54.3.rt2", i32 37)
  %t145 = call i32 @atexit(ptr @"static.end.18")
  store ptr @"static.54.3.rt2", ptr %t143, align 8
  %t146 = getelementptr inbounds i8, ptr %t143, i64 8
  store i32 2, ptr %t146, align 4
  call void @_Init_thread_footer(ptr @"static.54.3.guard")
  br label %L18
L18:
  %t147 = load atomic i32, ptr @"static.55.4.guard" unordered, align 4
  %t148 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t149 = load i32, ptr %t148, align 4
  %t150 = icmp sgt i32 %t147, %t149
  br i1 %t150, label %L19, label %L21, !prof !{!"branch_weights", i32 1, i32 2000}
L19:
  call void @_Init_thread_header(ptr @"static.55.4.guard")
  %t151 = load atomic i32, ptr @"static.55.4.guard" unordered, align 4
  %t152 = icmp eq i32 %t151, -1
  br i1 %t152, label %L20, label %L21
L20:
  %v55 = getelementptr inbounds i8, ptr @"static.55.4", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.55.4.rt1", i8 0, i64 16, i1 false)
  %t153 = call ptr @"??0P@@QEAA@H@Z"(ptr @"static.55.4.rt2", i32 40)
  %t154 = call i32 @atexit(ptr @"static.end.19")
  store ptr @"static.55.4.rt2", ptr @"static.55.4.rt1", align 8
  %t155 = getelementptr inbounds i8, ptr @"static.55.4.rt1", i64 8
  store i32 1, ptr %t155, align 4
  store ptr @"static.55.4.rt1", ptr %v55, align 8
  call void @_Init_thread_footer(ptr @"static.55.4.guard")
  br label %L21
L21:
  %t156 = load atomic i32, ptr @"static.56.5.guard" unordered, align 4
  %t157 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t158 = load i32, ptr %t157, align 4
  %t159 = icmp sgt i32 %t156, %t158
  br i1 %t159, label %L22, label %L24, !prof !{!"branch_weights", i32 1, i32 2000}
L22:
  call void @_Init_thread_header(ptr @"static.56.5.guard")
  %t160 = load atomic i32, ptr @"static.56.5.guard" unordered, align 4
  %t161 = icmp eq i32 %t160, -1
  br i1 %t161, label %L23, label %L24
L23:
  %v56 = getelementptr inbounds i8, ptr @"static.56.5", i64 0
  %t162 = call ptr @"??0Q@@QEAA@H@Z"(ptr @"static.56.5.rt1", i32 41)
  %t163 = call i32 @atexit(ptr @"static.end.20")
  %t164 = getelementptr inbounds i8, ptr @"static.56.5.rt1", i64 4
  store ptr %t164, ptr %v56, align 8
  call void @_Init_thread_footer(ptr @"static.56.5.guard")
  br label %L24
L24:
  %t165 = load atomic i32, ptr @"static.57.6.guard" unordered, align 4
  %t166 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t167 = load i32, ptr %t166, align 4
  %t168 = icmp sgt i32 %t165, %t167
  br i1 %t168, label %L25, label %L27, !prof !{!"branch_weights", i32 1, i32 2000}
L25:
  call void @_Init_thread_header(ptr @"static.57.6.guard")
  %t169 = load atomic i32, ptr @"static.57.6.guard" unordered, align 4
  %t170 = icmp eq i32 %t169, -1
  br i1 %t170, label %L26, label %L27
L26:
  %v57 = getelementptr inbounds i8, ptr @"static.57.6", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 16, i1 false)
  %t171 = call ptr @"??0P@@QEAA@H@Z"(ptr %m10, i32 42)
  store ptr %m10, ptr %m9, align 8
  %t172 = getelementptr inbounds i8, ptr %m9, i64 8
  store i32 1, ptr %t172, align 4
  %t173 = load ptr, ptr %m9, align 8
  %t174 = load i32, ptr %t173, align 4
  store i32 %t174, ptr %v57, align 4
  call void @"??1P@@QEAA@XZ"(ptr %m10)
  call void @_Init_thread_footer(ptr @"static.57.6.guard")
  br label %L27
L27:
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 36, i1 false)
  %t175 = load ptr, ptr @"static.51.0", align 8
  %t176 = load i32, ptr %t175, align 4
  store i32 %t176, ptr %v58, align 4
  %t177 = getelementptr inbounds i8, ptr %v58, i64 4
  %t178 = load ptr, ptr @"static.52.1", align 8
  %t179 = load i32, ptr %t178, align 4
  store i32 %t179, ptr %t177, align 4
  %t180 = getelementptr inbounds i8, ptr %v58, i64 8
  %t181 = load ptr, ptr @"static.53.2", align 8
  %t182 = load i32, ptr %t181, align 4
  store i32 %t182, ptr %t180, align 4
  %t183 = getelementptr inbounds i8, ptr %v58, i64 12
  %t184 = getelementptr inbounds i8, ptr @"static.53.2", i64 16
  %t185 = load ptr, ptr %t184, align 8
  %t186 = load i32, ptr %t185, align 4
  store i32 %t186, ptr %t183, align 4
  %t187 = getelementptr inbounds i8, ptr %v58, i64 16
  %t188 = sext i32 0 to i64
  %t189 = mul i64 %t188, 16
  %t190 = getelementptr inbounds i8, ptr @"static.54.3", i64 %t189
  %t191 = load ptr, ptr %t190, align 8
  %t192 = load i32, ptr %t191, align 4
  store i32 %t192, ptr %t187, align 4
  %t193 = getelementptr inbounds i8, ptr %v58, i64 20
  %t194 = sext i32 1 to i64
  %t195 = mul i64 %t194, 16
  %t196 = getelementptr inbounds i8, ptr @"static.54.3", i64 %t195
  %t197 = load ptr, ptr %t196, align 8
  %t198 = load i32, ptr %t197, align 4
  store i32 %t198, ptr %t193, align 4
  %t199 = getelementptr inbounds i8, ptr %v58, i64 24
  %t200 = load ptr, ptr @"static.55.4", align 8
  %t201 = load ptr, ptr %t200, align 8
  %t202 = load i32, ptr %t201, align 4
  store i32 %t202, ptr %t199, align 4
  %t203 = getelementptr inbounds i8, ptr %v58, i64 28
  %t204 = load ptr, ptr @"static.56.5", align 8
  %t205 = load i32, ptr %t204, align 4
  store i32 %t205, ptr %t203, align 4
  %t206 = getelementptr inbounds i8, ptr %v58, i64 32
  %t207 = load i32, ptr @"static.57.6", align 4
  store i32 %t207, ptr %t206, align 4
  store ptr %v58, ptr %m11, align 8
  %t208 = getelementptr inbounds i8, ptr %v58, i64 36
  store ptr %t208, ptr %m12, align 8
  br label %L28
L28:
  %t209 = load ptr, ptr %m11, align 8
  %t210 = load ptr, ptr %m12, align 8
  %t211 = icmp ne ptr %t209, %t210
  br i1 %t211, label %L29, label %L31
L29:
  %t212 = load ptr, ptr %m11, align 8
  %t213 = load i32, ptr %t212, align 4
  store i32 %t213, ptr %v59, align 4
  %t214 = load i32, ptr %v59, align 4
  call void @"?note@@YAXH@Z"(i32 %t214)
  br label %L30
L30:
  %t215 = load ptr, ptr %m11, align 8
  %t216 = getelementptr inbounds i8, ptr %t215, i64 4
  store ptr %t216, ptr %m11, align 8
  br label %L28
L31:
  %t217 = load i32, ptr @"?seen@@3IA", align 4
  ret i32 %t217
}

define internal void @"static.end.0"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g1@@3UR@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g2@@3UR@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g3@@3UR@@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g4@@3UR@@A")
  ret void
}

define internal void @"static.end.4"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g5@@3UR@@A")
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g6@@3US@@A")
  ret void
}

define internal void @"static.end.6"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT2@g6@@3US@@A")
  ret void
}

define internal void @"static.end.7"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g7@@3US@@A")
  ret void
}

define internal void @"static.end.8"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT2@g7@@3US@@A")
  ret void
}

define internal void @"static.end.9"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g8@@3PAUR@@A")
  ret void
}

define internal void @"static.end.10"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT2@g8@@3PAUR@@A")
  ret void
}

define internal void @"static.end.11"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT1@g9@@3UR@@A")
  ret void
}

define internal void @"static.end.12"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"?$RT2@g10@@3AEBUR@@EB")
  ret void
}

define internal void @"static.end.13"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.51.0.rt1")
  ret void
}

define internal void @"static.end.14"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.52.1.rt1")
  ret void
}

define internal void @"static.end.15"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.53.2.rt1")
  ret void
}

define internal void @"static.end.16"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.53.2.rt2")
  ret void
}

define internal void @"static.end.17"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.54.3.rt1")
  ret void
}

define internal void @"static.end.18"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.54.3.rt2")
  ret void
}

define internal void @"static.end.19"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.55.4.rt2")
  ret void
}

define internal void @"static.end.20"() {
L0:
  call void @"??1P@@QEAA@XZ"(ptr @"static.56.5.rt1")
  ret void
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call ptr @"??0P@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v23, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Q@@QEAA@H@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?seen@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??1P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  call void @"?note@@YAXH@Z"(i32 %t2)
  %t3 = sub nsw i32 0, 1
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@QEAA@XZ" = comdat any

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
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"?$RT1@g1@@3UR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@g2@@3UR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@g3@@3UR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@g4@@3UR@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@g5@@3UR@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@g6@@3US@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@g6@@3US@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@g7@@3US@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@g7@@3US@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@g8@@3PAUR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@g8@@3PAUR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@g9@@3UR@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT2@g10@@3AEBUR@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"static.51.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.51.0.guard" = internal global i32 0, align 4

@"static.51.0.rt1" = internal global [4 x i8] zeroinitializer, align 4

@"static.52.1" = internal global [16 x i8] zeroinitializer, align 8

@"static.52.1.guard" = internal global i32 0, align 4

@"static.52.1.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.53.2" = internal global [24 x i8] zeroinitializer, align 8

@"static.53.2.guard" = internal global i32 0, align 4

@"static.53.2.rt1" = internal global [4 x i8] zeroinitializer, align 4

@"static.53.2.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.54.3" = internal global [32 x i8] zeroinitializer, align 16

@"static.54.3.guard" = internal global i32 0, align 4

@"static.54.3.rt1" = internal global [4 x i8] zeroinitializer, align 4

@"static.54.3.rt2" = internal global [4 x i8] zeroinitializer, align 4

@"static.55.4" = internal global ptr null, align 8

@"static.55.4.guard" = internal global i32 0, align 4

@"static.55.4.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.55.4.rt2" = internal global [4 x i8] zeroinitializer, align 4

@"static.56.5" = internal global ptr null, align 8

@"static.56.5.guard" = internal global i32 0, align 4

@"static.56.5.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.57.6" = internal global i32 0, align 4

@"static.57.6.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

