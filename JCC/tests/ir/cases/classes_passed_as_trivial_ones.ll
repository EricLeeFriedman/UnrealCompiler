target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?through@n0@@3P6AHUShared@1@@ZEA" = dso_local global <{ ptr }> <{ ptr @"?one@n0@@YAHUShared@1@@Z" }>, align 8

define dso_local i32 @"?one@n0@@YAHUShared@1@@Z"(i64 %a0) {
L0:
  %v87 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v87)
  ret i32 %t1
}

define dso_local i32 @"?two@n0@@YAHUHolds@1@UShared@1@@Z"(i64 %a0, i64 %a1) {
L0:
  %v89 = alloca [8 x i8], align 8
  %v90 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v89, align 8
  store i64 %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v90, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v89)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v90)
  ret i32 %t5
}

define dso_local i32 @"?three@n0@@YAHUEnds@1@@Z"(ptr %a0) {
L0:
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??1Ends@n0@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

define dso_local i32 @"?four@n0@@YAHUNot@1@@Z"(ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?five@n0@@YAHU?$Box@H@1@U?$Box@F@1@@Z"(i32 %a0, i16 %a1) {
L0:
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca [2 x i8], align 2
  store i32 %a0, ptr %v96, align 4
  store i16 %a1, ptr %v97, align 2
  %t0 = load i32, ptr %v96, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i16, ptr %v97, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  call void @"??1?$Box@H@n0@@QEAA@XZ"(ptr %v96)
  call void @"??1?$Box@F@n0@@QEAA@XZ"(ptr %v97)
  ret i32 %t4
}

define dso_local i32 @"?six@n0@@YAHUBig@1@@Z"(ptr %a0) {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v99, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = load ptr, ptr %v99, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load i64, ptr %t8, align 8
  %t10 = mul nsw i64 %t6, %t9
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t3, %t11
  call void @"??1Big@n0@@QEAA@XZ"(ptr %a0)
  ret i32 %t12
}

define dso_local i32 @"?seven@n0@@YAHUDerived@1@@Z"(i64 %a0) {
L0:
  %v101 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v101)
  ret i32 %t1
}

define dso_local i32 @"?eight@n0@@YAHTEither@1@@Z"(i32 %a0) {
L0:
  %v103 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  call void @"??1Either@n0@@QEAA@XZ"(ptr %v103)
  ret i32 %t0
}

