target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?shuffles@@YAIXZ"()
  ret i32 %t0
}

define internal i32 @"?shuffles@@YAIXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx2" {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca <32 x i8>, align 32
  %v31 = alloca <32 x i8>, align 32
  %v32 = alloca i32, align 4
  %v33 = alloca <8 x i32>, align 32
  %v34 = alloca <8 x i32>, align 32
  %v35 = alloca <8 x i32>, align 32
  %v36 = alloca <16 x i16>, align 32
  %v37 = alloca <16 x i16>, align 32
  %v38 = alloca <16 x i16>, align 32
  %v39 = alloca <8 x i32>, align 32
  %v40 = alloca <4 x i64>, align 32
  %v41 = alloca <4 x i64>, align 32
  %v42 = alloca <4 x i64>, align 32
  %v43 = alloca <2 x i64>, align 16
  %v44 = alloca <4 x i64>, align 32
  %v45 = alloca <4 x double>, align 32
  %v46 = alloca <32 x i8>, align 32
  %v47 = alloca <32 x i8>, align 32
  %v48 = alloca <32 x i8>, align 32
  %v49 = alloca <4 x i64>, align 32
  %v50 = alloca <4 x i64>, align 32
  %v51 = alloca <8 x i32>, align 32
  %v52 = alloca <8 x i32>, align 32
  %v53 = alloca i32, align 4
  %v54 = alloca <4 x i64>, align 32
  %v55 = alloca <16 x i16>, align 32
  %v56 = alloca <16 x i16>, align 32
  %v57 = alloca <4 x float>, align 16
  %v58 = alloca <4 x float>, align 16
  %v59 = alloca <4 x double>, align 32
  %v60 = alloca <4 x double>, align 32
  %v61 = alloca <4 x float>, align 16
  %v62 = alloca <4 x float>, align 16
  %v63 = alloca <4 x double>, align 32
  %v64 = alloca <4 x float>, align 16
  %v65 = alloca <16 x i16>, align 32
  store i32 17, ptr %v29, align 4
  store <32 x i8> zeroinitializer, ptr %v30, align 1
  store <32 x i8> zeroinitializer, ptr %v31, align 1
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp slt i32 %t0, 32
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v32, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = trunc i32 %t3 to i8
  %t5 = load i32, ptr %v32, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 1
  %t8 = getelementptr inbounds i8, ptr %v30, i64 %t7
  store i8 %t4, ptr %t8, align 1
  %t9 = load i32, ptr %v32, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 100, %t10
  %t12 = trunc i32 %t11 to i8
  %t13 = load i32, ptr %v32, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 1
  %t16 = getelementptr inbounds i8, ptr %v31, i64 %t15
  store i8 %t12, ptr %t16, align 1
  br label %L3
L3:
  %t17 = load i32, ptr %v32, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v32, align 4
  br label %L1
L4:
  store <8 x i32> zeroinitializer, ptr %v33, align 1
  store i32 1, ptr %v33, align 4
  %t19 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %v33, i64 8
  store i32 3, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %v33, i64 12
  store i32 4, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v33, i64 16
  store i32 5, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %v33, i64 20
  store i32 6, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v33, i64 24
  store i32 7, ptr %t24, align 4
  %t25 = getelementptr inbounds i8, ptr %v33, i64 28
  store i32 8, ptr %t25, align 4
  store <8 x i32> zeroinitializer, ptr %v34, align 1
  store i32 10, ptr %v34, align 4
  %t26 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 20, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 30, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %v34, i64 12
  store i32 40, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %v34, i64 16
  store i32 50, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v34, i64 20
  store i32 60, ptr %t30, align 4
  %t31 = getelementptr inbounds i8, ptr %v34, i64 24
  store i32 70, ptr %t31, align 4
  %t32 = getelementptr inbounds i8, ptr %v34, i64 28
  store i32 80, ptr %t32, align 4
  br label %L5
L5:
  %t33 = load <8 x i32>, ptr %v33, align 1
  %t34 = shufflevector <8 x i32> %t33, <8 x i32> poison, <8 x i32> <i32 3, i32 2, i32 1, i32 0, i32 7, i32 6, i32 5, i32 4>
  store <8 x i32> %t34, ptr %v35, align 1
  %t35 = trunc i64 32 to i32
  %t36 = load i32, ptr %v29, align 4
  %t37 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t36, ptr %v35, i32 %t35)
  store i32 %t37, ptr %v29, align 4
  br label %L6
