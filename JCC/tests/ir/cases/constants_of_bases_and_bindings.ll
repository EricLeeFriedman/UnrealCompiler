target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v118 = alloca i32, align 4
  store i32 0, ptr %v118, align 4
  %t0 = load i32, ptr %v118, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = icmp ne i32 502, 502
  %t3 = zext i1 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v118, align 4
  %t5 = load i32, ptr %v118, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = call i32 @"?through_references@@YAHXZ"()
  %t8 = icmp ne i32 %t7, 502
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v118, align 4
  %t11 = load i32, ptr %v118, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = icmp ne i32 502, 502
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v118, align 4
  %t16 = load i32, ptr %v118, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = call i32 @"?through_parameters@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 502
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v118, align 4
  %t22 = load i32, ptr %v118, align 4
  %t23 = mul nsw i32 %t22, 2
  %t24 = icmp ne i32 405, 405
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v118, align 4
  %t27 = load i32, ptr %v118, align 4
  %t28 = mul nsw i32 %t27, 2
  %t29 = call i32 @"?copy_of_base@@YAHXZ"()
  %t30 = icmp ne i32 %t29, 405
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t28, %t31
  store i32 %t32, ptr %v118, align 4
  %t33 = load i32, ptr %v118, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = icmp ne i32 7062, 7062
  %t36 = zext i1 %t35 to i32
  %t37 = add nsw i32 %t34, %t36
  store i32 %t37, ptr %v118, align 4
  %t38 = load i32, ptr %v118, align 4
  %t39 = mul nsw i32 %t38, 2
  %t40 = call i32 @"?exchanged@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 7062
  %t42 = zext i1 %t41 to i32
  %t43 = add nsw i32 %t39, %t42
  store i32 %t43, ptr %v118, align 4
  %t44 = load i32, ptr %v118, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = icmp ne i32 33, 33
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v118, align 4
  %t49 = load i32, ptr %v118, align 4
  %t50 = mul nsw i32 %t49, 2
  %t51 = call i32 @"?cast_to_base@@YAHXZ"()
  %t52 = icmp ne i32 %t51, 33
  %t53 = zext i1 %t52 to i32
  %t54 = add nsw i32 %t50, %t53
  store i32 %t54, ptr %v118, align 4
  %t55 = load i32, ptr %v118, align 4
  %t56 = mul nsw i32 %t55, 2
  %t57 = icmp ne i32 5, 5
  %t58 = zext i1 %t57 to i32
  %t59 = add nsw i32 %t56, %t58
  store i32 %t59, ptr %v118, align 4
  %t60 = load i32, ptr %v118, align 4
  %t61 = mul nsw i32 %t60, 2
  %t62 = call i32 @"?from_a_number@@YAHXZ"()
  %t63 = icmp ne i32 %t62, 5
  %t64 = zext i1 %t63 to i32
  %t65 = add nsw i32 %t61, %t64
  store i32 %t65, ptr %v118, align 4
  %t66 = load i32, ptr %v118, align 4
  %t67 = mul nsw i32 %t66, 2
  %t68 = icmp ne i32 1797, 1797
  %t69 = zext i1 %t68 to i32
  %t70 = add nsw i32 %t67, %t69
  store i32 %t70, ptr %v118, align 4
  %t71 = load i32, ptr %v118, align 4
  %t72 = mul nsw i32 %t71, 2
  %t73 = call i32 @"?bound@@YAHXZ"()
  %t74 = icmp ne i32 %t73, 1797
  %t75 = zext i1 %t74 to i32
  %t76 = add nsw i32 %t72, %t75
  store i32 %t76, ptr %v118, align 4
  %t77 = load i32, ptr %v118, align 4
  %t78 = mul nsw i32 %t77, 2
  %t79 = icmp ne i32 1532, 1532
  %t80 = zext i1 %t79 to i32
  %t81 = add nsw i32 %t78, %t80
  store i32 %t81, ptr %v118, align 4
  %t82 = load i32, ptr %v118, align 4
  %t83 = mul nsw i32 %t82, 2
  %t84 = call i32 @"?bound_array@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 1532
  %t86 = zext i1 %t85 to i32
  %t87 = add nsw i32 %t83, %t86
  store i32 %t87, ptr %v118, align 4
  %t88 = load i32, ptr %v118, align 4
  %t89 = mul nsw i32 %t88, 2
  %t90 = icmp ne i32 11, 11
  %t91 = zext i1 %t90 to i32
  %t92 = add nsw i32 %t89, %t91
  store i32 %t92, ptr %v118, align 4
  %t93 = load i32, ptr %v118, align 4
  %t94 = mul nsw i32 %t93, 2
  %t95 = call i32 @"?bound_base@@YAHXZ"()
  %t96 = icmp ne i32 %t95, 11
  %t97 = zext i1 %t96 to i32
  %t98 = add nsw i32 %t94, %t97
  store i32 %t98, ptr %v118, align 4
  %t99 = load i32, ptr %v118, align 4
  %t100 = mul nsw i32 %t99, 2
  %t101 = icmp ne i32 663, 663
  %t102 = zext i1 %t101 to i32
  %t103 = add nsw i32 %t100, %t102
  store i32 %t103, ptr %v118, align 4
  %t104 = load i32, ptr %v118, align 4
  %t105 = mul nsw i32 %t104, 2
  %t106 = call i32 @"?bound_mixed@@YAHXZ"()
  %t107 = icmp ne i32 %t106, 663
  %t108 = zext i1 %t107 to i32
  %t109 = add nsw i32 %t105, %t108
  store i32 %t109, ptr %v118, align 4
  %t110 = load i32, ptr %v118, align 4
  %t111 = mul nsw i32 %t110, 2
  %t112 = icmp ne i32 5, 5
  %t113 = zext i1 %t112 to i32
  %t114 = add nsw i32 %t111, %t113
  store i32 %t114, ptr %v118, align 4
  %t115 = load i32, ptr %v118, align 4
  %t116 = mul nsw i32 %t115, 2
  %t117 = call i32 @"?bound_later@@YAHXZ"()
  %t118 = icmp ne i32 %t117, 5
  %t119 = zext i1 %t118 to i32
  %t120 = add nsw i32 %t116, %t119
  store i32 %t120, ptr %v118, align 4
  %t121 = load i32, ptr %v118, align 4
  %t122 = mul nsw i32 %t121, 2
  %t123 = icmp ne i32 68, 68
  %t124 = zext i1 %t123 to i32
  %t125 = add nsw i32 %t122, %t124
  store i32 %t125, ptr %v118, align 4
  %t126 = load i32, ptr %v118, align 4
  %t127 = mul nsw i32 %t126, 2
  %t128 = call i32 @"?bound_in_loop@@YAHXZ"()
  %t129 = icmp ne i32 %t128, 68
  %t130 = zext i1 %t129 to i32
  %t131 = add nsw i32 %t127, %t130
  store i32 %t131, ptr %v118, align 4
  %t132 = load i32, ptr %v118, align 4
  ret i32 %t132
}