define dso_local void @"?back@n0@@YA?AUShared@1@U21@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) {
L0:
  %v105 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v105, align 8
  %t0 = call ptr @"??0Shared@n0@@QEAA@$$QEAU01@@Z"(ptr %ret, ptr %v105)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v105)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i64 %a0) {
L0:
  %v123 = alloca ptr, align 8
  %v135 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v123, align 8
  store i64 %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v123, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v135, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v135)
  ret i32 %t5
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [2 x i8], align 2
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [2 x i8], align 2
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [24 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [8 x i8], align 8
  %m17 = alloca [8 x i8], align 8
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [8 x i8], align 8
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %m26 = alloca [8 x i8], align 8
  %v122 = alloca i32, align 4
  %v123 = alloca [8 x i8], align 8
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca [4 x i8], align 4
  %v126 = alloca [24 x i8], align 8
  %v127 = alloca [8 x i8], align 8
  %v128 = alloca [4 x i8], align 4
  %v129 = alloca [16 x i8], align 8
  %v130 = alloca [16 x i8], align 8
  %v131 = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  %v134 = alloca [8 x i8], align 8
  store i32 0, ptr %v122, align 4
  %t0 = call ptr @"??0Shared@n0@@QEAA@PEAH@Z"(ptr %v123, ptr %v122)
  %t1 = load i32, ptr %v122, align 4
  %t2 = call ptr @"??0Shared@n0@@QEAA@PEAH@Z"(ptr %m0, ptr %v122)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"?one@n0@@YAHUShared@1@@Z"(i64 %t3)
  %t5 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m1, ptr %v123)
  %t6 = load i64, ptr %m1, align 8
  %t7 = call i32 @"?one@n0@@YAHUShared@1@@Z"(i64 %t6)
  %t8 = call i32 @"??$printf@HHH@n0@@YAHPEBDHHH@Z"(ptr @.str.0, i32 %t7, i32 %t4, i32 %t1)
  %t9 = load i32, ptr %v122, align 4
  %t10 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m2, ptr %v123)
  %t11 = load i64, ptr %m2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m3, ptr %v123)
  %t13 = load i64, ptr %m3, align 8
  %t14 = call i32 @"?two@n0@@YAHUHolds@1@UShared@1@@Z"(i64 %t13, i64 %t11)
  %t15 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t14, i32 %t9)
  %t16 = load i32, ptr %v122, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m4, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m4, ptr %v123)
  %t18 = call i32 @"?three@n0@@YAHUEnds@1@@Z"(ptr %m4)
  %t19 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t18, i32 %t16)
  %t20 = call ptr @"??0Not@n0@@QEAA@H@Z"(ptr %m5, i32 3)
  %t21 = call i32 @"?four@n0@@YAHUNot@1@@Z"(ptr %m5)
  %t22 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t21)
  %t23 = call ptr @"??0Not@n0@@QEAA@H@Z"(ptr %v124, i32 5)
  %t24 = call ptr @"??0Not@n0@@QEAA@AEBU01@@Z"(ptr %m6, ptr %v124)
  %t25 = call i32 @"?four@n0@@YAHUNot@1@@Z"(ptr %m6)
  %t26 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t25)
  %t27 = trunc i32 8 to i16
  %t28 = call ptr @"??0?$Box@F@n0@@QEAA@F@Z"(ptr %m7, i16 %t27)
  %t29 = load i16, ptr %m7, align 2
  %t30 = call ptr @"??0?$Box@H@n0@@QEAA@H@Z"(ptr %m8, i32 7)
  %t31 = load i32, ptr %m8, align 4
  %t32 = call i32 @"?five@n0@@YAHU?$Box@H@1@U?$Box@F@1@@Z"(i32 %t31, i16 %t29)
  %t33 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t32)
  %t34 = call ptr @"??0?$Box@H@n0@@QEAA@H@Z"(ptr %v125, i32 20)
  %t35 = trunc i32 9 to i16
  %t36 = call ptr @"??0?$Box@F@n0@@QEAA@F@Z"(ptr %m9, i16 %t35)
  %t37 = load i16, ptr %m9, align 2
  %t38 = call ptr @"??0?$Box@H@n0@@QEAA@AEBU01@@Z"(ptr %m10, ptr %v125)
  %t39 = load i32, ptr %m10, align 4
  %t40 = call i32 @"?five@n0@@YAHU?$Box@H@1@U?$Box@F@1@@Z"(i32 %t39, i16 %t37)
  %t41 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t40)
  %t42 = call ptr @"??0Big@n0@@QEAA@PEAH@Z"(ptr %v126, ptr %v122)
  %t43 = load i32, ptr %v122, align 4
  %t44 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m11, ptr %v126)
  %t45 = getelementptr inbounds i8, ptr %m11, i64 8
  %t46 = getelementptr inbounds i8, ptr %v126, i64 8
  %t47 = load i64, ptr %t46, align 8
  store i64 %t47, ptr %t45, align 8
  %t48 = getelementptr inbounds i8, ptr %m11, i64 16
  %t49 = getelementptr inbounds i8, ptr %v126, i64 16
  %t50 = load i64, ptr %t49, align 8
  store i64 %t50, ptr %t48, align 8
  %t51 = call i32 @"?six@n0@@YAHUBig@1@@Z"(ptr %m11)
  %t52 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t51, i32 %t43)
  %t53 = call ptr @"??0Shared@n0@@QEAA@PEAH@Z"(ptr %v127, ptr %v122)
  %t54 = load i32, ptr %v122, align 4
  %t55 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m12, ptr %v127)
  %t56 = load i64, ptr %m12, align 8
  %t57 = call i32 @"?seven@n0@@YAHUDerived@1@@Z"(i64 %t56)
  %t58 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t57, i32 %t54)
  %t59 = call ptr @"??0Either@n0@@QEAA@H@Z"(ptr %v128, i32 4)
  %t60 = call ptr @"??0Either@n0@@QEAA@H@Z"(ptr %m13, i32 6)
  %t61 = load i32, ptr %m13, align 4
  %t62 = call i32 @"?eight@n0@@YAHTEither@1@@Z"(i32 %t61)
  %t63 = call ptr @"??0Either@n0@@QEAA@AEBT01@@Z"(ptr %m14, ptr %v128)
  %t64 = load i32, ptr %m14, align 4
  %t65 = call i32 @"?eight@n0@@YAHTEither@1@@Z"(i32 %t64)
  %t66 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t65, i32 %t62)
  %t67 = load i32, ptr %v122, align 4
  %t68 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m15, ptr %v123)
  %t69 = load i64, ptr %m15, align 8
  call void @"?back@n0@@YA?AUShared@1@U21@@Z"(ptr sret([8 x i8]) align 8 %m16, i64 %t69)
  %t70 = load ptr, ptr %m16, align 8
  %t71 = load i32, ptr %t70, align 4
  %t72 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t71, i32 %t67)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %m16)
  store ptr @"??_7Uses@n0@@6B@", ptr %v129, align 8
  %t73 = getelementptr inbounds i8, ptr %v129, i64 8
  store i32 1, ptr %t73, align 4
  store ptr @"??_7Uses@n0@@6B@", ptr %v130, align 8
  store ptr @"??_7More@n0@@6B@", ptr %v130, align 8
  %t74 = getelementptr inbounds i8, ptr %v130, i64 8
  store i32 2, ptr %t74, align 4
  store ptr %v130, ptr %v131, align 8
  %t75 = load i32, ptr %v122, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m17, i8 0, i64 8, i1 false)
  %t76 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m17, ptr %v123)
  %t77 = load i64, ptr %m17, align 8
  %t78 = call i32 @"?over@Uses@n0@@UEAAHUHolds@2@@Z"(ptr %v129, i64 %t77)
  %t79 = load ptr, ptr %v131, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m18, i8 0, i64 8, i1 false)
  %t80 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m18, ptr %v123)
  %t81 = load i64, ptr %m18, align 8
  %t82 = load ptr, ptr %t79, align 8
  %t83 = getelementptr inbounds ptr, ptr %t82, i64 0
  %t84 = load ptr, ptr %t83, align 8
  %t85 = call i32 %t84(ptr %t79, i64 %t81)
  %t86 = call ptr @"??0?$Box@H@n0@@QEAA@H@Z"(ptr %m19, i32 3)
  %t87 = load i32, ptr %m19, align 4
  %t88 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m20, ptr %v123)
  %t89 = load i64, ptr %m20, align 8
  %t90 = call i32 @"?take@Uses@n0@@QEBAHUShared@2@U?$Box@H@2@@Z"(ptr %v129, i64 %t89, i32 %t87)
  %t91 = call i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr @.str.3, i32 %t90, i32 %t85, i32 %t78, i32 %t75)
  %t92 = load i32, ptr %v122, align 4
  %t93 = load ptr, ptr @"?through@n0@@3P6AHUShared@1@@ZEA", align 8
  %t94 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m21, ptr %v123)
  %t95 = load i64, ptr %m21, align 8
  %t96 = call i32 %t93(i64 %t95)
  %t97 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t96, i32 %t92)
  store ptr @"??_9Uses@n0@@$BA@AA", ptr %v133, align 8
  %t98 = load i32, ptr %v122, align 4
  %t99 = load ptr, ptr %v131, align 8
  %t100 = load ptr, ptr %v133, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m22, i8 0, i64 8, i1 false)
  %t101 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m22, ptr %v123)
  %t102 = load i64, ptr %m22, align 8
  %t103 = call i32 %t100(ptr %t99, i64 %t102)
  %t104 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t103, i32 %t98)
  %t105 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %v134, ptr %v123)
  %t106 = load i32, ptr %v122, align 4
  %t107 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m23, ptr %v123)
  %t108 = load i64, ptr %m23, align 8
  %t109 = call i32 @"lambda.0"(ptr %v134, i64 %t108)
  %t110 = call i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t109, i32 %t106)
  %t111 = call ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %m25, ptr %v123)
  %t112 = load i64, ptr %m25, align 8
  call void @"?back@n0@@YA?AUShared@1@U21@@Z"(ptr sret([8 x i8]) align 8 %m24, i64 %t112)
  %t113 = load i64, ptr %m24, align 8
  call void @"?back@n0@@YA?AUShared@1@U21@@Z"(ptr sret([8 x i8]) align 8 %m26, i64 %t113)
  %t114 = call ptr @"??4Shared@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %v123, ptr %m26)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %m26)
  %t115 = load i32, ptr %v122, align 4
  %t116 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t115)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v134)
  call void @"??1Either@n0@@QEAA@XZ"(ptr %v128)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v127)
  call void @"??1Big@n0@@QEAA@XZ"(ptr %v126)
  call void @"??1?$Box@H@n0@@QEAA@XZ"(ptr %v125)
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v123)
  %t117 = load i32, ptr %v122, align 4
  %t118 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.2, i32 %t117)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v137 = alloca i32, align 4
  store i32 7, ptr %v137, align 4
  %t0 = load i32, ptr %v137, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v137, align 4
  %t4 = load i32, ptr %v137, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v137, align 4
  %t8 = load i32, ptr %v137, align 4
  ret i32 %t8
}

