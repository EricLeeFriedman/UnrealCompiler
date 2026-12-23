target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3IA" = internal global i32 0, align 4

@"?made@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  ret i32 1
}

define dso_local i32 @"?by_value@@YAHUPart@@0@Z"(ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  call void @"??1Part@@QEAA@XZ"(ptr %a0)
  call void @"??1Part@@QEAA@XZ"(ptr %a1)
  ret i32 1
}

define dso_local void @"?use@@YAXH@Z"(i32 %a0) personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [8 x i8], align 8
  %v70 = alloca i32, align 4
  %v72 = alloca [20 x i8], align 4
  %v73 = alloca [20 x i8], align 4
  %v74 = alloca [24 x i8], align 4
  %v75 = alloca [20 x i8], align 4
  %v76 = alloca [16 x i8], align 4
  %v77 = alloca [2 x [2 x [4 x i8]]], align 4
  %v78 = alloca [84 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [2 x [20 x i8]], align 4
  %v81 = alloca ptr, align 8
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  switch i32 %t0, label %L1 [
    i32 0, label %L2
    i32 1, label %L3
    i32 2, label %L4
    i32 3, label %L5
    i32 4, label %L6
    i32 5, label %L7
    i32 6, label %L8
    i32 7, label %L9
    i32 8, label %L10
    i32 9, label %L11
    i32 10, label %L12
    i32 11, label %L13
    i32 12, label %L14
  ]
L2:
  %t1 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m0, i32 1)
  %t2 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m1, i32 2)
          to label %L79 unwind label %L15
L79:
  %t3 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m0, ptr %m1)
          to label %L80 unwind label %L16
L80:
  call void @"??1Part@@QEAA@XZ"(ptr %m1)
  call void @"??1Part@@QEAA@XZ"(ptr %m0)
  br label %L1
L3:
  %t4 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m2, i32 1)
  %t5 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m3, i32 2)
          to label %L81 unwind label %L17
L81:
  %t6 = call i32 @"?by_value@@YAHUPart@@0@Z"(ptr %m2, ptr %m3)
  br label %L1
L4:
  %t7 = call ptr @"??0Part@@QEAA@XZ"(ptr %v72)
  %t8 = getelementptr inbounds i8, ptr %v72, i64 4
  %t9 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t8)
          to label %L82 unwind label %L19
L82:
  %t10 = getelementptr inbounds i8, ptr %v72, i64 4
  %t11 = getelementptr inbounds i8, ptr %v72, i64 8
  %t12 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t11)
          to label %L83 unwind label %L20
L83:
  %t13 = getelementptr inbounds i8, ptr %v72, i64 12
  %t14 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t13)
          to label %L84 unwind label %L21
L84:
  %t15 = getelementptr inbounds i8, ptr %v72, i64 12
  %t16 = getelementptr inbounds i8, ptr %v72, i64 16
  %t17 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t16, i32 5)
          to label %L85 unwind label %L22
L85:
  %t18 = getelementptr inbounds i8, ptr %v72, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t18)
  %t19 = getelementptr inbounds i8, ptr %v72, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %v72, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t20)
  %t21 = getelementptr inbounds i8, ptr %v72, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t21)
  call void @"??1Part@@QEAA@XZ"(ptr %v72)
  br label %L1
L5:
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 20, i1 false)
  %t22 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v73, i32 1)
  %t23 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 12, i1 false)
  %t24 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t23, i32 2)
          to label %L86 unwind label %L24
L86:
  %t25 = getelementptr inbounds i8, ptr %t23, i64 4
  %t26 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t25, i32 3)
          to label %L87 unwind label %L25
L87:
  %t27 = getelementptr inbounds i8, ptr %t23, i64 4
  %t28 = getelementptr inbounds i8, ptr %t23, i64 8
  %t29 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t28)
          to label %L88 unwind label %L26
