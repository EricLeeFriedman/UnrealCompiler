target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@T@@2HA" = dso_local global i32 0, align 4

@"?copies@T@@2HA" = dso_local global i32 0, align 4

@"?moves@T@@2HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 @"?gl@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A", i32 3)
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?gl@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

@"?live@Th@@2HA" = dso_local global i32 0, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr @"?gg@@3UG@@A", i32 4)
  ret void
}

@"?gg@@3UG@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @"?get@G@@QEAA@H@Z"(ptr @"?gg@@3UG@@A", ptr sret([16 x i8]) align 8 %m0, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?g1@@3V<lambda_1>@?1??get@G@@QEAA@H@Z@A", ptr align 1 %m0, i64 16, i1 false)
  ret void
}

@"?g1@@3V<lambda_1>@?1??get@G@@QEAA@H@Z@A" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?cp@G@@QEAA@XZ"(ptr @"?gg@@3UG@@A", ptr sret([4 x i8]) align 4 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?g2@@3V<lambda_1>@?1??cp@G@@QEAA@XZ@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?g2@@3V<lambda_1>@?1??cp@G@@QEAA@XZ@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?st@G@@SA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?g3@@3V<lambda_1>@?1??st@G@@SA@H@Z@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?g3@@3V<lambda_1>@?1??st@G@@SA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @"??$wr@N@@YA?A_PN@Z"(ptr sret([8 x i8]) align 8 %m0, double 0x400C000000000000)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?g4@@3V<lambda_1>@?1???$wr@N@?A0x74C3D617@@YA?A_PN@Z@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

@"?g4@@3V<lambda_1>@?1???$wr@N@?A0x74C3D617@@YA?A_PN@Z@A" = internal global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v116 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v116, align 8
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.6"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?g5@@3V<lambda_1>@0?A0x74C3D617@@A", i32 9)
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?g5@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.7"() {
L0:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 @"?g6@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A", i32 7)
  %t0 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?g6@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

@"?g7@@3V<lambda_1>@0?A0x74C3D617@@A" = internal global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.8"() {
L0:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?g8@@3V<lambda_1>@?1??st@G@@SA@H@Z@B", ptr align 1 @"?g3@@3V<lambda_1>@?1??st@G@@SA@H@Z@A", i64 4, i1 false)
  ret void
}

@"?g8@@3V<lambda_1>@?1??st@G@@SA@H@Z@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.9"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gz@@3UZ@@A", i8 0, i64 8, i1 false)
  store i32 1, ptr @"?gz@@3UZ@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?gz@@3UZ@@A", i64 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %t0, i32 2)
  %t2 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

@"?gz@@3UZ@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.10"() {
L0:
  call void @"?get@Z@@QEAA@XZ"(ptr @"?gz@@3UZ@@A", ptr sret([8 x i8]) align 4 @"?g9@@3V<lambda_1>@?1??get@Z@@QEAA@XZ@A")
  %t0 = call i32 @atexit(ptr @"static.end.4")
  ret void
}

@"?g9@@3V<lambda_1>@?1??get@Z@@QEAA@XZ@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.11"() {
L0:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 @"?g10@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A", i32 11)
  %t0 = call i32 @atexit(ptr @"static.end.5")
  ret void
}

@"?g10@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = internal global [4 x i8] zeroinitializer, align 4