define linkonce_odr dso_local void @"??1Shared@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, -1
  store i32 %t6, ptr %t4, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Shared@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Ends@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L4
L3:
  %t6 = sub nsw i32 0, 1
  br label %L4
L4:
  %t7 = phi i32 [ %t5, %L2 ], [ %t6, %L3 ]
  %t8 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.4, i32 %t7)
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %t9)
  ret void
}

$"??1Ends@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Box@H@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.5, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Box@H@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Box@F@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.5, i32 %t2)
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Box@F@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Big@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %t1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1Big@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Either@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr @.str.6, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Either@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Shared@n0@@QEAA@$$QEAU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v29, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Shared@n0@@QEAA@$$QEAU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Shared@n0@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Shared@n0@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Shared@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Shared@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHH@n0@@YAHPEBDHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v139, align 4
  store i32 %a2, ptr %v140, align 4
  store i32 %a3, ptr %v141, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v139, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v140, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v141, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  ret i32 0
}

$"??$printf@HHH@n0@@YAHPEBDHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HH@n0@@YAHPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v139, align 4
  store i32 %a2, ptr %v140, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v139, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v140, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  ret i32 0
}

$"??$printf@HH@n0@@YAHPEBDHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Not@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  %t3 = call ptr @"??0User@n0@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Not@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n0@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v139, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v139, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n0@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Not@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v53, align 8
  %t3 = call ptr @"??0User@n0@@QEAA@AEBU01@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Not@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@F@n0@@QEAA@F@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v60, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %v60, align 2
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@F@n0@@QEAA@F@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Box@H@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Big@n0@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = call ptr @"??0Shared@n0@@QEAA@PEAH@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = sext i32 5 to i64
  store i64 %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  %t7 = sext i32 6 to i64
  store i64 %t7, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Big@n0@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Either@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v82, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Either@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Either@n0@@QEAA@AEBT01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v84, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Either@n0@@QEAA@AEBT01@@Z" = comdat any

