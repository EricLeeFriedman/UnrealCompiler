target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?drawn@@3HA" = dso_local global i32 0, align 4

@"?right@@3HA" = dso_local global i32 0, align 4

@"?given@Allocated@@2HA" = dso_local global i32 0, align 4

@"?memory@Allocated@@2PADA" = dso_local global [64 x i8] zeroinitializer, align 16

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?drawn@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?drawn@@3HA", align 4
  %t2 = load i32, ptr @"?drawn@@3HA", align 4
  ret i32 %t2
}

define dso_local void @"?is@@YAXHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = load i32, ptr @"?right@@3HA", align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?right@@3HA", align 4
  store i32 0, ptr @"?drawn@@3HA", align 4
  ret void
}

define dso_local i32 @"?three@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i32 %a2, ptr %v40, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v39, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v40, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?left_out@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  store i32 %a2, ptr %v44, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v43, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v44, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?any_number@@YAHHZZ"(i32 %a0, ...) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  ret i32 %t0
}

define dso_local ptr @"?chosen@@YAP6AHHHH@ZXZ"() {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  ret ptr @"?three@@YAHHHH@Z"
}

define dso_local i32 @"??H@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v76, align 4
  store i32 %a1, ptr %v77, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v77, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??M@YAHAEBUSide@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v80, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"??6@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v83, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?by_value@@YAHUSide@@AEBU1@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  store ptr %a1, ptr %v86, align 8
  store i32 %a2, ptr %v87, align 4
  %t0 = load i32, ptr %v85, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %v86, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v87, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?refers@@YAHAEBUEnds@@00@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v133 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  store ptr %a1, ptr %v134, align 8
  store ptr %a2, ptr %v135, align 8
  ret i32 0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v147 = alloca i32, align 4
  %v148 = alloca i32, align 4
  %v149 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  store i32 %a1, ptr %v148, align 4
  store i32 %a2, ptr %v149, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v148, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v149, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v151 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v151, align 8
  %t0 = load ptr, ptr %v151, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v150 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v150, align 8
  %t0 = load ptr, ptr %v150, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [12 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %v138 = alloca [12 x i8], align 4
  %v139 = alloca [16 x i8], align 4
  %v140 = alloca [2 x [12 x i8]], align 4
  %v141 = alloca [16 x i8], align 8
  %v142 = alloca ptr, align 8
  %v145 = alloca ptr, align 8
  %v146 = alloca [1 x i8], align 1
  %v152 = alloca i32, align 4
  %v153 = alloca ptr, align 8
  %v154 = alloca [4 x i8], align 1
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call i32 @"?next@@YAHXZ"()
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call i32 @"?three@@YAHHHH@Z"(i32 %t2, i32 %t1, i32 %t0)
  call void @"?is@@YAXHH@Z"(i32 %t3, i32 321)
  %t4 = call i32 @"?next@@YAHXZ"()
  %t5 = call i32 @"?next@@YAHXZ"()
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %v138, i32 %t6, i32 %t5, i32 %t4)
  %t8 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %v138)
  call void @"?is@@YAXHH@Z"(i32 %t8, i32 321)
  %t9 = call i32 @"?next@@YAHXZ"()
  %t10 = call i32 @"?next@@YAHXZ"()
  %t11 = call i32 @"?next@@YAHXZ"()
  %t12 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %m0, i32 %t11, i32 %t10, i32 %t9)
  %t13 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m0)
  call void @"?is@@YAXHH@Z"(i32 %t13, i32 321)
  %t14 = call ptr @"??0FromBase@@QEAA@XZ"(ptr %m1)
  %t15 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m1)
  call void @"?is@@YAXHH@Z"(i32 %t15, i32 321)
  %t16 = call i32 @"?next@@YAHXZ"()
  %t17 = call i32 @"?next@@YAHXZ"()
  %t18 = call i32 @"?next@@YAHXZ"()
  %t19 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %m2, i32 %t18, i32 %t17, i32 %t16)
  %t20 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m2)
  call void @"?is@@YAXHH@Z"(i32 %t20, i32 321)
  %t21 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v139)
  %t22 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %v139)
  %t23 = mul nsw i32 %t22, 10
  %t24 = getelementptr inbounds i8, ptr %v139, i64 12
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  call void @"?is@@YAXHH@Z"(i32 %t26, i32 3214)
  call void @llvm.memset.p0.i64(ptr align 4 %v140, i8 0, i64 24, i1 false)
  %t27 = call i32 @"?next@@YAHXZ"()
  %t28 = call i32 @"?next@@YAHXZ"()
  %t29 = call i32 @"?next@@YAHXZ"()
  %t30 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %v140, i32 %t29, i32 %t28, i32 %t27)
  %t31 = getelementptr inbounds i8, ptr %v140, i64 12
  %t32 = call i32 @"?next@@YAHXZ"()
  %t33 = call i32 @"?next@@YAHXZ"()
  %t34 = call i32 @"?next@@YAHXZ"()
  %t35 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %t31, i32 %t34, i32 %t33, i32 %t32)
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 12
  %t38 = getelementptr inbounds i8, ptr %v140, i64 %t37
  %t39 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %t38)
  %t40 = mul nsw i32 %t39, 1000
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 12
  %t43 = getelementptr inbounds i8, ptr %v140, i64 %t42
  %t44 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %t43)
  %t45 = add nsw i32 %t40, %t44
  call void @"?is@@YAXHH@Z"(i32 %t45, i32 321654)
  %t46 = call i32 @"?next@@YAHXZ"()
  %t47 = call i32 @"?next@@YAHXZ"()
  %t48 = call i32 @"?next@@YAHXZ"()
  %t49 = call i32 @"?left_out@@YAHHHH@Z"(i32 %t48, i32 %t47, i32 %t46)
  call void @"?is@@YAXHH@Z"(i32 %t49, i32 321)
  %t50 = call i32 @"?next@@YAHXZ"()
  %t51 = call i32 @"?next@@YAHXZ"()
  %t52 = call i32 @"?next@@YAHXZ"()
  %t53 = call i32 @"?left_out@@YAHHHH@Z"(i32 %t52, i32 %t51, i32 %t50)
  call void @"?is@@YAXHH@Z"(i32 %t53, i32 321)
  %t54 = call ptr @"?chosen@@YAP6AHHHH@ZXZ"()
  %t55 = call i32 @"?next@@YAHXZ"()
  %t56 = call i32 @"?next@@YAHXZ"()
  %t57 = call i32 @"?next@@YAHXZ"()
  %t58 = call i32 %t54(i32 %t57, i32 %t56, i32 %t55)
  call void @"?is@@YAXHH@Z"(i32 %t58, i32 432)
  %t59 = call i32 @"?next@@YAHXZ"()
  %t60 = call ptr @"??0Object@@QEAA@H@Z"(ptr %m3, i32 %t59)
  %t61 = call i32 @"?next@@YAHXZ"()
  %t62 = call i32 @"?next@@YAHXZ"()
  %t63 = call i32 @"?member@Object@@QEAAHHH@Z"(ptr %m3, i32 %t62, i32 %t61)
  call void @"?is@@YAXHH@Z"(i32 %t63, i32 132)
  %t64 = call i32 @"?next@@YAHXZ"()
  %t65 = call ptr @"??0Object@@QEAA@H@Z"(ptr %v141, i32 %t64)
  store ptr %v141, ptr %v142, align 8
  %t66 = load ptr, ptr %v142, align 8
  %t67 = call i32 @"?next@@YAHXZ"()
  %t68 = call i32 @"?next@@YAHXZ"()
  %t69 = load ptr, ptr %t66, align 8
  %t70 = getelementptr inbounds ptr, ptr %t69, i64 0
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call i32 %t71(ptr %t66, i32 %t68, i32 %t67)
  call void @"?is@@YAXHH@Z"(i32 %t72, i32 132)
  %t73 = call i32 @"?next@@YAHXZ"()
  %t74 = call ptr @"??0Object@@QEAA@H@Z"(ptr %m4, i32 %t73)
  %t75 = call i32 @"?next@@YAHXZ"()
  %t76 = call i32 @"?next@@YAHXZ"()
  %t77 = call i32 @"??RObject@@QEAAHHH@Z"(ptr %m4, i32 %t76, i32 %t75)
  call void @"?is@@YAXHH@Z"(i32 %t77, i32 132)
  %t78 = call i32 @"?next@@YAHXZ"()
  %t79 = call ptr @"??0Object@@QEAA@H@Z"(ptr %m5, i32 %t78)
  %t80 = call i32 @"?next@@YAHXZ"()
  %t81 = call i32 @"??HObject@@QEAAHH@Z"(ptr %m5, i32 %t80)
  call void @"?is@@YAXHH@Z"(i32 %t81, i32 12)
  %t82 = call i32 @"?next@@YAHXZ"()
  %t83 = call i32 @"?next@@YAHXZ"()
  %t84 = call i32 @"?no_object@Object@@SAHHH@Z"(i32 %t83, i32 %t82)
  call void @"?is@@YAXHH@Z"(i32 %t84, i32 21)
  store ptr @"?member@Object@@QEAAHHH@Z", ptr %v145, align 8
  %t85 = call i32 @"?next@@YAHXZ"()
  %t86 = call ptr @"??0Object@@QEAA@H@Z"(ptr %m6, i32 %t85)
  %t87 = load ptr, ptr %v145, align 8
  %t88 = call i32 @"?next@@YAHXZ"()
  %t89 = call i32 @"?next@@YAHXZ"()
  %t90 = call i32 %t87(ptr %m6, i32 %t89, i32 %t88)
  call void @"?is@@YAXHH@Z"(i32 %t90, i32 132)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v146, ptr align 1 %m7, i64 1, i1 false)
  %t91 = call i32 @"?next@@YAHXZ"()
  %t92 = call i32 @"?next@@YAHXZ"()
  %t93 = call i32 @"?next@@YAHXZ"()
  %t94 = call i32 @"lambda.0"(ptr %v146, i32 %t93, i32 %t92, i32 %t91)
  call void @"?is@@YAXHH@Z"(i32 %t94, i32 321)
  %t95 = call i32 @"?next@@YAHXZ"()
  %t96 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m8, i32 %t95)
  %t97 = load i32, ptr %m8, align 4
  %t98 = call i32 @"?next@@YAHXZ"()
  %t99 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m9, i32 %t98)
  %t100 = load i32, ptr %m9, align 4
  %t101 = call i32 @"??H@YAHUSide@@0@Z"(i32 %t100, i32 %t97)
  call void @"?is@@YAXHH@Z"(i32 %t101, i32 21)
  %t102 = call i32 @"?next@@YAHXZ"()
  %t103 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m10, i32 %t102)
  %t104 = call i32 @"?next@@YAHXZ"()
  %t105 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m11, i32 %t104)
  %t106 = call i32 @"??M@YAHAEBUSide@@0@Z"(ptr %m11, ptr %m10)
  call void @"?is@@YAXHH@Z"(i32 %t106, i32 21)
  %t107 = call i32 @"?next@@YAHXZ"()
  %t108 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m12, i32 %t107)
  %t109 = load i32, ptr %m12, align 4
  %t110 = call i32 @"?next@@YAHXZ"()
  %t111 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m13, i32 %t110)
  %t112 = load i32, ptr %m13, align 4
  %t113 = call i32 @"??H@YAHUSide@@0@Z"(i32 %t112, i32 %t109)
  call void @"?is@@YAXHH@Z"(i32 %t113, i32 21)
  %t114 = call i32 @"?next@@YAHXZ"()
  %t115 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m14, i32 %t114)
  %t116 = load i32, ptr %m14, align 4
  %t117 = call i32 @"?next@@YAHXZ"()
  %t118 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m15, i32 %t117)
  %t119 = load i32, ptr %m15, align 4
  %t120 = call i32 @"??6@YAHUSide@@0@Z"(i32 %t119, i32 %t116)
  call void @"?is@@YAXHH@Z"(i32 %t120, i32 21)
  %t121 = call i32 @"?next@@YAHXZ"()
  %t122 = call i32 @"?next@@YAHXZ"()
  %t123 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m16, i32 %t122)
  %t124 = call i32 @"?next@@YAHXZ"()
  %t125 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m17, i32 %t124)
  %t126 = load i32, ptr %m17, align 4
  %t127 = call i32 @"?by_value@@YAHUSide@@AEBU1@H@Z"(i32 %t126, ptr %m16, i32 %t121)
  call void @"?is@@YAXHH@Z"(i32 %t127, i32 321)
  %t128 = call i32 @"?next@@YAHXZ"()
  %t129 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m18, i32 %t128)
  %t130 = load i32, ptr %m18, align 4
  %t131 = call i32 @"?next@@YAHXZ"()
  %t132 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m19, i32 %t131)
  %t133 = load i32, ptr %m19, align 4
  %t134 = call i32 @"?next@@YAHXZ"()
  %t135 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m20, i32 %t134)
  %t136 = load i32, ptr %m20, align 4
  %t137 = call i32 @"??$of_pack@USide@@U1@U1@@@YAHUSide@@00@Z"(i32 %t136, i32 %t133, i32 %t130)
  call void @"?is@@YAXHH@Z"(i32 %t137, i32 321)
  %t138 = call i32 @"??$pattern@$09$0BE@@@YAHXZ"()
  call void @"?is@@YAXHH@Z"(i32 %t138, i32 1521)
  %t139 = call i32 @"?next@@YAHXZ"()
  store i32 %t139, ptr %m21, align 4
  %t140 = call i32 @"?next@@YAHXZ"()
  store i32 %t140, ptr %m22, align 4
  call void @"??$make@UTriple@@HH@@YA?AUTriple@@$$QEAH0@Z"(ptr sret([12 x i8]) align 4 %m23, ptr %m22, ptr %m21)
  %t141 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m23)
  call void @"?is@@YAXHH@Z"(i32 %t141, i32 213)
  %t142 = call i32 @"?next@@YAHXZ"()
  %t143 = call i32 @"?next@@YAHXZ"()
  store i32 %t143, ptr %m25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m24, ptr align 4 %m25, i64 4, i1 false)
  %t144 = load i32, ptr %m24, align 4
  %t145 = call i32 @"?next@@YAHXZ"()
  store i32 %t145, ptr %m27, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m26, ptr align 4 %m27, i64 4, i1 false)
  %t146 = load i32, ptr %m26, align 4
  %t147 = call i32 @"??$two_lambdas@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??1@YAHXZ@H@Z"(i32 %t146, i32 %t144, i32 %t142)
  call void @"?is@@YAXHH@Z"(i32 %t147, i32 321)
  store i32 0, ptr %v152, align 4
  %t148 = load i32, ptr %v152, align 4
  %t149 = mul nsw i32 %t148, 10
  %t150 = add nsw i32 %t149, 3
  store i32 %t150, ptr %v152, align 4
  %t151 = load i32, ptr %v152, align 4
  %t152 = load i32, ptr %v152, align 4
  %t153 = mul nsw i32 %t152, 10
  %t154 = add nsw i32 %t153, 2
  store i32 %t154, ptr %v152, align 4
  %t155 = load i32, ptr %v152, align 4
  %t156 = load i32, ptr %v152, align 4
  %t157 = mul nsw i32 %t156, 10
  %t158 = add nsw i32 %t157, 1
  store i32 %t158, ptr %v152, align 4
  %t159 = load i32, ptr %v152, align 4
  %t160 = call i32 (i32, ...) @"?any_number@@YAHHZZ"(i32 %t159, i32 %t155, i32 %t151)
  %t161 = load i32, ptr %v152, align 4
  call void @"?is@@YAXHH@Z"(i32 %t161, i32 321)
  %t162 = call i32 @"?next@@YAHXZ"()
  %t163 = call i32 @"?next@@YAHXZ"()
  %t164 = call ptr @"??2Allocated@@SAPEAX_KHH@Z"(i64 4, i32 %t163, i32 %t162)
  %t165 = call i32 @"?next@@YAHXZ"()
  %t166 = call i32 @"?next@@YAHXZ"()
  %t167 = call ptr @"??0Allocated@@QEAA@HH@Z"(ptr %t164, i32 %t166, i32 %t165)
  store ptr %t164, ptr %v153, align 8
  %t168 = load i32, ptr @"?given@Allocated@@2HA", align 4
  %t169 = mul nsw i32 %t168, 100
  %t170 = load ptr, ptr %v153, align 8
  %t171 = load i32, ptr %t170, align 4
  %t172 = add nsw i32 %t169, %t171
  call void @"?is@@YAXHH@Z"(i32 %t172, i32 2143)
  store i32 0, ptr %v152, align 4
  %t173 = load i32, ptr %v152, align 4
  %t174 = mul nsw i32 %t173, 10
  %t175 = add nsw i32 %t174, 1
  store i32 %t175, ptr %v152, align 4
  %t176 = load i32, ptr %v152, align 4
  %t177 = mul nsw i32 %t176, 10
  %t178 = add nsw i32 %t177, 2
  store i32 %t178, ptr %v152, align 4
  %t179 = load i32, ptr %v152, align 4
  %t180 = mul nsw i32 %t179, 10
  %t181 = add nsw i32 %t180, 3
  store i32 %t181, ptr %v152, align 4
  %t182 = sext i32 4 to i64
  %t183 = call ptr @"memset"(ptr %v154, i32 0, i64 %t182)
  %t184 = load i32, ptr %v152, align 4
  %t185 = sext i32 3 to i64
  %t186 = getelementptr inbounds i8, ptr %v154, i64 %t185
  %t187 = load i8, ptr %t186, align 1
  %t188 = sext i8 %t187 to i32
  %t189 = add nsw i32 %t184, %t188
  call void @"?is@@YAXHH@Z"(i32 %t189, i32 123)
  %t190 = call ptr @"??0Ends@@QEAA@H@Z"(ptr %m28, i32 3)
  %t191 = call ptr @"??0Ends@@QEAA@H@Z"(ptr %m29, i32 2)
  %t192 = call ptr @"??0Ends@@QEAA@H@Z"(ptr %m30, i32 1)
  %t193 = call i32 @"?refers@@YAHAEBUEnds@@00@Z"(ptr %m30, ptr %m29, ptr %m28)
  call void @"??1Ends@@QEAA@XZ"(ptr %m30)
  call void @"??1Ends@@QEAA@XZ"(ptr %m29)
  call void @"??1Ends@@QEAA@XZ"(ptr %m28)
  %t194 = load i32, ptr @"?ended@@3HA", align 4
  call void @"?is@@YAXHH@Z"(i32 %t194, i32 123)
  %t195 = call i32 @"?next@@YAHXZ"()
  %t196 = call i32 @"?next@@YAHXZ"()
  %t197 = call i32 @"?next@@YAHXZ"()
  %t198 = call i32 @"?three@@YAHHHH@Z"(i32 0, i32 %t197, i32 %t196)
  %t199 = srem i32 %t198, 10
  %t200 = call i32 @"?next@@YAHXZ"()
  %t201 = call i32 @"?three@@YAHHHH@Z"(i32 %t200, i32 %t199, i32 %t195)
  call void @"?is@@YAXHH@Z"(i32 %t201, i32 421)
  %t202 = load i32, ptr @"?right@@3HA", align 4
  ret i32 %t202
}