@"?bad@Own@@2HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"t4"() {
L0:
  %v68 = alloca i32, align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  store i32 0, ptr %v68, align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v69, i32 5)
  store i32 0, ptr @"?moves@T@@2HA", align 4
  %t1 = load i32, ptr @"?moves@T@@2HA", align 4
  store i32 %t1, ptr @"?copies@T@@2HA", align 4
  %t2 = load i32, ptr %v68, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v68, align 4
  %t4 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v70, ptr %v69)
  %t5 = call i32 @"lambda.7"(ptr %v70)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v68, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?copies@T@@2HA", align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?moves@T@@2HA", align 4
  %t14 = add nsw i32 %t12, %t13
  call void @"??1T@@QEAA@XZ"(ptr %v70)
  call void @"??1T@@QEAA@XZ"(ptr %v69)
  ret i32 %t14
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v136 = alloca ptr, align 8
  %v138 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v136, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v138, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v135, align 8
  %t0 = load ptr, ptr %v136, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v138, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"t16"() {
L0:
  %v135 = alloca i32, align 4
  %v136 = alloca [4 x i8], align 4
  %v137 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?live@T@@2HA", align 4
  store i32 %t0, ptr %v135, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v136, i32 1)
  %t2 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v137, ptr %v136)
  %t3 = getelementptr inbounds i8, ptr %v137, i64 4
  %t4 = call ptr @"??0T@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %v137, i64 8
  store ptr %v135, ptr %t5, align 8
  %t6 = load i32, ptr @"?live@T@@2HA", align 4
  %t7 = load i32, ptr %v135, align 4
  %t8 = sub nsw i32 %t6, %t7
  %t9 = mul nsw i32 %t8, 10
  %t10 = call i32 @"lambda.8"(ptr %v137)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v135, align 4
  %t12 = getelementptr inbounds i8, ptr %v137, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t12)
  call void @"??1T@@QEAA@XZ"(ptr %v137)
  call void @"??1T@@QEAA@XZ"(ptr %v136)
  %t13 = load i32, ptr %v135, align 4
  ret i32 %t13
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v145 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v145, align 8
  %t0 = load ptr, ptr %v145, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"t19"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load atomic i32, ptr @"static.144.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.144.2.guard")
  %t4 = load atomic i32, ptr @"static.144.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v144 = getelementptr inbounds i8, ptr @"static.144.2", i64 0
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v144, ptr align 4 %m0, i64 4, i1 false)
  call void @_Init_thread_footer(ptr @"static.144.2.guard")
  br label %L3
L3:
  %t6 = call i32 @"lambda.9"(ptr @"static.144.2")
  %t7 = call i32 @"lambda.9"(ptr @"static.144.2")
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v147 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"t20"() {
L0:
  %v147 = alloca [4 x i8], align 4
  %v148 = alloca [4 x i8], align 4
  %v149 = alloca i32, align 4
  %v150 = alloca [4 x i8], align 4
  %v151 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v147, i32 1)
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v148, i32 2)
  store i32 0, ptr %v149, align 4
  store i32 0, ptr @"?moves@T@@2HA", align 4
  %t2 = load i32, ptr @"?moves@T@@2HA", align 4
  store i32 %t2, ptr @"?copies@T@@2HA", align 4
  %t3 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v150, ptr %v147)
  %t4 = load i32, ptr %v149, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v151, ptr %v150)
  br label %L3
L2:
  %t7 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v151, ptr %v150)
  br label %L3
L3:
  %t8 = call i32 @"lambda.10"(ptr %v151)
  %t9 = mul nsw i32 %t8, 100
  %t10 = load i32, ptr @"?copies@T@@2HA", align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?moves@T@@2HA", align 4
  %t14 = add nsw i32 %t12, %t13
  call void @"??1T@@QEAA@XZ"(ptr %v151)
  call void @"??1T@@QEAA@XZ"(ptr %v150)
  call void @"??1T@@QEAA@XZ"(ptr %v148)
  call void @"??1T@@QEAA@XZ"(ptr %v147)
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v173 = alloca i32, align 4
  store i32 0, ptr %v173, align 4
  %t0 = load i32, ptr %v173, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"t0"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v173, align 4
  %t4 = load i32, ptr %v173, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"t1"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v173, align 4
  %t8 = load i32, ptr %v173, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"t2"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v173, align 4
  %t12 = load i32, ptr %v173, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"t3"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v173, align 4
  %t16 = load i32, ptr %v173, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"t4"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v173, align 4
  %t20 = load i32, ptr %v173, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"t5"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v173, align 4
  %t24 = load i32, ptr %v173, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"t7"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v173, align 4
  %t28 = load i32, ptr %v173, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"t8"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v173, align 4
  %t32 = load i32, ptr %v173, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"t9"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v173, align 4
  %t36 = load i32, ptr %v173, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"t10"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v173, align 4
  %t40 = load i32, ptr %v173, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"t11"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v173, align 4
  %t44 = load i32, ptr %v173, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"t12"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v173, align 4
  %t48 = load i32, ptr %v173, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"t13"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v173, align 4
  %t52 = load i32, ptr %v173, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"t14"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v173, align 4
  %t56 = load i32, ptr %v173, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"t15"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v173, align 4
  %t60 = load i32, ptr %v173, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"t16"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v173, align 4
  %t64 = load i32, ptr %v173, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"t18"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v173, align 4
  %t68 = load i32, ptr %v173, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"t19"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v173, align 4
  %t72 = load i32, ptr %v173, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"t20"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v173, align 4
  %t76 = load i32, ptr %v173, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"t21"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v173, align 4
  %t80 = call i32 @"?in_place@@YAHH@Z"(i32 1)
  %t81 = icmp ne i32 %t80, 0
  br i1 %t81, label %L1, label %L2