define linkonce_odr dso_local i32 @"?through_references@@YAHXZ"() comdat {
L0:
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v34, i32 1)
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %v35, i32 5)
  store ptr %v34, ptr %v36, align 8
  store ptr %v35, ptr %v37, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t2, i64 4, i1 false)
  %t4 = load i32, ptr %v34, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v34, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"?through_references@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?through_parameters@@YAHXZ"() comdat {
L0:
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v42, i32 1)
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %v43, i32 5)
  call void @"?assign@@YAXAEAUA@@AEBU1@@Z"(ptr %v42, ptr %v43)
  %t2 = load i32, ptr %v42, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = getelementptr inbounds i8, ptr %v42, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?through_parameters@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?copy_of_base@@YAHXZ"() comdat {
L0:
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v45, i32 5)
  store ptr %v45, ptr %v46, align 8
  %t1 = load ptr, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 %t1, i64 4, i1 false)
  %t2 = sext i32 100 to i64
  %t3 = mul i64 4, %t2
  %t4 = load i32, ptr %v47, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t3, %t5
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"?copy_of_base@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?exchanged@@YAHXZ"() comdat {
L0:
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v55, i32 5)
  %t1 = call ptr @"??0D@@QEAA@H@Z"(ptr %v56, i32 6)
  store ptr %v55, ptr %v57, align 8
  store ptr %v56, ptr %v58, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load ptr, ptr %v57, align 8
  call void @"??$exchange@UA@@@@YAXAEAUA@@0@Z"(ptr %t3, ptr %t2)
  %t4 = load i32, ptr %v55, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = getelementptr inbounds i8, ptr %v55, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr %v56, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v56, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