L6:
  %t38 = icmp ne i32 0, 0
  br i1 %t38, label %L5, label %L7
L7:
  br label %L8
L8:
  %t39 = load <32 x i8>, ptr %v30, align 1
  %t40 = bitcast <32 x i8> %t39 to <16 x i16>
  %t41 = shufflevector <16 x i16> %t40, <16 x i16> poison, <16 x i32> <i32 2, i32 3, i32 0, i32 1, i32 4, i32 5, i32 6, i32 7, i32 10, i32 11, i32 8, i32 9, i32 12, i32 13, i32 14, i32 15>
  store <16 x i16> %t41, ptr %v36, align 1
  %t42 = trunc i64 32 to i32
  %t43 = load i32, ptr %v29, align 4
  %t44 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t43, ptr %v36, i32 %t42)
  store i32 %t44, ptr %v29, align 4
  br label %L9
L9:
  %t45 = icmp ne i32 0, 0
  br i1 %t45, label %L8, label %L10
L10:
  br label %L11
L11:
  %t46 = load <32 x i8>, ptr %v30, align 1
  %t47 = bitcast <32 x i8> %t46 to <16 x i16>
  %t48 = shufflevector <16 x i16> %t47, <16 x i16> poison, <16 x i32> <i32 0, i32 1, i32 2, i32 3, i32 6, i32 7, i32 4, i32 5, i32 8, i32 9, i32 10, i32 11, i32 14, i32 15, i32 12, i32 13>
  store <16 x i16> %t48, ptr %v37, align 1
  %t49 = trunc i64 32 to i32
  %t50 = load i32, ptr %v29, align 4
  %t51 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t50, ptr %v37, i32 %t49)
  store i32 %t51, ptr %v29, align 4
  br label %L12
L12:
  %t52 = icmp ne i32 0, 0
  br i1 %t52, label %L11, label %L13
L13:
  br label %L14
L14:
  %t53 = load <32 x i8>, ptr %v30, align 1
  %t54 = bitcast <32 x i8> %t53 to <16 x i16>
  %t55 = load <32 x i8>, ptr %v31, align 1
  %t56 = bitcast <32 x i8> %t55 to <16 x i16>
  %t57 = shufflevector <16 x i16> %t54, <16 x i16> %t56, <16 x i32> <i32 16, i32 1, i32 18, i32 3, i32 4, i32 21, i32 6, i32 23, i32 24, i32 9, i32 26, i32 11, i32 12, i32 29, i32 14, i32 31>
  store <16 x i16> %t57, ptr %v38, align 1
  %t58 = trunc i64 32 to i32
  %t59 = load i32, ptr %v29, align 4
  %t60 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t59, ptr %v38, i32 %t58)
  store i32 %t60, ptr %v29, align 4
  br label %L15
L15:
  %t61 = icmp ne i32 0, 0
  br i1 %t61, label %L14, label %L16
L16:
  br label %L17
L17:
  %t62 = load <8 x i32>, ptr %v33, align 1
  %t63 = load <8 x i32>, ptr %v34, align 1
  %t64 = shufflevector <8 x i32> %t62, <8 x i32> %t63, <8 x i32> <i32 8, i32 9, i32 2, i32 3, i32 12, i32 5, i32 6, i32 15>
  store <8 x i32> %t64, ptr %v39, align 1
  %t65 = trunc i64 32 to i32
  %t66 = load i32, ptr %v29, align 4
  %t67 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t66, ptr %v39, i32 %t65)
  store i32 %t67, ptr %v29, align 4
  br label %L18
L18:
  %t68 = icmp ne i32 0, 0
  br i1 %t68, label %L17, label %L19
L19:
  br label %L20
L20:
  %t69 = load <32 x i8>, ptr %v30, align 1
  %t70 = bitcast <32 x i8> %t69 to <4 x i64>
  %t71 = shufflevector <4 x i64> %t70, <4 x i64> poison, <4 x i32> <i32 1, i32 3, i32 0, i32 2>
  store <4 x i64> %t71, ptr %v40, align 1
  %t72 = trunc i64 32 to i32
  %t73 = load i32, ptr %v29, align 4
  %t74 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t73, ptr %v40, i32 %t72)
  store i32 %t74, ptr %v29, align 4
  br label %L21
