target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 20, i32 19)
  store i64 %t0, ptr @"?ks@@3USL@@B", align 4
  ret void
}

@"?ks@@3USL@@B" = internal global [8 x i8] zeroinitializer, align 4

define linkonce_odr dso_local void @"??__Egs@@3USL@@A@@YAXXZ"() comdat {
L0:
  %t0 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 20, i32 45)
  store i64 %t0, ptr @"?gs@@3USL@@A", align 4
  ret void
}

$"??__Egs@@3USL@@A@@YAXXZ" = comdat any

$"?gs@@3USL@@A" = comdat any

@"?gs@@3USL@@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?ga@@3UA@@A", i8 0, i64 24, i1 false)
  store i32 5, ptr @"?ga@@3UA@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?ga@@3UA@@A", i64 4
  %t1 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 21, i32 5)
  store i64 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?ga@@3UA@@A", i64 12
  store i32 21, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?ga@@3UA@@A", i64 16
  store ptr @.str.0, ptr %t3, align 8
  ret void
}

@"?ga@@3UA@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  store i32 1, ptr @"?gb@@3UA@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?gb@@3UA@@A", i64 4
  %t1 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 3, i32 8)
  store i64 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?gb@@3UA@@A", i64 12
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?gb@@3UA@@A", i64 16
  store ptr @.str.1, ptr %t3, align 8
  ret void
}

@"?gb@@3UA@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gc@@3UC@@A", i8 0, i64 20, i1 false)
  %t0 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 21, i32 19)
  store i64 %t0, ptr @"?gc@@3UC@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?gc@@3UC@@A", i64 8
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %t1)
  ret void
}

@"?gc@@3UC@@A" = dso_local global [20 x i8] zeroinitializer, align 4

define dso_local i64 @"?arg@@YA?AUSL@@U1@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v55, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v55, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

define dso_local void @"?p@@YAXUSL@@@Z"(i64 %a0) {
L0:
  %v62 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v62, align 4
  %t0 = getelementptr inbounds i8, ptr %v62, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v62, align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t2, i32 %t1)
  ret void
}