L1:
  %t82 = sub nsw i32 0, 1
  ret i32 %t82
L2:
  %t83 = load i32, ptr %v173, align 4
  %t84 = lshr i32 %t83, 1
  ret i32 %t84
}

define internal void @"static.end.0"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?gl@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?g5@@3V<lambda_1>@0?A0x74C3D617@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?g6@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gz@@3UZ@@A", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g9@@3V<lambda_1>@?1??get@Z@@QEAA@XZ@A", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?g10@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  ret void
}

define internal void @"static.end.6"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  ret void
}

define internal void @"static.end.7"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.75.0")
  ret void
}

define internal void @"static.end.8"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.142.1")
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v37, i32 %t0)
  %t2 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v37)
  call void @"??1T@@QEAA@XZ"(ptr %v37)
  ret void
}

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v99, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0G@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v101, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v101, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"?get@G@@QEAA@H@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load i32, ptr %v101, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"?get@G@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"?cp@G@@QEAA@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"?cp@G@@QEAA@XZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v104 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v104, align 8
  %t0 = load ptr, ptr %v104, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"?st@G@@SA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"?st@G@@SA@H@Z" = comdat any

define internal double @"lambda.4"(ptr %closure) {
L0:
  %v107 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v107, align 8
  %t0 = load ptr, ptr %v107, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 1 to double
  %t3 = fadd double %t1, %t2
  ret double %t3
}

define internal void @"??$wr@N@@YA?A_PN@Z"(ptr sret([8 x i8]) align 8 %ret, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v107 = alloca double, align 8
  store double %a0, ptr %v107, align 8
  %t0 = load double, ptr %v107, align 8
  store double %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@T@@2HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@T@@2HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"?get@Z@@QEAA@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  ret void
}

$"?get@Z@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@T@@2HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@T@@2HA", align 4
  %t6 = load i32, ptr @"?copies@T@@2HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?copies@T@@2HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?r1@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v40, i32 %t0)
  %t2 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v41, ptr %v40)
  call void @"??1T@@QEAA@XZ"(ptr %v40)
  ret void
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?r2@@YA@H_N@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, i1 zeroext %a1) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i8, align 1
  %v45 = alloca [4 x i8], align 4
  %v46 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v42, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v43, align 1
  %t1 = load i32, ptr %v42, align 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v45, i32 %t1)
  %t3 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v46, ptr %v45)
  %t4 = load i8, ptr %v43, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??1T@@QEAA@XZ"(ptr %v45)
  ret void
L2:
  %t6 = call i32 @"lambda.12"(ptr %v46)
  call void @"??1T@@QEAA@XZ"(ptr %v45)
  ret void
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v50 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?r3@@YA@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  %v49 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = call ptr @"??0M@@QEAA@H@Z"(ptr %v49, i32 %t0)
  ret void
}

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@T@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@T@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v21, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load i32, ptr @"?live@T@@2HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?live@T@@2HA", align 4
  %t8 = load i32, ptr @"?moves@T@@2HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?moves@T@@2HA", align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define internal zeroext i1 @"lambda.14"(ptr %closure) {
L0:
  %v166 = alloca ptr, align 8
  %v167 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v166, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v167, align 8
  %t0 = load ptr, ptr %v166, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v166, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

define internal void @"?own@@YA@XZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  %v166 = alloca [8 x i8], align 8
  %v167 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Own@@QEAA@XZ"(ptr %v166)
  %t1 = call ptr @"??0Own@@QEAA@XZ"(ptr %v167)
  %t2 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %ret, ptr %v166)
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = call ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v167)
  call void @"??1Own@@QEAA@XZ"(ptr %v167)
  call void @"??1Own@@QEAA@XZ"(ptr %v166)
  ret void
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Own@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Own@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Own@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v161, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Own@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Own@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load i32, ptr @"?bad@Own@@2HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?bad@Own@@2HA", align 4
  br label %L3
L3:
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Own@@QEAA@XZ" = comdat any