L21:
  %t75 = icmp ne i32 0, 0
  br i1 %t75, label %L20, label %L22
L22:
  br label %L23
L23:
  %t76 = load <32 x i8>, ptr %v30, align 1
  %t77 = bitcast <32 x i8> %t76 to <4 x i64>
  %t78 = load <32 x i8>, ptr %v31, align 1
  %t79 = bitcast <32 x i8> %t78 to <4 x i64>
  %t80 = shufflevector <4 x i64> %t77, <4 x i64> %t79, <4 x i32> <i32 2, i32 3, i32 6, i32 7>
  store <4 x i64> %t80, ptr %v41, align 1
  %t81 = trunc i64 32 to i32
  %t82 = load i32, ptr %v29, align 4
  %t83 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t82, ptr %v41, i32 %t81)
  store i32 %t83, ptr %v29, align 4
  br label %L24
L24:
  %t84 = icmp ne i32 0, 0
  br i1 %t84, label %L23, label %L25
L25:
  br label %L26
L26:
  %t85 = load <32 x i8>, ptr %v30, align 1
  %t86 = bitcast <32 x i8> %t85 to <4 x i64>
  %t87 = load <32 x i8>, ptr %v31, align 1
  %t88 = bitcast <32 x i8> %t87 to <4 x i64>
  %t89 = shufflevector <4 x i64> %t88, <4 x i64> zeroinitializer, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  store <4 x i64> %t89, ptr %v42, align 1
  %t90 = trunc i64 32 to i32
  %t91 = load i32, ptr %v29, align 4
  %t92 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t91, ptr %v42, i32 %t90)
  store i32 %t92, ptr %v29, align 4
  br label %L27
L27:
  %t93 = icmp ne i32 0, 0
  br i1 %t93, label %L26, label %L28
L28:
  br label %L29
L29:
  %t94 = load <32 x i8>, ptr %v30, align 1
  %t95 = bitcast <32 x i8> %t94 to <4 x i64>
  %t96 = shufflevector <4 x i64> %t95, <4 x i64> poison, <2 x i32> <i32 2, i32 3>
  store <2 x i64> %t96, ptr %v43, align 1
  %t97 = trunc i64 16 to i32
  %t98 = load i32, ptr %v29, align 4
  %t99 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t98, ptr %v43, i32 %t97)
  store i32 %t99, ptr %v29, align 4
  br label %L30
L30:
  %t100 = icmp ne i32 0, 0
  br i1 %t100, label %L29, label %L31
L31:
  br label %L32
L32:
  %t101 = load <32 x i8>, ptr %v30, align 1
  %t102 = bitcast <32 x i8> %t101 to <4 x i64>
  %t103 = sub nsw i32 0, 1
  %t104 = sext i32 %t103 to i64
  %t105 = insertelement <2 x i64> zeroinitializer, i64 %t104, i32 0
  %t106 = sext i32 5 to i64
  %t107 = insertelement <2 x i64> %t105, i64 %t106, i32 1
  %t108 = shufflevector <2 x i64> %t107, <2 x i64> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 2>
  %t109 = shufflevector <4 x i64> %t102, <4 x i64> %t108, <4 x i32> <i32 0, i32 1, i32 4, i32 5>
  store <4 x i64> %t109, ptr %v44, align 1
  %t110 = trunc i64 32 to i32
  %t111 = load i32, ptr %v29, align 4
  %t112 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t111, ptr %v44, i32 %t110)
  store i32 %t112, ptr %v29, align 4
  br label %L33
L33:
  %t113 = icmp ne i32 0, 0
  br i1 %t113, label %L32, label %L34
L34:
  br label %L35
L35:
  %t114 = sitofp i32 1 to double
  %t115 = insertelement <4 x double> zeroinitializer, double %t114, i32 0
  %t116 = sitofp i32 2 to double
  %t117 = insertelement <4 x double> %t115, double %t116, i32 1
  %t118 = sitofp i32 3 to double
  %t119 = insertelement <4 x double> %t117, double %t118, i32 2
  %t120 = sitofp i32 4 to double
  %t121 = insertelement <4 x double> %t119, double %t120, i32 3
  %t122 = shufflevector <4 x double> %t121, <4 x double> poison, <4 x i32> <i32 0, i32 1, i32 3, i32 2>
  store <4 x double> %t122, ptr %v45, align 1
  %t123 = trunc i64 32 to i32
  %t124 = load i32, ptr %v29, align 4
  %t125 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t124, ptr %v45, i32 %t123)
  store i32 %t125, ptr %v29, align 4
  br label %L36