define internal i64 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 30, i32 86)
  store i64 %t0, ptr %m0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [8 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [8 x i8], align 4
  %m15 = alloca [8 x i8], align 4
  %m16 = alloca [8 x i8], align 4
  %m17 = alloca [8 x i8], align 4
  %m18 = alloca [8 x i8], align 4
  %m19 = alloca [8 x i8], align 4
  %m20 = alloca [8 x i8], align 4
  %m21 = alloca [8 x i8], align 4
  %m22 = alloca [8 x i8], align 4
  %m23 = alloca [8 x i8], align 4
  %m24 = alloca [1 x i8], align 1
  %m25 = alloca [8 x i8], align 4
  %m26 = alloca [8 x i8], align 4
  %m27 = alloca [8 x i8], align 4
  %m28 = alloca [8 x i8], align 4
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [24 x i8], align 8
  %v67 = alloca [24 x i8], align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca [24 x i8], align 8
  %v70 = alloca [12 x i8], align 4
  %v71 = alloca [12 x i8], align 4
  %v72 = alloca [12 x i8], align 4
  %v73 = alloca [12 x i8], align 4
  %v74 = alloca [20 x i8], align 4
  %v75 = alloca [32 x i8], align 8
  %v76 = alloca [32 x i8], align 8
  %v77 = alloca [12 x i8], align 4
  %v78 = alloca [12 x i8], align 4
  %v79 = alloca [12 x i8], align 4
  %v80 = alloca [1 x i8], align 1
  %v84 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 24, i1 false)
  store i32 3, ptr %v65, align 4
  %t0 = getelementptr inbounds i8, ptr %v65, i64 4
  %t1 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 26, i32 3)
  store i64 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v65, i64 12
  store i32 26, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v65, i64 16
  store ptr @.str.3, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v65, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 8, i1 false)
  %t5 = load i64, ptr %m0, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t5)
  %t6 = getelementptr inbounds i8, ptr %v65, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %v65, i64 12
  %t9 = load i32, ptr %t8, align 4
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t9, ptr %t7)
  store i32 1, ptr %v66, align 4
  %t11 = getelementptr inbounds i8, ptr %v66, i64 4
  %t12 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 3, i32 8)
  store i64 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v66, i64 12
  store i32 3, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v66, i64 16
  store ptr @.str.5, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %v66, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t15, i64 8, i1 false)
  %t16 = load i64, ptr %m1, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t16)
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 24, i1 false)
  store i32 1, ptr %v67, align 4
  %t17 = getelementptr inbounds i8, ptr %v67, i64 4
  %t18 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 26, i32 62)
  store i64 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v67, i64 12
  store i32 26, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v67, i64 16
  store ptr @.str.6, ptr %t20, align 8
  %t21 = getelementptr inbounds i8, ptr %v67, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t21, i64 8, i1 false)
  %t22 = load i64, ptr %m2, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t22)
  %t23 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 8 %t23, i8 0, i64 24, i1 false)
  store i32 1, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 3, i32 8)
  store i64 %t25, ptr %t24, align 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 12
  store i32 3, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %t23, i64 16
  store ptr @.str.7, ptr %t27, align 8
  store ptr %t23, ptr %v68, align 8
  %t28 = load ptr, ptr %v68, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %t29, i64 8, i1 false)
  %t30 = load i64, ptr %m3, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t30)
  call void @llvm.memset.p0.i64(ptr align 8 %v69, i8 0, i64 24, i1 false)
  store i32 1, ptr %v69, align 4
  %t31 = getelementptr inbounds i8, ptr %v69, i64 4
  %t32 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 3, i32 8)
  store i64 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v69, i64 12
  store i32 3, ptr %t33, align 4
  %t34 = getelementptr inbounds i8, ptr %v69, i64 16
  store ptr @.str.8, ptr %t34, align 8
  %t35 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %t35, i64 8, i1 false)
  %t36 = load i64, ptr %m4, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t36)
  %t37 = getelementptr inbounds i8, ptr %v69, i64 16
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call i32 (ptr, ...) @"printf"(ptr @.str.9, ptr %t38)
  %t40 = call ptr @"??0B@@QEAA@XZ"(ptr %v70)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v70, i64 8, i1 false)
  %t41 = load i64, ptr %m5, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t41)
  %t42 = call ptr @"??0B@@QEAA@H@Z"(ptr %v71, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v71, i64 8, i1 false)
  %t43 = load i64, ptr %m6, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t43)
  %t44 = getelementptr inbounds i8, ptr %v71, i64 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t45)
  %t47 = call ptr @"??0B@@QEAA@D@Z"(ptr %v72, i8 99)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v72, i64 8, i1 false)
  %t48 = load i64, ptr %m7, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t48)
  %t49 = call ptr @"??0B@@QEAA@J@Z"(ptr %v73, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v73, i64 8, i1 false)
  %t50 = load i64, ptr %m8, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t50)
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 20, i1 false)
  %t51 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 28, i32 10)
  store i64 %t51, ptr %v74, align 4
  %t52 = getelementptr inbounds i8, ptr %v74, i64 8
  %t53 = call ptr @"??0B@@QEAA@XZ"(ptr %t52)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v74, i64 8, i1 false)
  %t54 = load i64, ptr %m9, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t54)
  %t55 = getelementptr inbounds i8, ptr %v74, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %t55, i64 8, i1 false)
  %t56 = load i64, ptr %m10, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t56)
  store i32 1, ptr %v75, align 4
  %t57 = getelementptr inbounds i8, ptr %v75, i64 4
  %t58 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 3, i32 8)
  store i64 %t58, ptr %t57, align 4
  %t59 = getelementptr inbounds i8, ptr %v75, i64 12
  store i32 3, ptr %t59, align 4
  %t60 = getelementptr inbounds i8, ptr %v75, i64 16
  store ptr @.str.11, ptr %t60, align 8
  %t61 = getelementptr inbounds i8, ptr %v75, i64 24
  store i32 14, ptr %t61, align 4
  %t62 = getelementptr inbounds i8, ptr %v75, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %t62, i64 8, i1 false)
  %t63 = load i64, ptr %m11, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t63)
  %t64 = getelementptr inbounds i8, ptr %v75, i64 24
  %t65 = load i32, ptr %t64, align 4
  %t66 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t65)
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 24, i1 false)
  store i32 1, ptr %v76, align 4
  %t67 = getelementptr inbounds i8, ptr %v76, i64 4
  %t68 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 28, i32 70)
  store i64 %t68, ptr %t67, align 4
  %t69 = getelementptr inbounds i8, ptr %v76, i64 12
  store i32 28, ptr %t69, align 4
  %t70 = getelementptr inbounds i8, ptr %v76, i64 16
  store ptr @.str.13, ptr %t70, align 8
  %t71 = getelementptr inbounds i8, ptr %v76, i64 24
  store i32 29, ptr %t71, align 4
  %t72 = getelementptr inbounds i8, ptr %v76, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %t72, i64 8, i1 false)
  %t73 = load i64, ptr %m12, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t73)
  %t74 = getelementptr inbounds i8, ptr %v76, i64 24
  %t75 = load i32, ptr %t74, align 4
  %t76 = call i32 (ptr, ...) @"printf"(ptr @.str.14, i32 %t75)
  %t77 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 17, i32 27)
  store i64 %t77, ptr %v77, align 4
  %t78 = getelementptr inbounds i8, ptr %v77, i64 8
  store i32 17, ptr %t78, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m13, ptr align 4 %v77, i64 8, i1 false)
  %t79 = load i64, ptr %m13, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t79)
  %t80 = getelementptr inbounds i8, ptr %v77, i64 8
  %t81 = load i32, ptr %t80, align 4
  %t82 = call i32 (ptr, ...) @"printf"(ptr @.str.15, i32 %t81)
  %t83 = call ptr @"??0?$E@H@@QEAA@H@Z"(ptr %v78, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 %v78, i64 8, i1 false)
  %t84 = load i64, ptr %m14, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t84)
  %t85 = getelementptr inbounds i8, ptr %v78, i64 8
  %t86 = load i32, ptr %t85, align 4
  %t87 = call i32 (ptr, ...) @"printf"(ptr @.str.16, i32 %t86)
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 12, i1 false)
  %t88 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 17, i32 27)
  store i64 %t88, ptr %v79, align 4
  %t89 = getelementptr inbounds i8, ptr %v79, i64 8
  store i32 17, ptr %t89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m15, ptr align 4 %v79, i64 8, i1 false)
  %t90 = load i64, ptr %m15, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t90)
  %t91 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 30, i32 5)
  store i64 %t91, ptr %m17, align 4
  %t92 = load i64, ptr %m17, align 4
  %t93 = call i64 @"?arg@@YA?AUSL@@U1@@Z"(i64 %t92)
  store i64 %t93, ptr %m16, align 4
  %t94 = load i64, ptr %m16, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t94)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 @"?ks@@3USL@@B", i64 8, i1 false)
  %t95 = load i64, ptr %m18, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t95)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 @"?gs@@3USL@@A", i64 8, i1 false)
  %t96 = load i64, ptr %m19, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t96)
  %t97 = getelementptr inbounds i8, ptr @"?ga@@3UA@@A", i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %t97, i64 8, i1 false)
  %t98 = load i64, ptr %m20, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t98)
  %t99 = getelementptr inbounds i8, ptr @"?gb@@3UA@@A", i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m21, ptr align 4 %t99, i64 8, i1 false)
  %t100 = load i64, ptr %m21, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t100)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 @"?gc@@3UC@@A", i64 8, i1 false)
  %t101 = load i64, ptr %m22, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t101)
  %t102 = getelementptr inbounds i8, ptr @"?gc@@3UC@@A", i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m23, ptr align 4 %t102, i64 8, i1 false)
  %t103 = load i64, ptr %m23, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t103)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v80, ptr align 1 %m24, i64 1, i1 false)
  %t104 = call i64 @"lambda.0"(ptr %v80)
  store i64 %t104, ptr %m25, align 4
  %t105 = load i64, ptr %m25, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t105)
  %t106 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 30, i32 115)
  store i64 %t106, ptr %v84, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m26, ptr align 4 %v84, i64 8, i1 false)
  %t107 = load i64, ptr %m26, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t107)
  call void @llvm.memset.p0.i64(ptr align 4 %m28, i8 0, i64 8, i1 false)
  %t108 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 30, i32 159)
  store i64 %t108, ptr %m28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m27, ptr align 4 %m28, i64 8, i1 false)
  %t109 = load i64, ptr %m27, align 4
  call void @"?p@@YAXUSL@@@Z"(i64 %t109)
  ret i32 0
}

define linkonce_odr dso_local i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"?cur@SL@@SA?AU1@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 7, i32 3)
  store i64 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 8, i32 3)
  store i64 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v34, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 10, i32 15)
  store i64 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 10, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$E@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i64 @"?cur@SL@@SA?AU1@HH@Z"(i32 18, i32 3)
  store i64 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 18, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$E@H@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Egs@@3USL@@A@@YAXXZ", ptr @"?gs@@3USL@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"%d:%d \00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"%d %s \00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.9 = private unnamed_addr constant [4 x i8] c"%s \00", align 1

@.str.10 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.12 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.13 = private unnamed_addr constant [4 x i8] c"run\00", align 1

@.str.14 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.15 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.16 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