L88:
  %t30 = getelementptr inbounds i8, ptr %v73, i64 4
  %t31 = getelementptr inbounds i8, ptr %v73, i64 16
  %t32 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t31, i32 4)
          to label %L89 unwind label %L27
L89:
  %t33 = getelementptr inbounds i8, ptr %v73, i64 16
  %t34 = getelementptr inbounds i8, ptr %v73, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t34)
  %t35 = getelementptr inbounds i8, ptr %v73, i64 4
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t36)
  %t37 = getelementptr inbounds i8, ptr %t35, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t37)
  call void @"??1Part@@QEAA@XZ"(ptr %t35)
  call void @"??1Part@@QEAA@XZ"(ptr %v73)
  br label %L1
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 20, i1 false)
  %t38 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v74, i32 1)
  %t39 = getelementptr inbounds i8, ptr %v74, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t39, i8 0, i64 12, i1 false)
  %t40 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t39, i32 2)
          to label %L90 unwind label %L30
L90:
  %t41 = getelementptr inbounds i8, ptr %t39, i64 4
  %t42 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t41)
          to label %L91 unwind label %L31
L91:
  %t43 = getelementptr inbounds i8, ptr %t41, i64 4
  %t44 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t43)
          to label %L92 unwind label %L32
L92:
  %t45 = getelementptr inbounds i8, ptr %v74, i64 4
  %t46 = getelementptr inbounds i8, ptr %v74, i64 16
  %t47 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t46)
          to label %L93 unwind label %L33
L93:
  %t48 = getelementptr inbounds i8, ptr %v74, i64 16
  %t49 = getelementptr inbounds i8, ptr %v74, i64 20
  %t50 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t49, i32 3)
          to label %L94 unwind label %L35
L94:
  %t51 = getelementptr inbounds i8, ptr %v74, i64 20
  %t52 = getelementptr inbounds i8, ptr %v74, i64 20
  call void @"??1Part@@QEAA@XZ"(ptr %t52)
  %t53 = getelementptr inbounds i8, ptr %v74, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t53)
  %t54 = getelementptr inbounds i8, ptr %v74, i64 4
  %t55 = getelementptr inbounds i8, ptr %t54, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t55)
  %t56 = getelementptr inbounds i8, ptr %t54, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t56)
  call void @"??1Part@@QEAA@XZ"(ptr %t54)
  call void @"??1Part@@QEAA@XZ"(ptr %v74)
  br label %L1
L7:
  %t57 = call ptr @"??0Whole@@QEAA@XZ"(ptr %v75)
  %t58 = getelementptr inbounds i8, ptr %v75, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t58)
  %t59 = getelementptr inbounds i8, ptr %v75, i64 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t60)
  call void @"??1Part@@QEAA@XZ"(ptr %t59)
  %t61 = getelementptr inbounds i8, ptr %v75, i64 4
  call void @"??1Other@@QEAA@XZ"(ptr %t61)
  call void @"??1Part@@QEAA@XZ"(ptr %v75)
  br label %L1
L8:
  %t62 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v76, i32 1)
  %t63 = getelementptr inbounds i8, ptr %v76, i64 4
  %t64 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t63)
          to label %L95 unwind label %L39
L95:
  %t65 = getelementptr inbounds i8, ptr %t63, i64 4
  %t66 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t65)
          to label %L96 unwind label %L40
L96:
  %t67 = getelementptr inbounds i8, ptr %v76, i64 4
  %t68 = getelementptr inbounds i8, ptr %v76, i64 12
  %t69 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t68, i32 2)
          to label %L97 unwind label %L41
L97:
  %t70 = getelementptr inbounds i8, ptr %v76, i64 12
  %t71 = getelementptr inbounds i8, ptr %v76, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t71)
  %t72 = getelementptr inbounds i8, ptr %v76, i64 4
  %t73 = getelementptr inbounds i8, ptr %t72, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t73)
  call void @"??1Part@@QEAA@XZ"(ptr %t72)
  call void @"??1Part@@QEAA@XZ"(ptr %v76)
  br label %L1