define linkonce_odr dso_local i32 @"?over@Uses@n0@@UEAAHUHolds@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v113)
  ret i32 %t1
}

$"?over@Uses@n0@@UEAAHUHolds@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"?take@Uses@n0@@QEBAHUShared@2@U?$Box@H@2@@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v110 = alloca [8 x i8], align 8
  %v111 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v110, align 8
  store i32 %a1, ptr %v111, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v110, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v111, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v110)
  call void @"??1?$Box@H@n0@@QEAA@XZ"(ptr %v111)
  ret i32 %t7
}

$"?take@Uses@n0@@QEBAHUShared@2@U?$Box@H@2@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHH@n0@@YAHPEBDHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  %v142 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v139, align 4
  store i32 %a2, ptr %v140, align 4
  store i32 %a3, ptr %v141, align 4
  store i32 %a4, ptr %v142, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v139, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v140, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v141, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v142, align 4
  call void @"?say@n0@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@HHHH@n0@@YAHPEBDHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Shared@n0@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  br label %L2
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %t11, align 4
  br label %L4
L4:
  %t14 = load ptr, ptr %v31, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load ptr, ptr %this.addr, align 8
  store ptr %t15, ptr %t16, align 8
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??4Shared@n0@@QEAAAEAU01@AEBU01@@Z" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0User@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0User@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0User@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0User@n0@@QEAA@AEBU01@@Z" = comdat any

@"??_7Uses@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?over@Uses@n0@@UEAAHUHolds@2@@Z"], comdat, align 8

$"??_7Uses@n0@@6B@" = comdat any

@"??_7More@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?over@More@n0@@UEAAHUHolds@2@@Z"], comdat, align 8

$"??_7More@n0@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?over@More@n0@@UEAAHUHolds@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v117, align 8
  %t0 = load ptr, ptr %v117, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"??1Shared@n0@@QEAA@XZ"(ptr %v117)
  ret i32 %t2
}

$"?over@More@n0@@UEAAHUHolds@2@@Z" = comdat any

@.str.0 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"e%d \00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"b%d \00", align 1

@.str.6 = private unnamed_addr constant [5 x i8] c"u%d \00", align 1

$"??_9Uses@n0@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9Uses@n0@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