L36:
  %t126 = icmp ne i32 0, 0
  br i1 %t126, label %L35, label %L37
L37:
  br label %L38
L38:
  %t127 = load <32 x i8>, ptr %v30, align 1
  %t128 = load <32 x i8>, ptr %v31, align 1
  %t129 = shufflevector <32 x i8> %t128, <32 x i8> %t127, <32 x i32> <i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 32, i32 33, i32 34, i32 35, i32 36, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 48, i32 49, i32 50, i32 51, i32 52>
  store <32 x i8> %t129, ptr %v46, align 1
  %t130 = trunc i64 32 to i32
  %t131 = load i32, ptr %v29, align 4
  %t132 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t131, ptr %v46, i32 %t130)
  store i32 %t132, ptr %v29, align 4
  br label %L39
L39:
  %t133 = icmp ne i32 0, 0
  br i1 %t133, label %L38, label %L40
L40:
  br label %L41
L41:
  %t134 = load <32 x i8>, ptr %v30, align 1
  %t135 = load <32 x i8>, ptr %v31, align 1
  %t136 = shufflevector <32 x i8> %t134, <32 x i8> zeroinitializer, <32 x i32> <i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 32, i32 33, i32 34, i32 35, i32 36, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 48, i32 49, i32 50, i32 51, i32 52>
  store <32 x i8> %t136, ptr %v47, align 1
  %t137 = trunc i64 32 to i32
  %t138 = load i32, ptr %v29, align 4
  %t139 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t138, ptr %v47, i32 %t137)
  store i32 %t139, ptr %v29, align 4
  br label %L42
L42:
  %t140 = icmp ne i32 0, 0
  br i1 %t140, label %L41, label %L43
L43:
  br label %L44
L44:
  %t141 = load <32 x i8>, ptr %v30, align 1
  %t142 = load <32 x i8>, ptr %v31, align 1
  store <32 x i8> zeroinitializer, ptr %v48, align 1
  %t143 = trunc i64 32 to i32
  %t144 = load i32, ptr %v29, align 4
  %t145 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t144, ptr %v48, i32 %t143)
  store i32 %t145, ptr %v29, align 4
  br label %L45
L45:
  %t146 = icmp ne i32 0, 0
  br i1 %t146, label %L44, label %L46
L46:
  br label %L47
L47:
  %t147 = load <32 x i8>, ptr %v30, align 1
  %t148 = bitcast <32 x i8> %t147 to <4 x i64>
  %t149 = bitcast <4 x i64> %t148 to <32 x i8>
  %t150 = shufflevector <32 x i8> %t149, <32 x i8> zeroinitializer, <32 x i32> <i32 32, i32 33, i32 34, i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 48, i32 49, i32 50, i32 16, i32 17, i32 18, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28>
  %t151 = bitcast <32 x i8> %t150 to <4 x i64>
  store <4 x i64> %t151, ptr %v49, align 1
  %t152 = trunc i64 32 to i32
  %t153 = load i32, ptr %v29, align 4
  %t154 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t153, ptr %v49, i32 %t152)
  store i32 %t154, ptr %v29, align 4
  br label %L48
L48:
  %t155 = icmp ne i32 0, 0
  br i1 %t155, label %L47, label %L49
L49:
  br label %L50
L50:
  %t156 = load <32 x i8>, ptr %v30, align 1
  %t157 = bitcast <32 x i8> %t156 to <4 x i64>
  %t158 = bitcast <4 x i64> %t157 to <32 x i8>
  %t159 = shufflevector <32 x i8> %t158, <32 x i8> zeroinitializer, <32 x i32> <i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 45, i32 46, i32 47, i32 19, i32 20, i32 21, i32 22, i32 23, i32 24, i32 25, i32 26, i32 27, i32 28, i32 29, i32 30, i32 31, i32 61, i32 62, i32 63>
  %t160 = bitcast <32 x i8> %t159 to <4 x i64>
  store <4 x i64> %t160, ptr %v50, align 1
  %t161 = trunc i64 32 to i32
  %t162 = load i32, ptr %v29, align 4
  %t163 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t162, ptr %v50, i32 %t161)
  store i32 %t163, ptr %v29, align 4
  br label %L51
