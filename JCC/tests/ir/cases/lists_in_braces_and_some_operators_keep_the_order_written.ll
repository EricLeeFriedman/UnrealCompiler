target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?drawn@@3HA" = dso_local global i32 0, align 4

@"?right@@3HA" = dso_local global i32 0, align 4

@"?steps@@3HA" = dso_local global i32 0, align 4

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

define dso_local i32 @"?sum@@YAHUPlain@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v45, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr %v45, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  %t12 = mul nsw i32 %t11, 1000
  %t13 = load ptr, ptr %v46, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v46, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t16, %t20
  %t22 = load ptr, ptr %v46, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t21, %t24
  ret i32 %t25
}

define dso_local i32 @"?first_then@@YAHUTriple@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v49, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"??6@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v65, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??5@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v68, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??Q@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v70, align 4
  store i32 %a1, ptr %v71, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v71, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??V@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v73, align 4
  store i32 %a1, ptr %v74, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v74, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??W@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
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

define dso_local i32 @"??J@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v80, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"??Y@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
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

define dso_local i32 @"??_3@YAHUSide@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = load i32, ptr %v85, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v86, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?step@@YAHH@Z"(i32 %a0) {
L0:
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  %t0 = load i32, ptr @"?steps@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v104, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?steps@@3HA", align 4
  %t4 = load i32, ptr %v104, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [4 x i8], align 4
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
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %v107 = alloca [12 x i8], align 4
  %v108 = alloca [12 x i8], align 4
  %v109 = alloca [12 x i8], align 4
  %v110 = alloca i8, align 1
  %t0 = call i32 @"?next@@YAHXZ"()
  %t1 = call i32 @"?next@@YAHXZ"()
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %v107, i32 %t0, i32 %t1, i32 %t2)
  %t4 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %v107)
  call void @"?is@@YAXHH@Z"(i32 %t4, i32 123)
  %t5 = call i32 @"?next@@YAHXZ"()
  %t6 = call i32 @"?next@@YAHXZ"()
  %t7 = call i32 @"?next@@YAHXZ"()
  %t8 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %v108, i32 %t5, i32 %t6, i32 %t7)
  %t9 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %v108)
  call void @"?is@@YAXHH@Z"(i32 %t9, i32 123)
  %t10 = call i32 @"?next@@YAHXZ"()
  %t11 = call i32 @"?next@@YAHXZ"()
  %t12 = call i32 @"?next@@YAHXZ"()
  %t13 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %m0, i32 %t10, i32 %t11, i32 %t12)
  %t14 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m0)
  call void @"?is@@YAXHH@Z"(i32 %t14, i32 123)
  %t15 = call ptr @"??0FromBase@@QEAA@XZ"(ptr %m1)
  %t16 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m1)
  call void @"?is@@YAXHH@Z"(i32 %t16, i32 123)
  %t17 = call i32 @"?next@@YAHXZ"()
  %t18 = call i32 @"?next@@YAHXZ"()
  %t19 = call i32 @"?next@@YAHXZ"()
  %t20 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %m2, i32 %t17, i32 %t18, i32 %t19)
  %t21 = call i32 @"?value@Triple@@QEBAHXZ"(ptr %m2)
  call void @"?is@@YAXHH@Z"(i32 %t21, i32 123)
  %t22 = call i32 @"?next@@YAHXZ"()
  %t23 = call i32 @"?next@@YAHXZ"()
  %t24 = call i32 @"?next@@YAHXZ"()
  %t25 = call ptr @"??0Defaults@@QEAA@HHH@Z"(ptr %m3, i32 %t22, i32 %t23, i32 %t24)
  %t26 = load i32, ptr %m3, align 4
  call void @"?is@@YAXHH@Z"(i32 %t26, i32 123)
  %t27 = call i32 @"?next@@YAHXZ"()
  %t28 = call i32 @"?next@@YAHXZ"()
  %t29 = call i32 @"?next@@YAHXZ"()
  %t30 = call i32 @"?next@@YAHXZ"()
  %t31 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %m4, i32 %t28, i32 %t29, i32 %t30)
  %t32 = call i32 @"?first_then@@YAHUTriple@@H@Z"(ptr %m4, i32 %t27)
  call void @"?is@@YAXHH@Z"(i32 %t32, i32 2341)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 12, i1 false)
  %t33 = call i32 @"?next@@YAHXZ"()
  store i32 %t33, ptr %m5, align 4
  %t34 = getelementptr inbounds i8, ptr %m5, i64 4
  %t35 = call i32 @"?next@@YAHXZ"()
  store i32 %t35, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %m5, i64 8
  %t37 = call i32 @"?next@@YAHXZ"()
  store i32 %t37, ptr %t36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 12, i1 false)
  %t38 = call i32 @"?next@@YAHXZ"()
  store i32 %t38, ptr %m6, align 4
  %t39 = getelementptr inbounds i8, ptr %m6, i64 4
  %t40 = call i32 @"?next@@YAHXZ"()
  store i32 %t40, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %m6, i64 8
  %t42 = call i32 @"?next@@YAHXZ"()
  store i32 %t42, ptr %t41, align 4
  %t43 = call i32 @"?sum@@YAHUPlain@@0@Z"(ptr %m6, ptr %m5)
  call void @"?is@@YAXHH@Z"(i32 %t43, i32 456123)
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 12, i1 false)
  %t44 = call i32 @"?next@@YAHXZ"()
  store i32 %t44, ptr %v109, align 4
  %t45 = getelementptr inbounds i8, ptr %v109, i64 4
  %t46 = call i32 @"?next@@YAHXZ"()
  store i32 %t46, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v109, i64 8
  %t48 = call i32 @"?next@@YAHXZ"()
  store i32 %t48, ptr %t47, align 4
  %t49 = load i32, ptr %v109, align 4
  %t50 = mul nsw i32 %t49, 100
  %t51 = getelementptr inbounds i8, ptr %v109, i64 4
  %t52 = load i32, ptr %t51, align 4
  %t53 = mul nsw i32 %t52, 10
  %t54 = add nsw i32 %t50, %t53
  %t55 = getelementptr inbounds i8, ptr %v109, i64 8
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t54, %t56
  call void @"?is@@YAXHH@Z"(i32 %t57, i32 123)
  %t58 = call i32 @"?next@@YAHXZ"()
  %t59 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m7, i32 %t58)
  %t60 = load i32, ptr %m7, align 4
  %t61 = call i32 @"?next@@YAHXZ"()
  %t62 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m8, i32 %t61)
  %t63 = load i32, ptr %m8, align 4
  %t64 = call i32 @"??6@YAHUSide@@0@Z"(i32 %t60, i32 %t63)
  call void @"?is@@YAXHH@Z"(i32 %t64, i32 12)
  %t65 = call i32 @"?next@@YAHXZ"()
  %t66 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m9, i32 %t65)
  %t67 = load i32, ptr %m9, align 4
  %t68 = call i32 @"?next@@YAHXZ"()
  %t69 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m10, i32 %t68)
  %t70 = load i32, ptr %m10, align 4
  %t71 = call i32 @"??5@YAHUSide@@0@Z"(i32 %t67, i32 %t70)
  call void @"?is@@YAXHH@Z"(i32 %t71, i32 12)
  %t72 = call i32 @"?next@@YAHXZ"()
  %t73 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m11, i32 %t72)
  %t74 = load i32, ptr %m11, align 4
  %t75 = call i32 @"?next@@YAHXZ"()
  %t76 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m12, i32 %t75)
  %t77 = load i32, ptr %m12, align 4
  %t78 = call i32 @"??Q@YAHUSide@@0@Z"(i32 %t74, i32 %t77)
  call void @"?is@@YAXHH@Z"(i32 %t78, i32 12)
  %t79 = call i32 @"?next@@YAHXZ"()
  %t80 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m13, i32 %t79)
  %t81 = load i32, ptr %m13, align 4
  %t82 = call i32 @"?next@@YAHXZ"()
  %t83 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m14, i32 %t82)
  %t84 = load i32, ptr %m14, align 4
  %t85 = call i32 @"??V@YAHUSide@@0@Z"(i32 %t81, i32 %t84)
  call void @"?is@@YAXHH@Z"(i32 %t85, i32 12)
  %t86 = call i32 @"?next@@YAHXZ"()
  %t87 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m15, i32 %t86)
  %t88 = load i32, ptr %m15, align 4
  %t89 = call i32 @"?next@@YAHXZ"()
  %t90 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m16, i32 %t89)
  %t91 = load i32, ptr %m16, align 4
  %t92 = call i32 @"??W@YAHUSide@@0@Z"(i32 %t88, i32 %t91)
  call void @"?is@@YAXHH@Z"(i32 %t92, i32 12)
  %t93 = call i32 @"?next@@YAHXZ"()
  %t94 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m17, i32 %t93)
  %t95 = load i32, ptr %m17, align 4
  %t96 = call i32 @"?next@@YAHXZ"()
  %t97 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m18, i32 %t96)
  %t98 = load i32, ptr %m18, align 4
  %t99 = call i32 @"??J@YAHUSide@@0@Z"(i32 %t95, i32 %t98)
  call void @"?is@@YAXHH@Z"(i32 %t99, i32 12)
  %t100 = call i32 @"?next@@YAHXZ"()
  %t101 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m19, i32 %t100)
  %t102 = call i32 @"?next@@YAHXZ"()
  %t103 = call i32 @"??ASide@@QEAAHH@Z"(ptr %m19, i32 %t102)
  call void @"?is@@YAXHH@Z"(i32 %t103, i32 12)
  %t104 = call i32 @"?next@@YAHXZ"()
  %t105 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m20, i32 %t104)
  %t106 = call i32 @"?next@@YAHXZ"()
  %t107 = call i32 @"??8Side@@QEAAHH@Z"(ptr %m20, i32 %t106)
  call void @"?is@@YAXHH@Z"(i32 %t107, i32 12)
  %t108 = call i32 @"?next@@YAHXZ"()
  %t109 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m21, i32 %t108)
  %t110 = call i32 @"?next@@YAHXZ"()
  %t111 = call i32 @"??4Side@@QEAAHH@Z"(ptr %m21, i32 %t110)
  call void @"?is@@YAXHH@Z"(i32 %t111, i32 12)
  %t112 = call i32 @"?next@@YAHXZ"()
  %t113 = call i32 @"?next@@YAHXZ"()
  %t114 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m22, i32 %t113)
  %t115 = call i32 @"??4Side@@QEAAHH@Z"(ptr %m22, i32 %t112)
  call void @"?is@@YAXHH@Z"(i32 %t115, i32 21)
  %t116 = call i32 @"?next@@YAHXZ"()
  %t117 = call i32 @"?next@@YAHXZ"()
  %t118 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m23, i32 %t117)
  %t119 = call i32 @"??ZSide@@QEAAHH@Z"(ptr %m23, i32 %t116)
  call void @"?is@@YAXHH@Z"(i32 %t119, i32 21)
  %t120 = call i32 @"?next@@YAHXZ"()
  %t121 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m24, i32 %t120)
  %t122 = load i32, ptr %m24, align 4
  %t123 = call i32 @"?next@@YAHXZ"()
  %t124 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m25, i32 %t123)
  %t125 = load i32, ptr %m25, align 4
  %t126 = call i32 @"??Y@YAHUSide@@0@Z"(i32 %t125, i32 %t122)
  call void @"?is@@YAXHH@Z"(i32 %t126, i32 21)
  %t127 = call i32 @"?next@@YAHXZ"()
  %t128 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m26, i32 %t127)
  %t129 = load i32, ptr %m26, align 4
  %t130 = call i32 @"?next@@YAHXZ"()
  %t131 = call ptr @"??0Side@@QEAA@H@Z"(ptr %m27, i32 %t130)
  %t132 = load i32, ptr %m27, align 4
  %t133 = call i32 @"??_3@YAHUSide@@0@Z"(i32 %t132, i32 %t129)
  call void @"?is@@YAXHH@Z"(i32 %t133, i32 21)
  %t134 = call i32 @"?next@@YAHXZ"()
  %t135 = mul nsw i32 %t134, 10
  %t136 = call i32 @"?next@@YAHXZ"()
  %t137 = add nsw i32 %t135, %t136
  call void @"?is@@YAXHH@Z"(i32 %t137, i32 12)
  %t138 = call i32 @"?step@@YAHH@Z"(i32 2)
  %t139 = call ptr @"??0Same@@QEAA@H@Z"(ptr %m28, i32 %t138)
  %t140 = call i32 @"?step@@YAHH@Z"(i32 1)
  %t141 = call ptr @"??0Same@@QEAA@H@Z"(ptr %m29, i32 %t140)
  %t142 = call zeroext i1 @"??8@YA_NAEBUSame@@0@Z"(ptr %m29, ptr %m28)
  %t143 = zext i1 %t142 to i8
  store i8 %t143, ptr %v110, align 1
  %t144 = load i32, ptr @"?steps@@3HA", align 4
  %t145 = mul nsw i32 %t144, 10
  %t146 = load i8, ptr %v110, align 1
  %t147 = trunc i8 %t146 to i1
  %t148 = zext i1 %t147 to i32
  %t149 = add nsw i32 %t145, %t148
  call void @"?is@@YAXHH@Z"(i32 %t149, i32 210)
  store i32 0, ptr @"?steps@@3HA", align 4
  %t150 = call i32 @"?step@@YAHH@Z"(i32 1)
  %t151 = call ptr @"??0SameMember@@QEAA@H@Z"(ptr %m30, i32 %t150)
  %t152 = call i32 @"?step@@YAHH@Z"(i32 2)
  %t153 = call ptr @"??0SameMember@@QEAA@H@Z"(ptr %m31, i32 %t152)
  %t154 = call zeroext i1 @"??8SameMember@@QEBA_NAEBU0@@Z"(ptr %m30, ptr %m31)
  %t155 = zext i1 %t154 to i8
  store i8 %t155, ptr %v110, align 1
  %t156 = load i32, ptr @"?steps@@3HA", align 4
  %t157 = mul nsw i32 %t156, 10
  %t158 = load i8, ptr %v110, align 1
  %t159 = trunc i8 %t158 to i1
  %t160 = zext i1 %t159 to i32
  %t161 = add nsw i32 %t157, %t160
  call void @"?is@@YAXHH@Z"(i32 %t161, i32 120)
  %t162 = load i32, ptr @"?right@@3HA", align 4
  ret i32 %t162
}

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

define linkonce_odr dso_local ptr @"??0FromBase@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?next@@YAHXZ"()
  %t2 = call i32 @"?next@@YAHXZ"()
  %t3 = call i32 @"?next@@YAHXZ"()
  %t4 = call ptr @"??0Triple@@QEAA@HHH@Z"(ptr %t0, i32 %t1, i32 %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FromBase@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Defaults@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  store i32 %a2, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v37, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v38, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Defaults@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Side@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v54, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Side@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??ASide@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v56, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??ASide@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??8Side@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v58, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??8Side@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??4Side@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v60, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??4Side@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??ZSide@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v62, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??ZSide@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Same@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v91, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v91, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Same@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUSame@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load ptr, ptr %v93, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NAEBUSame@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0SameMember@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0SameMember@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8SameMember@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v101, align 8
  %t0 = load ptr, ptr %v101, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8SameMember@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