define dso_local i32 @"t0"() {
L0:
  %v58 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca ptr, align 8
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v59, i32 1)
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t0, ptr %v59)
  store ptr %t0, ptr %v60, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call i32 @"lambda.0"(ptr %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr @"?live@T@@2HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v58, align 4
  %t8 = load ptr, ptr %v60, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  call void @"??1T@@QEAA@XZ"(ptr %t8)
  call void @"??3@YAXPEAX_K@Z"(ptr %t8, i64 4)
  br label %L2
L2:
  %t10 = load i32, ptr @"?live@T@@2HA", align 4
  %t11 = load i32, ptr %v58, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v58, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v59)
  %t13 = load i32, ptr %v58, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr @"?live@T@@2HA", align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define dso_local i32 @"t1"() {
L0:
  %v62 = alloca [4 x i8], align 4
  store i32 0, ptr @"?moves@T@@2HA", align 4
  %t0 = load i32, ptr @"?moves@T@@2HA", align 4
  store i32 %t0, ptr @"?copies@T@@2HA", align 4
  call void @"?r1@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v62, i32 4)
  %t1 = call i32 @"lambda.11"(ptr %v62)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr @"?copies@T@@2HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?moves@T@@2HA", align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1T@@QEAA@XZ"(ptr %v62)
  ret i32 %t7
}

define dso_local i32 @"t2"() {
L0:
  %v64 = alloca [4 x i8], align 4
  store i32 0, ptr @"?moves@T@@2HA", align 4
  %t0 = load i32, ptr @"?moves@T@@2HA", align 4
  store i32 %t0, ptr @"?copies@T@@2HA", align 4
  call void @"?r2@@YA@H_N@Z"(ptr sret([4 x i8]) align 4 %v64, i32 4, i1 zeroext true)
  %t1 = call i32 @"lambda.12"(ptr %v64)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr @"?copies@T@@2HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?moves@T@@2HA", align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1T@@QEAA@XZ"(ptr %v64)
  ret i32 %t7
}

define dso_local i32 @"t3"() {
L0:
  %v66 = alloca [4 x i8], align 4
  call void @"?r3@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v66, i32 4)
  %t0 = call i32 @"lambda.13"(ptr %v66)
  call void @"??1M@@QEAA@XZ"(ptr %v66)
  ret i32 %t0
}

define dso_local i32 @"t5"() {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca [4 x i8], align 4
  store i32 1, ptr %v72, align 4
  store i32 0, ptr @"?moves@T@@2HA", align 4
  %t0 = load i32, ptr @"?moves@T@@2HA", align 4
  store i32 %t0, ptr @"?copies@T@@2HA", align 4
  %t1 = load i32, ptr %v72, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v73, i32 1)
  br label %L3
L2:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v73, i32 2)
  br label %L3
L3:
  %t3 = call i32 @"lambda.0"(ptr %v73)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr @"?copies@T@@2HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?moves@T@@2HA", align 4
  %t9 = add nsw i32 %t7, %t8
  call void @"??1T@@QEAA@XZ"(ptr %v73)
  ret i32 %t9
}

define dso_local i32 @"t7"() {
L0:
  %t0 = load atomic i32, ptr @"static.75.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.75.0.guard")
  %t4 = load atomic i32, ptr @"static.75.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v75 = getelementptr inbounds i8, ptr @"static.75.0", i64 0
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v75, i32 3)
  %t6 = call i32 @atexit(ptr @"static.end.9")
  call void @_Init_thread_footer(ptr @"static.75.0.guard")
  br label %L3
L3:
  %t7 = call i32 @"lambda.0"(ptr @"static.75.0")
  %t8 = load i32, ptr @"?live@T@@2HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"t8"() {
L0:
  %v77 = alloca [8 x i8], align 4
  %v78 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 8, i1 false)
  store i32 1, ptr %v77, align 4
  %t0 = getelementptr inbounds i8, ptr %v77, i64 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %t0, i32 2)
  call void @"?get@Z@@QEAA@XZ"(ptr %v77, ptr sret([8 x i8]) align 4 %v78)
  %t2 = call i32 @"lambda.6"(ptr %v78)
  %t3 = load i32, ptr @"?live@T@@2HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = getelementptr inbounds i8, ptr %v78, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t6)
  %t7 = getelementptr inbounds i8, ptr %v77, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t7)
  ret i32 %t5
}