L51:
  %t164 = icmp ne i32 0, 0
  br i1 %t164, label %L50, label %L52
L52:
  br label %L53
L53:
  %t165 = load <8 x i32>, ptr %v33, align 1
  %t166 = load <8 x i32>, ptr %v34, align 1
  %t167 = bitcast <8 x i32> %t165 to <4 x i64>
  %t168 = and <4 x i64> %t167, <i64 4294967295, i64 4294967295, i64 4294967295, i64 4294967295>
  %t169 = bitcast <8 x i32> %t166 to <4 x i64>
  %t170 = and <4 x i64> %t169, <i64 4294967295, i64 4294967295, i64 4294967295, i64 4294967295>
  %t171 = mul <4 x i64> %t168, %t170
  %t172 = bitcast <4 x i64> %t171 to <8 x i32>
  store <8 x i32> %t172, ptr %v51, align 1
  %t173 = trunc i64 32 to i32
  %t174 = load i32, ptr %v29, align 4
  %t175 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t174, ptr %v51, i32 %t173)
  store i32 %t175, ptr %v29, align 4
  br label %L54
L54:
  %t176 = icmp ne i32 0, 0
  br i1 %t176, label %L53, label %L55
L55:
  br label %L56
L56:
  %t177 = load <8 x i32>, ptr %v33, align 1
  %t178 = insertelement <8 x i32> poison, i32 7, i64 0
  %t179 = shufflevector <8 x i32> %t178, <8 x i32> poison, <8 x i32> zeroinitializer
  %t180 = sub <8 x i32> %t177, %t179
  %t181 = load <8 x i32>, ptr %v34, align 1
  %t182 = bitcast <8 x i32> %t180 to <4 x i64>
  %t184 = shl <4 x i64> %t182, <i64 32, i64 32, i64 32, i64 32>
  %t183 = ashr <4 x i64> %t184, <i64 32, i64 32, i64 32, i64 32>
  %t185 = bitcast <8 x i32> %t181 to <4 x i64>
  %t187 = shl <4 x i64> %t185, <i64 32, i64 32, i64 32, i64 32>
  %t186 = ashr <4 x i64> %t187, <i64 32, i64 32, i64 32, i64 32>
  %t188 = mul <4 x i64> %t183, %t186
  %t189 = bitcast <4 x i64> %t188 to <8 x i32>
  store <8 x i32> %t189, ptr %v52, align 1
  %t190 = trunc i64 32 to i32
  %t191 = load i32, ptr %v29, align 4
  %t192 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t191, ptr %v52, i32 %t190)
  store i32 %t192, ptr %v29, align 4
  br label %L57
L57:
  %t193 = icmp ne i32 0, 0
  br i1 %t193, label %L56, label %L58
L58:
  br label %L59
L59:
  %t194 = load <8 x i32>, ptr %v33, align 1
  %t195 = extractelement <8 x i32> %t194, i64 5
  store i32 %t195, ptr %v53, align 4
  %t196 = trunc i64 4 to i32
  %t197 = load i32, ptr %v29, align 4
  %t198 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t197, ptr %v53, i32 %t196)
  store i32 %t198, ptr %v29, align 4
  br label %L60
L60:
  %t199 = icmp ne i32 0, 0
  br i1 %t199, label %L59, label %L61
L61:
  br label %L62
L62:
  %t200 = load <32 x i8>, ptr %v30, align 1
  %t201 = bitcast <32 x i8> %t200 to <4 x i64>
  %t202 = sext i32 9 to i64
  %t203 = insertelement <4 x i64> %t201, i64 %t202, i64 2
  store <4 x i64> %t203, ptr %v54, align 1
  %t204 = trunc i64 32 to i32
  %t205 = load i32, ptr %v29, align 4
  %t206 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t205, ptr %v54, i32 %t204)
  store i32 %t206, ptr %v29, align 4
  br label %L63
L63:
  %t207 = icmp ne i32 0, 0
  br i1 %t207, label %L62, label %L64
L64:
  br label %L65