define linkonce_odr dso_local ptr @"??0Triple@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  store i32 %a2, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v23, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load i32, ptr %v24, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Triple@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?value@Triple@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"?value@Triple@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0FromBase@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?next@@YAHXZ"()
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %t0, i32 %t3, i32 %t2, i32 %t1)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FromBase@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = call i32 @"?next@@YAHXZ"()
  %t5 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %t1, i32 %t4, i32 %t3, i32 %t2)
  %t6 = getelementptr inbounds i8, ptr %t1, i64 12
  %t7 = call i32 @"?next@@YAHXZ"()
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Holder@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Object@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Object@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v55, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Object@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?member@Object@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v57, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v58, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?member@Object@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RObject@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  store i32 %a1, ptr %v67, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v66, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v67, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??RObject@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??HObject@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v69, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??HObject@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?no_object@Object@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  store i32 %a1, ptr %v64, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v64, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?no_object@Object@@SAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Side@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v74, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v74, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Side@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_pack@USide@@U1@U1@@@YAHUSide@@00@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v157 = alloca [4 x i8], align 4
  %v158 = alloca [4 x i8], align 4
  %v159 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v157, align 4
  store i32 %a1, ptr %v158, align 4
  store i32 %a2, ptr %v159, align 4
  %t0 = load i32, ptr %v159, align 4
  %t1 = load i32, ptr %v158, align 4
  %t2 = load i32, ptr %v157, align 4
  %t3 = call i32 @"?three@@YAHHHH@Z"(i32 %t2, i32 %t1, i32 %t0)
  ret i32 %t3
}