L9:
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 8, i1 false)
  %t74 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v77, i32 1)
  %t75 = getelementptr inbounds i8, ptr %v77, i64 4
  %t76 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t75, i32 2)
          to label %L98 unwind label %L44
L98:
  %t77 = getelementptr inbounds i8, ptr %v77, i64 4
  %t78 = getelementptr inbounds i8, ptr %v77, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t78, i8 0, i64 8, i1 false)
  %t79 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t78, i32 3)
          to label %L99 unwind label %L46
L99:
  %t80 = getelementptr inbounds i8, ptr %t78, i64 4
  %t81 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t80)
          to label %L100 unwind label %L47
L100:
  %t82 = getelementptr inbounds i8, ptr %v77, i64 8
  %t83 = getelementptr inbounds i8, ptr %v77, i64 8
  %t84 = getelementptr inbounds i8, ptr %t83, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t84)
  call void @"??1Part@@QEAA@XZ"(ptr %t83)
  %t85 = getelementptr inbounds i8, ptr %v77, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t85)
  call void @"??1Part@@QEAA@XZ"(ptr %v77)
  br label %L1
L10:
  store i64 0, ptr %m4, align 8
  br label %L51
L51:
  %t86 = load i64, ptr %m4, align 8
  %t87 = icmp ult i64 %t86, 20
  br i1 %t87, label %L52, label %L53
L52:
  %t88 = getelementptr inbounds [4 x i8], ptr %v78, i64 %t86
  %t89 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t88)
          to label %L101 unwind label %L50
L101:
  %t90 = add i64 %t86, 1
  store i64 %t90, ptr %m4, align 8
  br label %L51
L53:
  %t91 = getelementptr inbounds i8, ptr %v78, i64 80
  %t92 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t91)
          to label %L102 unwind label %L54
L102:
  %t93 = getelementptr inbounds i8, ptr %v78, i64 80
  call void @"??1Other@@QEAA@XZ"(ptr %t93)
  store i64 20, ptr %m5, align 8
  br label %L56
L56:
  %t94 = load i64, ptr %m5, align 8
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %L57, label %L58
L57:
  %t96 = sub i64 %t94, 1
  store i64 %t96, ptr %m5, align 8
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %v78, i64 %t97
  call void @"??1Part@@QEAA@XZ"(ptr %t98)
  br label %L56
L58:
  br label %L1
L11:
  %t99 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m6, i32 1)
  %t100 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m7, i32 2)
          to label %L103 unwind label %L59
L103:
  %t101 = invoke ptr @"??0Reader@@QEAA@AEBUPart@@0@Z"(ptr %v79, ptr %m6, ptr %m7)
          to label %L104 unwind label %L60
L104:
  call void @"??1Part@@QEAA@XZ"(ptr %m7)
  call void @"??1Part@@QEAA@XZ"(ptr %m6)
  call void @"??1Part@@QEAA@XZ"(ptr %v79)
  br label %L1
L12:
  %t102 = call ptr @"??0Part@@QEAA@XZ"(ptr %v80)
  %t103 = getelementptr inbounds i8, ptr %v80, i64 4
  %t104 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t103)
          to label %L105 unwind label %L62
L105:
  %t105 = getelementptr inbounds i8, ptr %v80, i64 4
  %t106 = getelementptr inbounds i8, ptr %v80, i64 8
  %t107 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t106)
          to label %L106 unwind label %L63
L106:
  %t108 = getelementptr inbounds i8, ptr %v80, i64 12
  %t109 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t108)
          to label %L107 unwind label %L64
L107:
  %t110 = getelementptr inbounds i8, ptr %v80, i64 12
  %t111 = getelementptr inbounds i8, ptr %v80, i64 16
  %t112 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t111, i32 5)
          to label %L108 unwind label %L65