L65:
  %t208 = load <32 x i8>, ptr %v31, align 1
  %t209 = bitcast <32 x i8> %t208 to <16 x i16>
  %t210 = load <32 x i8>, ptr %v31, align 1
  %t211 = bitcast <32 x i8> %t210 to <16 x i16>
  %t212 = call <16 x i16> @llvm.sadd.sat.v16i16(<16 x i16> %t209, <16 x i16> %t211)
  store <16 x i16> %t212, ptr %v55, align 1
  %t213 = trunc i64 32 to i32
  %t214 = load i32, ptr %v29, align 4
  %t215 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t214, ptr %v55, i32 %t213)
  store i32 %t215, ptr %v29, align 4
  br label %L66
L66:
  %t216 = icmp ne i32 0, 0
  br i1 %t216, label %L65, label %L67
L67:
  br label %L68
L68:
  %t217 = load <32 x i8>, ptr %v30, align 1
  %t218 = bitcast <32 x i8> %t217 to <16 x i16>
  %t219 = load <32 x i8>, ptr %v31, align 1
  %t220 = bitcast <32 x i8> %t219 to <16 x i16>
  %t221 = call <16 x i16> @llvm.ssub.sat.v16i16(<16 x i16> %t218, <16 x i16> %t220)
  store <16 x i16> %t221, ptr %v56, align 1
  %t222 = trunc i64 32 to i32
  %t223 = load i32, ptr %v29, align 4
  %t224 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t223, ptr %v56, i32 %t222)
  store i32 %t224, ptr %v29, align 4
  br label %L69
L69:
  %t225 = icmp ne i32 0, 0
  br i1 %t225, label %L68, label %L70
L70:
  store <4 x float> zeroinitializer, ptr %v57, align 1
  store float 0x3FF0000000000000, ptr %v57, align 4
  %t226 = fneg float 0x4000000000000000
  %t227 = getelementptr inbounds i8, ptr %v57, i64 4
  store float %t226, ptr %t227, align 4
  %t228 = getelementptr inbounds i8, ptr %v57, i64 8
  store float 0x4008000000000000, ptr %t228, align 4
  %t229 = getelementptr inbounds i8, ptr %v57, i64 12
  store float 0x0000000000000000, ptr %t229, align 4
  store <4 x float> zeroinitializer, ptr %v58, align 1
  store float 0x3FF0000000000000, ptr %v58, align 4
  %t230 = getelementptr inbounds i8, ptr %v58, i64 4
  store float 0x4000000000000000, ptr %t230, align 4
  %t231 = fneg float 0x4008000000000000
  %t232 = getelementptr inbounds i8, ptr %v58, i64 8
  store float %t231, ptr %t232, align 4
  %t233 = getelementptr inbounds i8, ptr %v58, i64 12
  store float 0x4010000000000000, ptr %t233, align 4
  store <4 x double> zeroinitializer, ptr %v59, align 1
  %t234 = sitofp i32 1 to double
  store double %t234, ptr %v59, align 8
  %t235 = sub nsw i32 0, 2
  %t236 = sitofp i32 %t235 to double
  %t237 = getelementptr inbounds i8, ptr %v59, i64 8
  store double %t236, ptr %t237, align 8
  %t238 = sitofp i32 3 to double
  %t239 = getelementptr inbounds i8, ptr %v59, i64 16
  store double %t238, ptr %t239, align 8
  %t240 = sitofp i32 0 to double
  %t241 = getelementptr inbounds i8, ptr %v59, i64 24
  store double %t240, ptr %t241, align 8
  store <4 x double> zeroinitializer, ptr %v60, align 1
  %t242 = sitofp i32 1 to double
  store double %t242, ptr %v60, align 8
  %t243 = sitofp i32 2 to double
  %t244 = getelementptr inbounds i8, ptr %v60, i64 8
  store double %t243, ptr %t244, align 8
  %t245 = sub nsw i32 0, 3
  %t246 = sitofp i32 %t245 to double
  %t247 = getelementptr inbounds i8, ptr %v60, i64 16
  store double %t246, ptr %t247, align 8
  %t248 = sitofp i32 4 to double
  %t249 = getelementptr inbounds i8, ptr %v60, i64 24
  store double %t248, ptr %t249, align 8
  br label %L71
L71:
  %t250 = load <4 x float>, ptr %v57, align 1
  %t251 = load <4 x float>, ptr %v58, align 1
  %t252 = fcmp olt <4 x float> %t250, %t251
  %t253 = sext <4 x i1> %t252 to <4 x i32>
  %t255 = bitcast <4 x i32> %t253 to <4 x float>
  store <4 x float> %t255, ptr %v61, align 1
  %t256 = trunc i64 16 to i32
  %t257 = load i32, ptr %v29, align 4
  %t258 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t257, ptr %v61, i32 %t256)
  store i32 %t258, ptr %v29, align 4
  br label %L72