$"?exchanged@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?cast_to_base@@YAHXZ"() comdat {
L0:
  %v60 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v60, i32 4)
  store i32 3, ptr %v60, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v60, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?cast_to_base@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?from_a_number@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v62, i32 6)
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v62, ptr align 4 %m0, i64 4, i1 false)
  %t2 = load i32, ptr %v62, align 4
  ret i32 %t2
}

$"?from_a_number@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound@@YAHXZ"() comdat {
L0:
  %v64 = alloca [8 x i8], align 4
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 8, i1 false)
  store i32 1, ptr %v64, align 4
  %t0 = getelementptr inbounds i8, ptr %v64, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %v64, ptr %v65, align 8
  %t1 = load ptr, ptr %v65, align 8
  store ptr %t1, ptr %v66, align 8
  %t2 = load ptr, ptr %v65, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v67, align 8
  %t4 = load ptr, ptr %v67, align 8
  store i32 7, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %v64, i64 8, i1 false)
  store ptr %v68, ptr %v69, align 8
  %t5 = getelementptr inbounds i8, ptr %v68, i64 4
  store ptr %t5, ptr %v70, align 8
  %t6 = load ptr, ptr %v69, align 8
  store i32 9, ptr %t6, align 4
  %t7 = load i32, ptr %v64, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = getelementptr inbounds i8, ptr %v64, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load ptr, ptr %v69, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v70, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

$"?bound@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound_array@@YAHXZ"() comdat {
L0:
  %v72 = alloca [2 x i32], align 4
  %v73 = alloca [2 x i32], align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 8, i1 false)
  store i32 1, ptr %v72, align 4
  %t0 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v73, ptr align 4 %v72, i64 8, i1 false)
  store ptr %v73, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %v73, i64 4
  store ptr %t1, ptr %v75, align 8
  store ptr %v72, ptr %v76, align 8
  %t2 = load ptr, ptr %v76, align 8
  store ptr %t2, ptr %v77, align 8
  %t3 = load ptr, ptr %v76, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store ptr %t4, ptr %v78, align 8
  %t5 = load ptr, ptr %v78, align 8
  store i32 5, ptr %t5, align 4
  %t6 = load ptr, ptr %v74, align 8
  store i32 3, ptr %t6, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v72, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v72, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr %v74, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr %v75, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"?bound_array@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound_base@@YAHXZ"() comdat {
L0:
  %v80 = alloca [8 x i8], align 4
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 8, i1 false)
  store i32 1, ptr %v80, align 4
  %t0 = getelementptr inbounds i8, ptr %v80, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %v80, ptr %v81, align 8
  %t1 = load ptr, ptr %v81, align 8
  store ptr %t1, ptr %v82, align 8
  %t2 = load ptr, ptr %v81, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v83, align 8
  %t4 = load ptr, ptr %v82, align 8
  store i32 9, ptr %t4, align 4
  %t5 = load i32, ptr %v80, align 4
  %t6 = load ptr, ptr %v83, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"?bound_base@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound_mixed@@YAHXZ"() comdat {
L0:
  %v85 = alloca [32 x i8], align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 8, i1 false)
  store i32 1, ptr %v85, align 4
  %t0 = getelementptr inbounds i8, ptr %v85, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v85, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v85, i64 16
  store ptr @.str.0, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v85, i64 24
  store double 0x4004000000000000, ptr %t4, align 8
  store ptr %v85, ptr %v86, align 8
  %t5 = load ptr, ptr %v86, align 8
  store ptr %t5, ptr %v87, align 8
  %t6 = load ptr, ptr %v86, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store ptr %t7, ptr %v88, align 8
  %t8 = load ptr, ptr %v86, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 16
  store ptr %t9, ptr %v89, align 8
  %t10 = load ptr, ptr %v86, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 24
  store ptr %t11, ptr %v90, align 8
  %t12 = load ptr, ptr %v87, align 8
  store i32 5, ptr %t12, align 4
  %t13 = load ptr, ptr %v88, align 8
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  store i32 6, ptr %t16, align 4
  %t17 = load i32, ptr %v85, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = getelementptr inbounds i8, ptr %v85, i64 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr %v89, align 8
  %t27 = load ptr, ptr %t26, align 8
  %t28 = sext i32 1 to i64
  %t29 = getelementptr inbounds i8, ptr %t27, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = add nsw i32 %t25, %t31
  %t33 = load ptr, ptr %v90, align 8
  %t34 = load double, ptr %t33, align 8
  %t35 = sitofp i32 2 to double
  %t36 = fmul double %t34, %t35
  %t37 = fptosi double %t36 to i32
  %t38 = add nsw i32 %t32, %t37
  ret i32 %t38
}