L108:
  %t113 = getelementptr inbounds i8, ptr %v80, i64 20
  %t114 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t113)
          to label %L109 unwind label %L66
L109:
  %t115 = getelementptr inbounds i8, ptr %t113, i64 4
  %t116 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t115)
          to label %L110 unwind label %L67
L110:
  %t117 = getelementptr inbounds i8, ptr %t113, i64 4
  %t118 = getelementptr inbounds i8, ptr %t113, i64 8
  %t119 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t118)
          to label %L111 unwind label %L68
L111:
  %t120 = getelementptr inbounds i8, ptr %t113, i64 12
  %t121 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t120)
          to label %L112 unwind label %L69
L112:
  %t122 = getelementptr inbounds i8, ptr %t113, i64 12
  %t123 = getelementptr inbounds i8, ptr %t113, i64 16
  %t124 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t123, i32 5)
          to label %L113 unwind label %L70
L113:
  %t125 = getelementptr inbounds i8, ptr %v80, i64 20
  %t126 = getelementptr inbounds i8, ptr %t125, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t126)
  %t127 = getelementptr inbounds i8, ptr %t125, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t127)
  %t128 = getelementptr inbounds i8, ptr %t125, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t128)
  %t129 = getelementptr inbounds i8, ptr %t125, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t129)
  call void @"??1Part@@QEAA@XZ"(ptr %t125)
  %t130 = getelementptr inbounds i8, ptr %v80, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t130)
  %t131 = getelementptr inbounds i8, ptr %v80, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t131)
  %t132 = getelementptr inbounds i8, ptr %v80, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t132)
  %t133 = getelementptr inbounds i8, ptr %v80, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t133)
  call void @"??1Part@@QEAA@XZ"(ptr %v80)
  br label %L1
L13:
  %t134 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m8, i32 1)
  store ptr %m8, ptr %v81, align 8
  %t135 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v82, i32 2)
          to label %L114 unwind label %L72
L114:
  store ptr %v82, ptr %v83, align 8
  %t136 = load ptr, ptr %v81, align 8
  %t137 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m9, i32 3)
          to label %L115 unwind label %L73
L115:
  %t138 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %t136, ptr %m9)
          to label %L116 unwind label %L74
L116:
  call void @"??1Part@@QEAA@XZ"(ptr %m9)
  call void @"??1Part@@QEAA@XZ"(ptr %v82)
  call void @"??1Part@@QEAA@XZ"(ptr %m8)
  br label %L1
L14:
  %t139 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m10, i32 1)
  %t140 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m11, i32 2)
          to label %L117 unwind label %L75
L117:
  %t141 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m10, ptr %m11)
          to label %L118 unwind label %L76
L118:
  %t142 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m12, i32 3)
          to label %L119 unwind label %L76
L119:
  %t143 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m13, i32 4)
          to label %L120 unwind label %L77
L120:
  %t144 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m12, ptr %m13)
          to label %L121 unwind label %L78
L121:
  %t145 = add nsw i32 %t141, %t144
  store i32 %t145, ptr %v84, align 4
  call void @"??1Part@@QEAA@XZ"(ptr %m13)
  call void @"??1Part@@QEAA@XZ"(ptr %m12)
  call void @"??1Part@@QEAA@XZ"(ptr %m11)
  call void @"??1Part@@QEAA@XZ"(ptr %m10)
  br label %L1
L1:
  ret void
L15:
  %cl15 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl15) ]
  cleanupret from %cl15 unwind to caller
L16:
  %cl16 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl16) ]
  cleanupret from %cl16 unwind label %L15
L17:
  %cl17 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m2) [ "funclet"(token %cl17) ]
  cleanupret from %cl17 unwind to caller
L19:
  %cl19 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v72) [ "funclet"(token %cl19) ]
  cleanupret from %cl19 unwind to caller