define dso_local i32 @"t9"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?gl@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  %t1 = load i32, ptr @"?live@T@@2HA", align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"t10"() {
L0:
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v81, i32 6)
  %t0 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %v82, ptr %v81)
  %t1 = call i32 @"lambda.0"(ptr %v82)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"lambda.0"(ptr %v81)
  %t4 = add nsw i32 %t3, 1
  %t5 = add nsw i32 %t2, %t4
  call void @"??1T@@QEAA@XZ"(ptr %v82)
  call void @"??1T@@QEAA@XZ"(ptr %v81)
  ret i32 %t5
}

define dso_local i32 @"t11"() {
L0:
  %v84 = alloca [4 x i8], align 4
  call void @"?r2@@YA@H_N@Z"(ptr sret([4 x i8]) align 4 %v84, i32 4, i1 zeroext false)
  %t0 = call i32 @"lambda.12"(ptr %v84)
  %t1 = load i32, ptr @"?live@T@@2HA", align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  call void @"??1T@@QEAA@XZ"(ptr %v84)
  ret i32 %t3
}

define dso_local i32 @"t12"() {
L0:
  %t0 = call i32 @"lambda.1"(ptr @"?g1@@3V<lambda_1>@?1??get@G@@QEAA@H@Z@A")
  %t1 = call i32 @"lambda.2"(ptr @"?g2@@3V<lambda_1>@?1??cp@G@@QEAA@XZ@A")
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.3"(ptr @"?g3@@3V<lambda_1>@?1??st@G@@SA@H@Z@A")
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  ret i32 5
}

define dso_local i32 @"t13"() {
L0:
  %t0 = call double @"lambda.4"(ptr @"?g4@@3V<lambda_1>@?1???$wr@N@?A0x74C3D617@@YA?A_PN@Z@A")
  %t1 = fptosi double %t0 to i32
  %t2 = call i32 @"lambda.5"(ptr @"?g5@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.0"(ptr @"?g6@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"lambda.15"(ptr @"?g7@@3V<lambda_1>@0?A0x74C3D617@@A")
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"lambda.3"(ptr @"?g8@@3V<lambda_1>@?1??st@G@@SA@H@Z@B")
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"t14"() {
L0:
  %t0 = call i32 @"lambda.6"(ptr @"?g9@@3V<lambda_1>@?1??get@Z@@QEAA@XZ@A")
  %t1 = call i32 @"lambda.0"(ptr @"?g10@@3V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.0"(ptr @"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A")
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"t15"() {
L0:
  %v130 = alloca [8 x i8], align 4
  %v131 = alloca i32, align 4
  %v132 = alloca [8 x i8], align 4
  %v133 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v130, i8 0, i64 8, i1 false)
  store i32 1, ptr %v130, align 4
  %t0 = getelementptr inbounds i8, ptr %v130, i64 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %t0, i32 2)
  %t2 = load i32, ptr @"?live@T@@2HA", align 4
  store i32 %t2, ptr %v131, align 4
  call void @"?get@Z@@QEAA@XZ"(ptr %v130, ptr sret([8 x i8]) align 4 %v132)
  %t3 = load i32, ptr %v132, align 4
  store i32 %t3, ptr %v133, align 4
  %t4 = getelementptr inbounds i8, ptr %v133, i64 4
  %t5 = getelementptr inbounds i8, ptr %v132, i64 4
  %t6 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load i32, ptr @"?live@T@@2HA", align 4
  %t8 = load i32, ptr %v131, align 4
  %t9 = sub nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"lambda.6"(ptr %v133)
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v131, align 4
  %t13 = getelementptr inbounds i8, ptr %v133, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t13)
  %t14 = getelementptr inbounds i8, ptr %v132, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t14)
  %t15 = load i32, ptr %v131, align 4
  %t16 = getelementptr inbounds i8, ptr %v130, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t16)
  ret i32 %t15
}

define dso_local i32 @"t18"() {
L0:
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store i32 0, ptr %v140, align 4
  store i32 0, ptr %v141, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v141, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load atomic i32, ptr @"static.142.1.guard" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L5, label %L7, !prof !{!"branch_weights", i32 1, i32 2000}
L5:
  call void @_Init_thread_header(ptr @"static.142.1.guard")
  %t6 = load atomic i32, ptr @"static.142.1.guard" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L6, label %L7
L6:
  %v142 = getelementptr inbounds i8, ptr @"static.142.1", i64 0
  %t8 = load i32, ptr %v141, align 4
  %t9 = add nsw i32 %t8, 5
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %v142, i32 %t9)
  %t10 = call i32 @atexit(ptr @"static.end.10")
  call void @_Init_thread_footer(ptr @"static.142.1.guard")
  br label %L7