L72:
  %t259 = icmp ne i32 0, 0
  br i1 %t259, label %L71, label %L73
L73:
  br label %L74
L74:
  %t260 = load <4 x float>, ptr %v57, align 1
  %t261 = load <4 x float>, ptr %v58, align 1
  %t262 = fcmp une <4 x float> %t260, %t261
  %t263 = sext <4 x i1> %t262 to <4 x i32>
  %t265 = bitcast <4 x i32> %t263 to <4 x float>
  store <4 x float> %t265, ptr %v62, align 1
  %t266 = trunc i64 16 to i32
  %t267 = load i32, ptr %v29, align 4
  %t268 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t267, ptr %v62, i32 %t266)
  store i32 %t268, ptr %v29, align 4
  br label %L75
L75:
  %t269 = icmp ne i32 0, 0
  br i1 %t269, label %L74, label %L76
L76:
  br label %L77
L77:
  %t270 = load <4 x double>, ptr %v59, align 1
  %t271 = load <4 x double>, ptr %v60, align 1
  %t272 = fcmp oge <4 x double> %t270, %t271
  %t273 = sext <4 x i1> %t272 to <4 x i64>
  %t275 = bitcast <4 x i64> %t273 to <4 x double>
  store <4 x double> %t275, ptr %v63, align 1
  %t276 = trunc i64 32 to i32
  %t277 = load i32, ptr %v29, align 4
  %t278 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t277, ptr %v63, i32 %t276)
  store i32 %t278, ptr %v29, align 4
  br label %L78
L78:
  %t279 = icmp ne i32 0, 0
  br i1 %t279, label %L77, label %L79
L79:
  br label %L80
L80:
  %t280 = load <4 x float>, ptr %v57, align 1
  %t281 = load <4 x float>, ptr %v58, align 1
  %t282 = call <4 x float> @llvm.x86.sse.cmp.ss(<4 x float> %t280, <4 x float> %t281, i8 2)
  store <4 x float> %t282, ptr %v64, align 1
  %t283 = trunc i64 16 to i32
  %t284 = load i32, ptr %v29, align 4
  %t285 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t284, ptr %v64, i32 %t283)
  store i32 %t285, ptr %v29, align 4
  br label %L81
L81:
  %t286 = icmp ne i32 0, 0
  br i1 %t286, label %L80, label %L82
L82:
  br label %L83
L83:
  %t287 = load <32 x i8>, ptr %v30, align 1
  %t288 = load <32 x i8>, ptr %v31, align 1
  %t289 = call <16 x i16> @llvm.x86.avx2.mpsadbw(<32 x i8> %t287, <32 x i8> %t288, i8 5)
  store <16 x i16> %t289, ptr %v65, align 1
  %t290 = trunc i64 32 to i32
  %t291 = load i32, ptr %v29, align 4
  %t292 = call i32 @"?mix@@YAIIPEBXH@Z"(i32 %t291, ptr %v65, i32 %t290)
  store i32 %t292, ptr %v29, align 4
  br label %L84
L84:
  %t293 = icmp ne i32 0, 0
  br i1 %t293, label %L83, label %L85
L85:
  %t294 = load i32, ptr %v29, align 4
  ret i32 %t294
}

define internal i32 @"?mix@@YAIIPEBXH@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  store i32 %a2, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  store ptr %t0, ptr %v26, align 8
  store i32 0, ptr %v27, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v27, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v22, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load i32, ptr %v27, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = zext i8 %t10 to i32
  %t12 = add i32 %t5, %t11
  store i32 %t12, ptr %v22, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v27, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v27, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v22, align 4
  ret i32 %t15
}

declare <16 x i16> @llvm.sadd.sat.v16i16(<16 x i16>, <16 x i16>)

declare <16 x i16> @llvm.ssub.sat.v16i16(<16 x i16>, <16 x i16>)

declare <4 x float> @llvm.x86.sse.cmp.ss(<4 x float>, <4 x float>, i8)

declare <16 x i16> @llvm.x86.avx2.mpsadbw(<32 x i8>, <32 x i8>, i8)