L20:
  %cl20 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t10) [ "funclet"(token %cl20) ]
  cleanupret from %cl20 unwind label %L19
L21:
  %cl21 = cleanuppad within none []
  %t146 = getelementptr inbounds i8, ptr %v72, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t146) [ "funclet"(token %cl21) ]
  %t147 = getelementptr inbounds i8, ptr %v72, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t147) [ "funclet"(token %cl21) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v72) [ "funclet"(token %cl21) ]
  cleanupret from %cl21 unwind to caller
L22:
  %cl22 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %t15) [ "funclet"(token %cl22) ]
  cleanupret from %cl22 unwind label %L21
L24:
  %cl24 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v73) [ "funclet"(token %cl24) ]
  cleanupret from %cl24 unwind to caller
L25:
  %cl25 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t23) [ "funclet"(token %cl25) ]
  cleanupret from %cl25 unwind label %L24
L26:
  %cl26 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t27) [ "funclet"(token %cl26) ]
  cleanupret from %cl26 unwind label %L25
L27:
  %cl27 = cleanuppad within none []
  %t148 = getelementptr inbounds i8, ptr %t30, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t148) [ "funclet"(token %cl27) ]
  %t149 = getelementptr inbounds i8, ptr %t30, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t149) [ "funclet"(token %cl27) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t30) [ "funclet"(token %cl27) ]
  cleanupret from %cl27 unwind label %L24
L30:
  %cl30 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v74) [ "funclet"(token %cl30) ]
  cleanupret from %cl30 unwind to caller
L31:
  %cl31 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t39) [ "funclet"(token %cl31) ]
  cleanupret from %cl31 unwind label %L30
L32:
  %cl32 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t41) [ "funclet"(token %cl32) ]
  cleanupret from %cl32 unwind label %L31
L33:
  %cl33 = cleanuppad within none []
  %t150 = getelementptr inbounds i8, ptr %t45, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t150) [ "funclet"(token %cl33) ]
  %t151 = getelementptr inbounds i8, ptr %t45, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t151) [ "funclet"(token %cl33) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t45) [ "funclet"(token %cl33) ]
  cleanupret from %cl33 unwind label %L30
L35:
  %cl35 = cleanuppad within none []
  %t152 = getelementptr inbounds i8, ptr %v74, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t152) [ "funclet"(token %cl35) ]
  %t153 = getelementptr inbounds i8, ptr %v74, i64 4
  %t154 = getelementptr inbounds i8, ptr %t153, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t154) [ "funclet"(token %cl35) ]
  %t155 = getelementptr inbounds i8, ptr %t153, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t155) [ "funclet"(token %cl35) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t153) [ "funclet"(token %cl35) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v74) [ "funclet"(token %cl35) ]
  cleanupret from %cl35 unwind to caller
L39:
  %cl39 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v76) [ "funclet"(token %cl39) ]
  cleanupret from %cl39 unwind to caller
L40:
  %cl40 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t63) [ "funclet"(token %cl40) ]
  cleanupret from %cl40 unwind label %L39
L41:
  %cl41 = cleanuppad within none []
  %t156 = getelementptr inbounds i8, ptr %t67, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t156) [ "funclet"(token %cl41) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t67) [ "funclet"(token %cl41) ]
  cleanupret from %cl41 unwind label %L39
L44:
  %cl44 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v77) [ "funclet"(token %cl44) ]
  cleanupret from %cl44 unwind to caller
L46:
  %cl46 = cleanuppad within none []
  %t157 = getelementptr inbounds i8, ptr %v77, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t157) [ "funclet"(token %cl46) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v77) [ "funclet"(token %cl46) ]
  cleanupret from %cl46 unwind to caller
L47:
  %cl47 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t78) [ "funclet"(token %cl47) ]
  cleanupret from %cl47 unwind label %L46
L50:
  %cl50 = cleanuppad within none []
  br label %L122