$"??$of_pack@USide@@U1@U1@@@YAHUSide@@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pattern@$09$0BE@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call i32 @"?next@@YAHXZ"()
  %t2 = add nsw i32 20, %t1
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = add nsw i32 10, %t3
  %t5 = call i32 @"?left_out@@YAHHHH@Z"(i32 %t4, i32 %t2, i32 %t0)
  ret i32 %t5
}

$"??$pattern@$09$0BE@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??$make@UTriple@@HH@@YA?AUTriple@@$$QEAH0@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v157 = alloca ptr, align 8
  %v158 = alloca ptr, align 8
  store ptr %a0, ptr %v157, align 8
  store ptr %a1, ptr %v158, align 8
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = load ptr, ptr %v158, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v157, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %ret, i32 %t4, i32 %t2, i32 %t0)
  ret void
}

$"??$make@UTriple@@HH@@YA?AUTriple@@$$QEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$two_lambdas@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??1@YAHXZ@H@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v104, align 4
  store i32 %a2, ptr %v105, align 4
  %t0 = call i32 @"lambda.2"(ptr %v103)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"lambda.1"(ptr %v104)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v105, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$two_lambdas@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??1@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Allocated@@SAPEAX_KHH@Z"(i64 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v116 = alloca i64, align 8
  %v117 = alloca i32, align 4
  %v118 = alloca i32, align 4
  store i64 %a0, ptr %v116, align 8
  store i32 %a1, ptr %v117, align 4
  store i32 %a2, ptr %v118, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v118, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?given@Allocated@@2HA", align 4
  ret ptr @"?memory@Allocated@@2PADA"
}

$"??2Allocated@@SAPEAX_KHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Allocated@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v113, align 4
  store i32 %a1, ptr %v114, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v113, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v114, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Allocated@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ends@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v130 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v130, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v130, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ends@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Ends@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ends@@QEAA@XZ" = comdat any

@"??_7Object@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?in_table@Object@@UEAAHHH@Z"], comdat, align 8

$"??_7Object@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?in_table@Object@@UEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v60, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v61, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"?in_table@Object@@UEAAHHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local ptr @"memset"(ptr, i32, i64)