$"?bound_mixed@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound_later@@YAHXZ"() comdat {
L0:
  %v92 = alloca [8 x i8], align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  store i32 1, ptr %v92, align 4
  %t0 = getelementptr inbounds i8, ptr %v92, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %v92, ptr %v93, align 8
  %t1 = load ptr, ptr %v93, align 8
  store ptr %t1, ptr %v94, align 8
  %t2 = load ptr, ptr %v93, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store ptr %t3, ptr %v95, align 8
  %t4 = getelementptr inbounds i8, ptr %v92, i64 4
  store i32 5, ptr %t4, align 4
  %t5 = load ptr, ptr %v95, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?bound_later@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound_in_loop@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v97 = alloca [2 x [8 x i8]], align 4
  %v98 = alloca i32, align 4
  %v99 = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v102 = alloca [8 x i8], align 4
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 8, i1 false)
  store i32 1, ptr %v97, align 4
  %t0 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v97, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store i32 0, ptr %v98, align 4
  store ptr %v97, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v97, i64 16
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v99, align 8
  %t8 = load ptr, ptr %v99, align 8
  store ptr %t8, ptr %v100, align 8
  %t9 = load ptr, ptr %v99, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store ptr %t10, ptr %v101, align 8
  %t11 = load ptr, ptr %v101, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v100, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, %t12
  store i32 %t15, ptr %t13, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v97, ptr %m2, align 8
  %t18 = getelementptr inbounds i8, ptr %v97, i64 16
  store ptr %t18, ptr %m3, align 8
  br label %L5
L5:
  %t19 = load ptr, ptr %m2, align 8
  %t20 = load ptr, ptr %m3, align 8
  %t21 = icmp ne ptr %t19, %t20
  br i1 %t21, label %L6, label %L8
L6:
  %t22 = load ptr, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v102, ptr align 4 %t22, i64 8, i1 false)
  store ptr %v102, ptr %v103, align 8
  %t23 = getelementptr inbounds i8, ptr %v102, i64 4
  store ptr %t23, ptr %v104, align 8
  %t24 = load i32, ptr %v98, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load ptr, ptr %v103, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr %v104, align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  store i32 %t31, ptr %v98, align 4
  %t32 = load ptr, ptr %v103, align 8
  store i32 0, ptr %t32, align 4
  br label %L7
L7:
  %t33 = load ptr, ptr %m2, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  store ptr %t34, ptr %m2, align 8
  br label %L5
L8:
  %t35 = load i32, ptr %v98, align 4
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %v97, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t35, %t39
  ret i32 %t40
}

$"?bound_in_loop@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v19, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?assign@@YAXAEAUA@@AEBU1@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?assign@@YAXAEAUA@@AEBU1@@Z" = comdat any

define linkonce_odr dso_local void @"??$exchange@UA@@@@YAXAEAUA@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v53 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v50, align 8
  %t2 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t1, i64 4, i1 false)
  %t3 = load ptr, ptr %v50, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v53, i64 4, i1 false)
  ret void
}

$"??$exchange@UA@@@@YAXAEAUA@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