L122:
  %t158 = load i64, ptr %m4, align 8
  %t159 = icmp ne i64 %t158, 0
  br i1 %t159, label %L123, label %L124
L123:
  %t160 = sub i64 %t158, 1
  store i64 %t160, ptr %m4, align 8
  %t161 = mul i64 %t160, 4
  %t162 = getelementptr inbounds i8, ptr %v78, i64 %t161
  call void @"??1Part@@QEAA@XZ"(ptr %t162) [ "funclet"(token %cl50) ]
  br label %L122
L124:
  cleanupret from %cl50 unwind to caller
L54:
  %cl54 = cleanuppad within none []
  store i64 20, ptr %m14, align 8
  br label %L125
L125:
  %t163 = load i64, ptr %m14, align 8
  %t164 = icmp ne i64 %t163, 0
  br i1 %t164, label %L126, label %L127
L126:
  %t165 = sub i64 %t163, 1
  store i64 %t165, ptr %m14, align 8
  %t166 = mul i64 %t165, 4
  %t167 = getelementptr inbounds i8, ptr %v78, i64 %t166
  call void @"??1Part@@QEAA@XZ"(ptr %t167) [ "funclet"(token %cl54) ]
  br label %L125
L127:
  cleanupret from %cl54 unwind to caller
L59:
  %cl59 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m6) [ "funclet"(token %cl59) ]
  cleanupret from %cl59 unwind to caller
L60:
  %cl60 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m7) [ "funclet"(token %cl60) ]
  cleanupret from %cl60 unwind label %L59
L62:
  %cl62 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v80) [ "funclet"(token %cl62) ]
  cleanupret from %cl62 unwind to caller
L63:
  %cl63 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t105) [ "funclet"(token %cl63) ]
  cleanupret from %cl63 unwind label %L62
L64:
  %cl64 = cleanuppad within none []
  %t168 = getelementptr inbounds i8, ptr %v80, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t168) [ "funclet"(token %cl64) ]
  %t169 = getelementptr inbounds i8, ptr %v80, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t169) [ "funclet"(token %cl64) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v80) [ "funclet"(token %cl64) ]
  cleanupret from %cl64 unwind to caller
L65:
  %cl65 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %t110) [ "funclet"(token %cl65) ]
  cleanupret from %cl65 unwind label %L64
L66:
  %cl66 = cleanuppad within none []
  %t170 = getelementptr inbounds i8, ptr %v80, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t170) [ "funclet"(token %cl66) ]
  %t171 = getelementptr inbounds i8, ptr %v80, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t171) [ "funclet"(token %cl66) ]
  %t172 = getelementptr inbounds i8, ptr %v80, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t172) [ "funclet"(token %cl66) ]
  %t173 = getelementptr inbounds i8, ptr %v80, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t173) [ "funclet"(token %cl66) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v80) [ "funclet"(token %cl66) ]
  cleanupret from %cl66 unwind to caller
L67:
  %cl67 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t113) [ "funclet"(token %cl67) ]
  cleanupret from %cl67 unwind label %L66
L68:
  %cl68 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t117) [ "funclet"(token %cl68) ]
  cleanupret from %cl68 unwind label %L67
L69:
  %cl69 = cleanuppad within none []
  %t174 = getelementptr inbounds i8, ptr %t113, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t174) [ "funclet"(token %cl69) ]
  %t175 = getelementptr inbounds i8, ptr %t113, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t175) [ "funclet"(token %cl69) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t113) [ "funclet"(token %cl69) ]
  cleanupret from %cl69 unwind label %L66
L70:
  %cl70 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %t122) [ "funclet"(token %cl70) ]
  cleanupret from %cl70 unwind label %L69
L72:
  %cl72 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m8) [ "funclet"(token %cl72) ]
  cleanupret from %cl72 unwind to caller
L73:
  %cl73 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v82) [ "funclet"(token %cl73) ]
  cleanupret from %cl73 unwind label %L72