L7:
  %t11 = load i32, ptr %v140, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = call i32 @"lambda.0"(ptr @"static.142.1")
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v140, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v141, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v141, align 4
  br label %L1
L4:
  %t17 = load i32, ptr %v140, align 4
  ret i32 %t17
}

define dso_local i32 @"t21"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v153 = alloca i32, align 4
  %v154 = alloca i32, align 4
  %v155 = alloca i32, align 4
  store i32 0, ptr %v153, align 4
  %t0 = load i32, ptr @"?live@T@@2HA", align 4
  store i32 %t0, ptr %v154, align 4
  %t1 = load i32, ptr %v153, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  br label %L3
L2:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 2)
  br label %L3
L3:
  %t3 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t3, ptr %v155, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  %t4 = load i32, ptr %v155, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr @"?live@T@@2HA", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v154, align 4
  %t9 = sub nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?in_place@@YAHH@Z"(i32 %a0) {
L0:
  %v168 = alloca i32, align 4
  %v170 = alloca [16 x i8], align 8
  %v171 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v168, align 4
  store i32 0, ptr @"?bad@Own@@2HA", align 4
  %t0 = load i32, ptr %v168, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @"?own@@YA@XZ"(ptr sret([16 x i8]) align 8 %v170)
  br label %L3
L2:
  call void @"?own@@YA@XZ"(ptr sret([16 x i8]) align 8 %v170)
  br label %L3
L3:
  %t2 = load i32, ptr %v168, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v168, align 4
  call void @"?own@@YA@XZ"(ptr sret([16 x i8]) align 8 %v171)
  %t4 = call zeroext i1 @"lambda.14"(ptr %v170)
  %t5 = xor i1 %t4, true
  br i1 %t5, label %L5, label %L4
L4:
  %t6 = call zeroext i1 @"lambda.14"(ptr %v171)
  %t7 = xor i1 %t6, true
  br label %L5
L5:
  %t8 = phi i1 [ true, %L3 ], [ %t7, %L4 ]
  br i1 %t8, label %L6, label %L7
L6:
  %t9 = sub nsw i32 0, 1
  %t10 = getelementptr inbounds i8, ptr %v171, i64 8
  call void @"??1Own@@QEAA@XZ"(ptr %t10)
  call void @"??1Own@@QEAA@XZ"(ptr %v171)
  %t11 = getelementptr inbounds i8, ptr %v170, i64 8
  call void @"??1Own@@QEAA@XZ"(ptr %t11)
  call void @"??1Own@@QEAA@XZ"(ptr %v170)
  ret i32 %t9
L7:
  %t12 = getelementptr inbounds i8, ptr %v171, i64 8
  call void @"??1Own@@QEAA@XZ"(ptr %t12)
  call void @"??1Own@@QEAA@XZ"(ptr %v171)
  %t13 = getelementptr inbounds i8, ptr %v170, i64 8
  call void @"??1Own@@QEAA@XZ"(ptr %t13)
  call void @"??1Own@@QEAA@XZ"(ptr %v170)
  %t14 = load i32, ptr @"?bad@Own@@2HA", align 4
  ret i32 %t14
}

define internal void @"static.end.9"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.75.0")
  ret void
}

define internal void @"static.end.10"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.142.1")
  ret void
}

define linkonce_odr dso_local void @"??1M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 5
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@@QEAA@XZ" = comdat any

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

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A@@YAXXZ", ptr @"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

define linkonce_odr dso_local void @"??__E?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A@@YAXXZ"() comdat {
L0:
  call void @"?mk@@YA@H@Z"(ptr sret([4 x i8]) align 4 @"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A", i32 12)
  %t0 = call i32 @atexit(ptr @"static.end.6")
  ret void
}

$"??__E?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A@@YAXXZ" = comdat any

$"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = comdat any

@"?m@SM@@2V<lambda_1>@?1??mk@?A0x74C3D617@@YA@H@Z@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"static.75.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.75.0.guard" = internal global i32 0, align 4

@"static.142.1" = internal global [4 x i8] zeroinitializer, align 4

@"static.142.1.guard" = internal global i32 0, align 4

@"static.144.2" = internal global [4 x i8] zeroinitializer, align 4

@"static.144.2.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