L74:
  %cl74 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m9) [ "funclet"(token %cl74) ]
  cleanupret from %cl74 unwind label %L73
L75:
  %cl75 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m10) [ "funclet"(token %cl75) ]
  cleanupret from %cl75 unwind to caller
L76:
  %cl76 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m11) [ "funclet"(token %cl76) ]
  cleanupret from %cl76 unwind label %L75
L77:
  %cl77 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m12) [ "funclet"(token %cl77) ]
  cleanupret from %cl77 unwind label %L76
L78:
  %cl78 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m13) [ "funclet"(token %cl78) ]
  cleanupret from %cl78 unwind label %L77
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 0, ptr %v86, align 4
  store i32 0, ptr %v87, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v87, align 4
  %t1 = icmp slt i32 %t0, 13
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v87, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t4 = phi i32 [ 2, %L5 ], [ 26, %L6 ]
  store i32 %t4, ptr %v88, align 4
  store i32 1, ptr %v89, align 4
  br label %L8
L8:
  %t5 = load i32, ptr %v89, align 4
  %t6 = load i32, ptr %v88, align 4
  %t7 = icmp sle i32 %t5, %t6
  br i1 %t7, label %L9, label %L11
L9:
  store i32 0, ptr @"?log@@3IA", align 4
  store i32 0, ptr @"?made@@3HA", align 4
  %t8 = load i32, ptr %v89, align 4
  store i32 %t8, ptr @"?throw_at@@3HA", align 4
  %t9 = load i32, ptr %v87, align 4
  invoke void @"?use@@YAXH@Z"(i32 %t9)
          to label %L15 unwind label %L12
L15:
  br label %L13
L12:
  %cs12 = catchswitch within none [label %L14] unwind to caller
L14:
  %cp14 = catchpad within %cs12 [ptr @"??_R0H@8", i32 0, ptr null]
  %t10 = load i32, ptr @"?log@@3IA", align 4
  %t11 = mul i32 %t10, 3
  %t12 = add i32 %t11, 2
  store i32 %t12, ptr @"?log@@3IA", align 4
  catchret from %cp14 to label %L13
L13:
  %t13 = load i32, ptr %v86, align 4
  %t14 = mul i32 %t13, 131
  %t15 = load i32, ptr @"?log@@3IA", align 4
  %t16 = add i32 %t14, %t15
  store i32 %t16, ptr %v86, align 4
  br label %L10
L10:
  %t17 = load i32, ptr %v89, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v89, align 4
  br label %L8
L11:
  br label %L3
L3:
  %t19 = load i32, ptr %v87, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v87, align 4
  br label %L1
L4:
  %t21 = load i32, ptr %v86, align 4
  %t22 = and i32 %t21, 16777215
  ret i32 %t22
}

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?log@@3IA", align 4
  br label %L2
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?start@Part@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?start@Part@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Part@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Other@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Other@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3IA", align 4
  %t1 = mul i32 %t0, 7
  %t2 = add i32 %t1, 1
  store i32 %t2, ptr @"?log@@3IA", align 4
  br label %L2
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1Other@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Other@@QEAA@H@Z"(ptr %this, i32 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Other@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Whole@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Part@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t2)
          to label %L5 unwind label %L1
L5:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t5)
          to label %L6 unwind label %L2
L6:
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t7)
          to label %L7 unwind label %L3
L7:
  %t9 = getelementptr inbounds i8, ptr %t4, i64 16
  %t10 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t9, i32 1)
          to label %L8 unwind label %L2
L8:
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t0) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %t2) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t5) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L2
}

$"??0Whole@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Reader@@QEAA@AEBUPart@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t1, i32 3)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Reader@@QEAA@AEBUPart@@0@Z" = comdat any

define linkonce_odr dso_local void @"?start@Part@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?made@@3HA", align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = load i32, ptr @"?throw_at@@3HA", align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t5, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"?start@Part@@QEAAXXZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

