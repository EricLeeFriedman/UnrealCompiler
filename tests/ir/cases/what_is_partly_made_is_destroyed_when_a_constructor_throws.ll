target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3IA" = internal global i32 0, align 4

@"?made@@3HA" = internal global i32 0, align 4

@"?throw_at@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  store ptr %a1, ptr %v78, align 8
  ret i32 1
}

define dso_local i32 @"?by_value@@YAHUPart@@0@Z"(ptr %a0, ptr %a1) personality ptr @__CxxFrameHandler3 {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  store ptr %a1, ptr %v81, align 8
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
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [8 x i8], align 8
  %m17 = alloca [8 x i8], align 8
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %m26 = alloca [8 x i8], align 8
  %m27 = alloca [8 x i8], align 8
  %v83 = alloca i32, align 4
  %v85 = alloca [20 x i8], align 4
  %v86 = alloca [20 x i8], align 4
  %v87 = alloca [24 x i8], align 4
  %v88 = alloca [20 x i8], align 4
  %v89 = alloca [16 x i8], align 4
  %v90 = alloca [2 x [2 x [4 x i8]]], align 4
  %v91 = alloca [84 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [2 x [20 x i8]], align 4
  %v94 = alloca ptr, align 8
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca ptr, align 8
  %v97 = alloca [24 x i8], align 4
  %v98 = alloca [20 x i8], align 4
  %v99 = alloca [20 x i8], align 4
  %v100 = alloca [60 x i8], align 4
  %v101 = alloca [60 x i8], align 4
  %v102 = alloca i32, align 4
  %e0 = getelementptr inbounds i8, ptr %v85, i64 4
  %e1 = getelementptr inbounds i8, ptr %v85, i64 12
  %e2 = getelementptr inbounds i8, ptr %v86, i64 4
  %e3 = getelementptr inbounds i8, ptr %v86, i64 16
  %e4 = getelementptr inbounds i8, ptr %v87, i64 4
  %e5 = getelementptr inbounds i8, ptr %e4, i64 4
  %e6 = getelementptr inbounds i8, ptr %v87, i64 16
  %e7 = getelementptr inbounds i8, ptr %v87, i64 20
  %e8 = getelementptr inbounds i8, ptr %v89, i64 4
  %e9 = getelementptr inbounds i8, ptr %v89, i64 12
  %e10 = getelementptr inbounds i8, ptr %v90, i64 8
  %e11 = getelementptr inbounds i8, ptr %v93, i64 4
  %e12 = getelementptr inbounds i8, ptr %v93, i64 12
  %e13 = getelementptr inbounds i8, ptr %v93, i64 20
  %e14 = getelementptr inbounds i8, ptr %e13, i64 4
  %e15 = getelementptr inbounds i8, ptr %e13, i64 12
  %e16 = getelementptr inbounds i8, ptr %v98, i64 4
  %e17 = getelementptr inbounds i8, ptr %v98, i64 16
  %e18 = getelementptr inbounds i8, ptr %v99, i64 4
  %e19 = getelementptr inbounds i8, ptr %e18, i64 4
  %e20 = getelementptr inbounds i8, ptr %v99, i64 16
  %e21 = getelementptr inbounds i8, ptr %v100, i64 4
  %e22 = getelementptr inbounds i8, ptr %v100, i64 44
  %e23 = getelementptr inbounds i8, ptr %e22, i64 4
  %e24 = getelementptr inbounds i8, ptr %e22, i64 8
  %e25 = getelementptr inbounds i8, ptr %v101, i64 4
  %e26 = getelementptr inbounds i8, ptr %v101, i64 44
  %e27 = getelementptr inbounds i8, ptr %e26, i64 4
  %e28 = getelementptr inbounds i8, ptr %e26, i64 8
  %e29 = getelementptr inbounds i8, ptr %v85, i64 8
  %e30 = getelementptr inbounds i8, ptr %e2, i64 8
  %e31 = getelementptr inbounds i8, ptr %e2, i64 4
  %e32 = getelementptr inbounds i8, ptr %e4, i64 8
  %e33 = getelementptr inbounds i8, ptr %e8, i64 4
  %e34 = getelementptr inbounds i8, ptr %v93, i64 8
  %e35 = getelementptr inbounds i8, ptr %v93, i64 16
  %e36 = getelementptr inbounds i8, ptr %e13, i64 8
  %e37 = getelementptr inbounds i8, ptr %e16, i64 8
  %e38 = getelementptr inbounds i8, ptr %e16, i64 4
  %e39 = getelementptr inbounds i8, ptr %e18, i64 8
  %e40 = getelementptr inbounds i8, ptr %e24, i64 4
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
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
    i32 13, label %L14
    i32 14, label %L15
    i32 15, label %L16
    i32 12, label %L17
  ]
L2:
  %t1 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m0, i32 2)
  %t2 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m1, i32 1)
          to label %L117 unwind label %L18
L117:
  %t3 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m1, ptr %m0)
          to label %L118 unwind label %L19
L118:
  call void @"??1Part@@QEAA@XZ"(ptr %m1)
  call void @"??1Part@@QEAA@XZ"(ptr %m0)
  br label %L1
L3:
  %t4 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m2, i32 2)
  %t5 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m3, i32 1)
          to label %L119 unwind label %L20
L119:
  %t6 = call i32 @"?by_value@@YAHUPart@@0@Z"(ptr %m3, ptr %m2)
  br label %L1
L4:
  %t7 = call ptr @"??0Part@@QEAA@XZ"(ptr %v85)
  %t8 = getelementptr inbounds i8, ptr %v85, i64 4
  %t9 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t8)
          to label %L120 unwind label %L22
L120:
  %t10 = getelementptr inbounds i8, ptr %v85, i64 4
  %t11 = getelementptr inbounds i8, ptr %v85, i64 8
  %t12 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t11)
          to label %L121 unwind label %L23
L121:
  %t13 = getelementptr inbounds i8, ptr %v85, i64 12
  %t14 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t13)
          to label %L122 unwind label %L24
L122:
  %t15 = getelementptr inbounds i8, ptr %v85, i64 12
  %t16 = getelementptr inbounds i8, ptr %v85, i64 16
  %t17 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t16, i32 5)
          to label %L123 unwind label %L25
L123:
  %t18 = getelementptr inbounds i8, ptr %v85, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t18)
  %t19 = getelementptr inbounds i8, ptr %v85, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %v85, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t20)
  %t21 = getelementptr inbounds i8, ptr %v85, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t21)
  call void @"??1Part@@QEAA@XZ"(ptr %v85)
  br label %L1
L5:
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 20, i1 false)
  %t22 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v86, i32 1)
  %t23 = getelementptr inbounds i8, ptr %v86, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 12, i1 false)
  store i64 0, ptr %m4, align 8
  %t24 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t23, i32 2)
          to label %L124 unwind label %L28
L124:
  store i64 1, ptr %m4, align 8
  %t25 = getelementptr inbounds i8, ptr %t23, i64 4
  %t26 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t25, i32 3)
          to label %L125 unwind label %L28
L125:
  store i64 2, ptr %m4, align 8
  %t27 = getelementptr inbounds i8, ptr %t23, i64 8
  %t28 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t27)
          to label %L126 unwind label %L28
L126:
  %t29 = getelementptr inbounds i8, ptr %v86, i64 4
  %t30 = getelementptr inbounds i8, ptr %v86, i64 16
  %t31 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t30, i32 4)
          to label %L127 unwind label %L29
L127:
  %t32 = getelementptr inbounds i8, ptr %v86, i64 16
  %t33 = getelementptr inbounds i8, ptr %v86, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t33)
  %t34 = getelementptr inbounds i8, ptr %v86, i64 4
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t35)
  %t36 = getelementptr inbounds i8, ptr %t34, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t36)
  call void @"??1Part@@QEAA@XZ"(ptr %t34)
  call void @"??1Part@@QEAA@XZ"(ptr %v86)
  br label %L1
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 20, i1 false)
  %t37 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v87, i32 1)
  %t38 = getelementptr inbounds i8, ptr %v87, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t38, i8 0, i64 12, i1 false)
  store i64 0, ptr %m5, align 8
  %t39 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t38, i32 2)
          to label %L128 unwind label %L33
L128:
  store i64 1, ptr %m5, align 8
  %t40 = getelementptr inbounds i8, ptr %t38, i64 4
  %t41 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t40)
          to label %L129 unwind label %L33
L129:
  %t42 = getelementptr inbounds i8, ptr %t40, i64 4
  %t43 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t42)
          to label %L130 unwind label %L34
L130:
  %t44 = getelementptr inbounds i8, ptr %v87, i64 4
  %t45 = getelementptr inbounds i8, ptr %v87, i64 16
  %t46 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t45)
          to label %L131 unwind label %L35
L131:
  %t47 = getelementptr inbounds i8, ptr %v87, i64 16
  %t48 = getelementptr inbounds i8, ptr %v87, i64 20
  %t49 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t48, i32 3)
          to label %L132 unwind label %L37
L132:
  %t50 = getelementptr inbounds i8, ptr %v87, i64 20
  %t51 = getelementptr inbounds i8, ptr %v87, i64 20
  call void @"??1Part@@QEAA@XZ"(ptr %t51)
  %t52 = getelementptr inbounds i8, ptr %v87, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t52)
  %t53 = getelementptr inbounds i8, ptr %v87, i64 4
  %t54 = getelementptr inbounds i8, ptr %t53, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t54)
  %t55 = getelementptr inbounds i8, ptr %t53, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t55)
  call void @"??1Part@@QEAA@XZ"(ptr %t53)
  call void @"??1Part@@QEAA@XZ"(ptr %v87)
  br label %L1
L7:
  %t56 = call ptr @"??0Whole@@QEAA@XZ"(ptr %v88)
  %t57 = getelementptr inbounds i8, ptr %v88, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t57)
  %t58 = getelementptr inbounds i8, ptr %v88, i64 8
  %t59 = getelementptr inbounds i8, ptr %t58, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t59)
  call void @"??1Part@@QEAA@XZ"(ptr %t58)
  %t60 = getelementptr inbounds i8, ptr %v88, i64 4
  call void @"??1Other@@QEAA@XZ"(ptr %t60)
  call void @"??1Part@@QEAA@XZ"(ptr %v88)
  br label %L1
L8:
  %t61 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v89, i32 1)
  %t62 = getelementptr inbounds i8, ptr %v89, i64 4
  %t63 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t62)
          to label %L133 unwind label %L41
L133:
  %t64 = getelementptr inbounds i8, ptr %t62, i64 4
  %t65 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t64)
          to label %L134 unwind label %L42
L134:
  %t66 = getelementptr inbounds i8, ptr %v89, i64 4
  %t67 = getelementptr inbounds i8, ptr %v89, i64 12
  %t68 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t67, i32 2)
          to label %L135 unwind label %L43
L135:
  %t69 = getelementptr inbounds i8, ptr %v89, i64 12
  %t70 = getelementptr inbounds i8, ptr %v89, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t70)
  %t71 = getelementptr inbounds i8, ptr %v89, i64 4
  %t72 = getelementptr inbounds i8, ptr %t71, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t72)
  call void @"??1Part@@QEAA@XZ"(ptr %t71)
  call void @"??1Part@@QEAA@XZ"(ptr %v89)
  br label %L1
L9:
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 16, i1 false)
  store i64 0, ptr %m6, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 8, i1 false)
  store i64 0, ptr %m7, align 8
  %t73 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v90, i32 1)
          to label %L136 unwind label %L47
L136:
  store i64 1, ptr %m7, align 8
  %t74 = getelementptr inbounds i8, ptr %v90, i64 4
  %t75 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t74, i32 2)
          to label %L137 unwind label %L47
L137:
  store i64 2, ptr %m7, align 8
  store i64 2, ptr %m6, align 8
  %t76 = getelementptr inbounds i8, ptr %v90, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t76, i8 0, i64 8, i1 false)
  store i64 0, ptr %m8, align 8
  %t77 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t76, i32 3)
          to label %L138 unwind label %L48
L138:
  store i64 1, ptr %m8, align 8
  %t78 = getelementptr inbounds i8, ptr %t76, i64 4
  %t79 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t78)
          to label %L139 unwind label %L48
L139:
  store i64 4, ptr %m6, align 8
  %t80 = getelementptr inbounds i8, ptr %v90, i64 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t81)
  call void @"??1Part@@QEAA@XZ"(ptr %t80)
  %t82 = getelementptr inbounds i8, ptr %v90, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t82)
  call void @"??1Part@@QEAA@XZ"(ptr %v90)
  br label %L1
L10:
  store i64 0, ptr %m9, align 8
  br label %L51
L51:
  %t83 = load i64, ptr %m9, align 8
  %t84 = icmp ult i64 %t83, 20
  br i1 %t84, label %L52, label %L53
L52:
  %t85 = getelementptr inbounds [4 x i8], ptr %v91, i64 %t83
  %t86 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t85)
          to label %L140 unwind label %L50
L140:
  %t87 = add i64 %t83, 1
  store i64 %t87, ptr %m9, align 8
  br label %L51
L53:
  %t88 = getelementptr inbounds i8, ptr %v91, i64 80
  %t89 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t88)
          to label %L141 unwind label %L54
L141:
  %t90 = getelementptr inbounds i8, ptr %v91, i64 80
  call void @"??1Other@@QEAA@XZ"(ptr %t90)
  store i64 20, ptr %m10, align 8
  br label %L56
L56:
  %t91 = load i64, ptr %m10, align 8
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %L57, label %L58
L57:
  %t93 = sub i64 %t91, 1
  store i64 %t93, ptr %m10, align 8
  %t94 = mul i64 %t93, 4
  %t95 = getelementptr inbounds i8, ptr %v91, i64 %t94
  call void @"??1Part@@QEAA@XZ"(ptr %t95)
  br label %L56
L58:
  br label %L1
L11:
  %t96 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m11, i32 2)
  %t97 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m12, i32 1)
          to label %L142 unwind label %L59
L142:
  %t98 = invoke ptr @"??0Reader@@QEAA@AEBUPart@@0@Z"(ptr %v92, ptr %m12, ptr %m11)
          to label %L143 unwind label %L60
L143:
  call void @"??1Part@@QEAA@XZ"(ptr %m12)
  call void @"??1Part@@QEAA@XZ"(ptr %m11)
  call void @"??1Part@@QEAA@XZ"(ptr %v92)
  br label %L1
L12:
  %t99 = call ptr @"??0Part@@QEAA@XZ"(ptr %v93)
  %t100 = getelementptr inbounds i8, ptr %v93, i64 4
  %t101 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t100)
          to label %L144 unwind label %L62
L144:
  %t102 = getelementptr inbounds i8, ptr %v93, i64 4
  %t103 = getelementptr inbounds i8, ptr %v93, i64 8
  %t104 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t103)
          to label %L145 unwind label %L63
L145:
  %t105 = getelementptr inbounds i8, ptr %v93, i64 12
  %t106 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t105)
          to label %L146 unwind label %L64
L146:
  %t107 = getelementptr inbounds i8, ptr %v93, i64 12
  %t108 = getelementptr inbounds i8, ptr %v93, i64 16
  %t109 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t108, i32 5)
          to label %L147 unwind label %L65
L147:
  %t110 = getelementptr inbounds i8, ptr %v93, i64 20
  %t111 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t110)
          to label %L148 unwind label %L66
L148:
  %t112 = getelementptr inbounds i8, ptr %t110, i64 4
  %t113 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t112)
          to label %L149 unwind label %L67
L149:
  %t114 = getelementptr inbounds i8, ptr %t110, i64 4
  %t115 = getelementptr inbounds i8, ptr %t110, i64 8
  %t116 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t115)
          to label %L150 unwind label %L68
L150:
  %t117 = getelementptr inbounds i8, ptr %t110, i64 12
  %t118 = invoke ptr @"??0Other@@QEAA@XZ"(ptr %t117)
          to label %L151 unwind label %L69
L151:
  %t119 = getelementptr inbounds i8, ptr %t110, i64 12
  %t120 = getelementptr inbounds i8, ptr %t110, i64 16
  %t121 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t120, i32 5)
          to label %L152 unwind label %L70
L152:
  %t122 = getelementptr inbounds i8, ptr %v93, i64 20
  %t123 = getelementptr inbounds i8, ptr %t122, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t123)
  %t124 = getelementptr inbounds i8, ptr %t122, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t124)
  %t125 = getelementptr inbounds i8, ptr %t122, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t125)
  %t126 = getelementptr inbounds i8, ptr %t122, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t126)
  call void @"??1Part@@QEAA@XZ"(ptr %t122)
  %t127 = getelementptr inbounds i8, ptr %v93, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t127)
  %t128 = getelementptr inbounds i8, ptr %v93, i64 12
  call void @"??1Other@@QEAA@XZ"(ptr %t128)
  %t129 = getelementptr inbounds i8, ptr %v93, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t129)
  %t130 = getelementptr inbounds i8, ptr %v93, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t130)
  call void @"??1Part@@QEAA@XZ"(ptr %v93)
  br label %L1
L13:
  %t131 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m13, i32 1)
  store ptr %m13, ptr %v94, align 8
  %t132 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v95, i32 2)
          to label %L153 unwind label %L72
L153:
  store ptr %v95, ptr %v96, align 8
  %t133 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m14, i32 3)
          to label %L154 unwind label %L73
L154:
  %t134 = load ptr, ptr %v94, align 8
  %t135 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %t134, ptr %m14)
          to label %L155 unwind label %L74
L155:
  call void @"??1Part@@QEAA@XZ"(ptr %m14)
  call void @"??1Part@@QEAA@XZ"(ptr %v95)
  call void @"??1Part@@QEAA@XZ"(ptr %m13)
  br label %L1
L14:
  %t136 = call ptr @"??0Given@@QEAA@XZ"(ptr %v97)
  %t137 = getelementptr inbounds i8, ptr %v97, i64 20
  call void @"??1Other@@QEAA@XZ"(ptr %t137)
  %t138 = getelementptr inbounds i8, ptr %v97, i64 12
  %t139 = getelementptr inbounds i8, ptr %t138, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t139)
  call void @"??1Part@@QEAA@XZ"(ptr %t138)
  %t140 = getelementptr inbounds i8, ptr %v97, i64 4
  %t141 = getelementptr inbounds i8, ptr %t140, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t141)
  call void @"??1Part@@QEAA@XZ"(ptr %t140)
  call void @"??1Part@@QEAA@XZ"(ptr %v97)
  br label %L1
L15:
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 20, i1 false)
  %t142 = call ptr @"??0Part@@QEAA@H@Z"(ptr %v98, i32 1)
  %t143 = getelementptr inbounds i8, ptr %v98, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t143, i8 0, i64 12, i1 false)
  store i64 0, ptr %m15, align 8
  %t144 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t143, i32 2)
          to label %L156 unwind label %L77
L156:
  store i64 1, ptr %m15, align 8
  %t145 = getelementptr inbounds i8, ptr %t143, i64 4
  %t146 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t145, i32 3)
          to label %L157 unwind label %L77
L157:
  store i64 2, ptr %m15, align 8
  %t147 = getelementptr inbounds i8, ptr %t143, i64 8
  %t148 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t147)
          to label %L158 unwind label %L77
L158:
  %t149 = getelementptr inbounds i8, ptr %v98, i64 4
  %t150 = getelementptr inbounds i8, ptr %v98, i64 16
  %t151 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t150, i32 4)
          to label %L159 unwind label %L78
L159:
  %t152 = getelementptr inbounds i8, ptr %v98, i64 16
  %t153 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v99, ptr %v98)
          to label %L160 unwind label %L80
L160:
  %t154 = getelementptr inbounds i8, ptr %v99, i64 4
  %t155 = getelementptr inbounds i8, ptr %v98, i64 4
  %t156 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t154, ptr %t155)
          to label %L161 unwind label %L81
L161:
  %t157 = getelementptr inbounds i8, ptr %t154, i64 4
  %t158 = getelementptr inbounds i8, ptr %t155, i64 4
  %t159 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t157, ptr %t158)
          to label %L162 unwind label %L82
L162:
  %t160 = getelementptr inbounds i8, ptr %t154, i64 8
  %t161 = getelementptr inbounds i8, ptr %t155, i64 8
  %t162 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t160, ptr %t161)
          to label %L163 unwind label %L83
L163:
  %t163 = getelementptr inbounds i8, ptr %v99, i64 16
  %t164 = getelementptr inbounds i8, ptr %v98, i64 16
  %t165 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t163, ptr %t164)
          to label %L164 unwind label %L84
L164:
  %t166 = getelementptr inbounds i8, ptr %v99, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t166)
  %t167 = getelementptr inbounds i8, ptr %v99, i64 4
  %t168 = getelementptr inbounds i8, ptr %t167, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t168)
  %t169 = getelementptr inbounds i8, ptr %t167, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t169)
  call void @"??1Part@@QEAA@XZ"(ptr %t167)
  call void @"??1Part@@QEAA@XZ"(ptr %v99)
  %t170 = getelementptr inbounds i8, ptr %v98, i64 16
  call void @"??1Other@@QEAA@XZ"(ptr %t170)
  %t171 = getelementptr inbounds i8, ptr %v98, i64 4
  %t172 = getelementptr inbounds i8, ptr %t171, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t172)
  %t173 = getelementptr inbounds i8, ptr %t171, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t173)
  call void @"??1Part@@QEAA@XZ"(ptr %t171)
  call void @"??1Part@@QEAA@XZ"(ptr %v98)
  br label %L1
L16:
  %t174 = call ptr @"??0Part@@QEAA@XZ"(ptr %v100)
  %t175 = getelementptr inbounds i8, ptr %v100, i64 4
  store i64 0, ptr %m16, align 8
  br label %L89
L89:
  %t176 = load i64, ptr %m16, align 8
  %t177 = icmp ult i64 %t176, 10
  br i1 %t177, label %L90, label %L91
L90:
  %t178 = getelementptr inbounds [4 x i8], ptr %t175, i64 %t176
  %t179 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t178)
          to label %L165 unwind label %L88
L165:
  %t180 = add i64 %t176, 1
  store i64 %t180, ptr %m16, align 8
  br label %L89
L91:
  %t181 = getelementptr inbounds i8, ptr %v100, i64 4
  %t182 = getelementptr inbounds i8, ptr %v100, i64 44
  %t183 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t182)
          to label %L166 unwind label %L92
L166:
  %t184 = getelementptr inbounds i8, ptr %t182, i64 4
  %t185 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t184)
          to label %L167 unwind label %L93
L167:
  %t186 = getelementptr inbounds i8, ptr %t182, i64 4
  %t187 = getelementptr inbounds i8, ptr %t182, i64 8
  %t188 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t187)
          to label %L168 unwind label %L94
L168:
  %t189 = getelementptr inbounds i8, ptr %t182, i64 8
  %t190 = getelementptr inbounds i8, ptr %t182, i64 12
  %t191 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t190)
          to label %L169 unwind label %L95
L169:
  %t192 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v101, ptr %v100)
          to label %L170 unwind label %L96
L170:
  %t193 = getelementptr inbounds i8, ptr %v101, i64 4
  %t194 = getelementptr inbounds i8, ptr %v100, i64 4
  store i64 0, ptr %m17, align 8
  br label %L99
L99:
  %t195 = load i64, ptr %m17, align 8
  %t196 = icmp ult i64 %t195, 10
  br i1 %t196, label %L100, label %L101
L100:
  %t197 = mul i64 %t195, 4
  %t198 = getelementptr inbounds i8, ptr %t193, i64 %t197
  %t199 = getelementptr inbounds i8, ptr %t194, i64 %t197
  %t200 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t198, ptr %t199)
          to label %L171 unwind label %L98
L171:
  %t202 = load i64, ptr %m17, align 8
  %t201 = add i64 %t202, 1
  store i64 %t201, ptr %m17, align 8
  br label %L99
L101:
  %t203 = getelementptr inbounds i8, ptr %v101, i64 44
  %t204 = getelementptr inbounds i8, ptr %v100, i64 44
  %t205 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t203, ptr %t204)
          to label %L172 unwind label %L102
L172:
  %t206 = getelementptr inbounds i8, ptr %t203, i64 4
  %t207 = getelementptr inbounds i8, ptr %t204, i64 4
  %t208 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t206, ptr %t207)
          to label %L173 unwind label %L103
L173:
  %t209 = getelementptr inbounds i8, ptr %t203, i64 8
  %t210 = getelementptr inbounds i8, ptr %t204, i64 8
  %t211 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t209, ptr %t210)
          to label %L174 unwind label %L104
L174:
  %t212 = getelementptr inbounds i8, ptr %t203, i64 12
  %t213 = getelementptr inbounds i8, ptr %t204, i64 12
  %t214 = invoke ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t212, ptr %t213)
          to label %L175 unwind label %L105
L175:
  %t215 = getelementptr inbounds i8, ptr %v101, i64 44
  %t216 = getelementptr inbounds i8, ptr %t215, i64 8
  %t217 = getelementptr inbounds i8, ptr %t216, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t217)
  call void @"??1Part@@QEAA@XZ"(ptr %t216)
  %t218 = getelementptr inbounds i8, ptr %t215, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t218)
  call void @"??1Part@@QEAA@XZ"(ptr %t215)
  %t219 = getelementptr inbounds i8, ptr %v101, i64 4
  store i64 10, ptr %m18, align 8
  br label %L107
L107:
  %t220 = load i64, ptr %m18, align 8
  %t221 = icmp ne i64 %t220, 0
  br i1 %t221, label %L108, label %L109
L108:
  %t222 = sub i64 %t220, 1
  store i64 %t222, ptr %m18, align 8
  %t223 = mul i64 %t222, 4
  %t224 = getelementptr inbounds i8, ptr %t219, i64 %t223
  call void @"??1Part@@QEAA@XZ"(ptr %t224)
  br label %L107
L109:
  call void @"??1Part@@QEAA@XZ"(ptr %v101)
  %t225 = getelementptr inbounds i8, ptr %v100, i64 44
  %t226 = getelementptr inbounds i8, ptr %t225, i64 8
  %t227 = getelementptr inbounds i8, ptr %t226, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t227)
  call void @"??1Part@@QEAA@XZ"(ptr %t226)
  %t228 = getelementptr inbounds i8, ptr %t225, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t228)
  call void @"??1Part@@QEAA@XZ"(ptr %t225)
  %t229 = getelementptr inbounds i8, ptr %v100, i64 4
  store i64 10, ptr %m19, align 8
  br label %L110
L110:
  %t230 = load i64, ptr %m19, align 8
  %t231 = icmp ne i64 %t230, 0
  br i1 %t231, label %L111, label %L112
L111:
  %t232 = sub i64 %t230, 1
  store i64 %t232, ptr %m19, align 8
  %t233 = mul i64 %t232, 4
  %t234 = getelementptr inbounds i8, ptr %t229, i64 %t233
  call void @"??1Part@@QEAA@XZ"(ptr %t234)
  br label %L110
L112:
  call void @"??1Part@@QEAA@XZ"(ptr %v100)
  br label %L1
L17:
  %t235 = call ptr @"??0Part@@QEAA@H@Z"(ptr %m20, i32 2)
  %t236 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m21, i32 1)
          to label %L176 unwind label %L113
L176:
  %t237 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m21, ptr %m20)
          to label %L177 unwind label %L114
L177:
  %t238 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m22, i32 4)
          to label %L178 unwind label %L114
L178:
  %t239 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %m23, i32 3)
          to label %L179 unwind label %L115
L179:
  %t240 = invoke i32 @"?by_reference@@YAHAEBUPart@@0@Z"(ptr %m23, ptr %m22)
          to label %L180 unwind label %L116
L180:
  %t241 = add nsw i32 %t237, %t240
  store i32 %t241, ptr %v102, align 4
  call void @"??1Part@@QEAA@XZ"(ptr %m23)
  call void @"??1Part@@QEAA@XZ"(ptr %m22)
  call void @"??1Part@@QEAA@XZ"(ptr %m21)
  call void @"??1Part@@QEAA@XZ"(ptr %m20)
  br label %L1
L1:
  ret void
L18:
  %cl18 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m0) [ "funclet"(token %cl18) ]
  cleanupret from %cl18 unwind to caller
L19:
  %cl19 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m1) [ "funclet"(token %cl19) ]
  cleanupret from %cl19 unwind label %L18
L20:
  %cl20 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m2) [ "funclet"(token %cl20) ]
  cleanupret from %cl20 unwind to caller
L22:
  %cl22 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v85) [ "funclet"(token %cl22) ]
  cleanupret from %cl22 unwind to caller
L23:
  %cl23 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e0) [ "funclet"(token %cl23) ]
  cleanupret from %cl23 unwind label %L22
L24:
  %cl24 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e29) [ "funclet"(token %cl24) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e0) [ "funclet"(token %cl24) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v85) [ "funclet"(token %cl24) ]
  cleanupret from %cl24 unwind to caller
L25:
  %cl25 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %e1) [ "funclet"(token %cl25) ]
  cleanupret from %cl25 unwind label %L24
L27:
  %cl27 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v86) [ "funclet"(token %cl27) ]
  cleanupret from %cl27 unwind to caller
L28:
  %cl28 = cleanuppad within none []
  br label %L181
L181:
  %t244 = load i64, ptr %m4, align 8
  %t245 = icmp ne i64 %t244, 0
  br i1 %t245, label %L182, label %L183
L182:
  %t246 = sub i64 %t244, 1
  store i64 %t246, ptr %m4, align 8
  %t247 = mul i64 %t246, 4
  %t248 = getelementptr inbounds i8, ptr %e2, i64 %t247
  call void @"??1Part@@QEAA@XZ"(ptr %t248) [ "funclet"(token %cl28) ]
  br label %L181
L183:
  cleanupret from %cl28 unwind label %L27
L29:
  %cl29 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e30) [ "funclet"(token %cl29) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e31) [ "funclet"(token %cl29) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e2) [ "funclet"(token %cl29) ]
  cleanupret from %cl29 unwind label %L27
L32:
  %cl32 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v87) [ "funclet"(token %cl32) ]
  cleanupret from %cl32 unwind to caller
L33:
  %cl33 = cleanuppad within none []
  br label %L184
L184:
  %t251 = load i64, ptr %m5, align 8
  %t252 = icmp ne i64 %t251, 0
  br i1 %t252, label %L185, label %L186
L185:
  %t253 = sub i64 %t251, 1
  store i64 %t253, ptr %m5, align 8
  %t254 = mul i64 %t253, 4
  %t255 = getelementptr inbounds i8, ptr %e4, i64 %t254
  call void @"??1Part@@QEAA@XZ"(ptr %t255) [ "funclet"(token %cl33) ]
  br label %L184
L186:
  cleanupret from %cl33 unwind label %L32
L34:
  %cl34 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e5) [ "funclet"(token %cl34) ]
  cleanupret from %cl34 unwind label %L33
L35:
  %cl35 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e32) [ "funclet"(token %cl35) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e5) [ "funclet"(token %cl35) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e4) [ "funclet"(token %cl35) ]
  cleanupret from %cl35 unwind label %L32
L37:
  %cl37 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %e6) [ "funclet"(token %cl37) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e32) [ "funclet"(token %cl37) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e5) [ "funclet"(token %cl37) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e4) [ "funclet"(token %cl37) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v87) [ "funclet"(token %cl37) ]
  cleanupret from %cl37 unwind to caller
L41:
  %cl41 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v89) [ "funclet"(token %cl41) ]
  cleanupret from %cl41 unwind to caller
L42:
  %cl42 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e8) [ "funclet"(token %cl42) ]
  cleanupret from %cl42 unwind label %L41
L43:
  %cl43 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e33) [ "funclet"(token %cl43) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e8) [ "funclet"(token %cl43) ]
  cleanupret from %cl43 unwind label %L41
L46:
  %cl46 = cleanuppad within none []
  br label %L187
L187:
  %t263 = load i64, ptr %m6, align 8
  %t264 = icmp ne i64 %t263, 0
  br i1 %t264, label %L188, label %L189
L188:
  %t265 = sub i64 %t263, 1
  store i64 %t265, ptr %m6, align 8
  %t266 = mul i64 %t265, 4
  %t267 = getelementptr inbounds i8, ptr %v90, i64 %t266
  call void @"??1Part@@QEAA@XZ"(ptr %t267) [ "funclet"(token %cl46) ]
  br label %L187
L189:
  cleanupret from %cl46 unwind to caller
L47:
  %cl47 = cleanuppad within none []
  br label %L190
L190:
  %t268 = load i64, ptr %m7, align 8
  %t269 = icmp ne i64 %t268, 0
  br i1 %t269, label %L191, label %L192
L191:
  %t270 = sub i64 %t268, 1
  store i64 %t270, ptr %m7, align 8
  %t271 = mul i64 %t270, 4
  %t272 = getelementptr inbounds i8, ptr %v90, i64 %t271
  call void @"??1Part@@QEAA@XZ"(ptr %t272) [ "funclet"(token %cl47) ]
  br label %L190
L192:
  cleanupret from %cl47 unwind label %L46
L48:
  %cl48 = cleanuppad within none []
  br label %L193
L193:
  %t273 = load i64, ptr %m8, align 8
  %t274 = icmp ne i64 %t273, 0
  br i1 %t274, label %L194, label %L195
L194:
  %t275 = sub i64 %t273, 1
  store i64 %t275, ptr %m8, align 8
  %t276 = mul i64 %t275, 4
  %t277 = getelementptr inbounds i8, ptr %e10, i64 %t276
  call void @"??1Part@@QEAA@XZ"(ptr %t277) [ "funclet"(token %cl48) ]
  br label %L193
L195:
  cleanupret from %cl48 unwind label %L46
L50:
  %cl50 = cleanuppad within none []
  br label %L196
L196:
  %t278 = load i64, ptr %m9, align 8
  %t279 = icmp ne i64 %t278, 0
  br i1 %t279, label %L197, label %L198
L197:
  %t280 = sub i64 %t278, 1
  store i64 %t280, ptr %m9, align 8
  %t281 = mul i64 %t280, 4
  %t282 = getelementptr inbounds i8, ptr %v91, i64 %t281
  call void @"??1Part@@QEAA@XZ"(ptr %t282) [ "funclet"(token %cl50) ]
  br label %L196
L198:
  cleanupret from %cl50 unwind to caller
L54:
  %cl54 = cleanuppad within none []
  store i64 20, ptr %m24, align 8
  br label %L199
L199:
  %t283 = load i64, ptr %m24, align 8
  %t284 = icmp ne i64 %t283, 0
  br i1 %t284, label %L200, label %L201
L200:
  %t285 = sub i64 %t283, 1
  store i64 %t285, ptr %m24, align 8
  %t286 = mul i64 %t285, 4
  %t287 = getelementptr inbounds i8, ptr %v91, i64 %t286
  call void @"??1Part@@QEAA@XZ"(ptr %t287) [ "funclet"(token %cl54) ]
  br label %L199
L201:
  cleanupret from %cl54 unwind to caller
L59:
  %cl59 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m11) [ "funclet"(token %cl59) ]
  cleanupret from %cl59 unwind to caller
L60:
  %cl60 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m12) [ "funclet"(token %cl60) ]
  cleanupret from %cl60 unwind label %L59
L62:
  %cl62 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v93) [ "funclet"(token %cl62) ]
  cleanupret from %cl62 unwind to caller
L63:
  %cl63 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e11) [ "funclet"(token %cl63) ]
  cleanupret from %cl63 unwind label %L62
L64:
  %cl64 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e34) [ "funclet"(token %cl64) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e11) [ "funclet"(token %cl64) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v93) [ "funclet"(token %cl64) ]
  cleanupret from %cl64 unwind to caller
L65:
  %cl65 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %e12) [ "funclet"(token %cl65) ]
  cleanupret from %cl65 unwind label %L64
L66:
  %cl66 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e35) [ "funclet"(token %cl66) ]
  call void @"??1Other@@QEAA@XZ"(ptr %e12) [ "funclet"(token %cl66) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e34) [ "funclet"(token %cl66) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e11) [ "funclet"(token %cl66) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v93) [ "funclet"(token %cl66) ]
  cleanupret from %cl66 unwind to caller
L67:
  %cl67 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e13) [ "funclet"(token %cl67) ]
  cleanupret from %cl67 unwind label %L66
L68:
  %cl68 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e14) [ "funclet"(token %cl68) ]
  cleanupret from %cl68 unwind label %L67
L69:
  %cl69 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e36) [ "funclet"(token %cl69) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e14) [ "funclet"(token %cl69) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e13) [ "funclet"(token %cl69) ]
  cleanupret from %cl69 unwind label %L66
L70:
  %cl70 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %e15) [ "funclet"(token %cl70) ]
  cleanupret from %cl70 unwind label %L69
L72:
  %cl72 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m13) [ "funclet"(token %cl72) ]
  cleanupret from %cl72 unwind to caller
L73:
  %cl73 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v95) [ "funclet"(token %cl73) ]
  cleanupret from %cl73 unwind label %L72
L74:
  %cl74 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m14) [ "funclet"(token %cl74) ]
  cleanupret from %cl74 unwind label %L73
L76:
  %cl76 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v98) [ "funclet"(token %cl76) ]
  cleanupret from %cl76 unwind to caller
L77:
  %cl77 = cleanuppad within none []
  br label %L202
L202:
  %t296 = load i64, ptr %m15, align 8
  %t297 = icmp ne i64 %t296, 0
  br i1 %t297, label %L203, label %L204
L203:
  %t298 = sub i64 %t296, 1
  store i64 %t298, ptr %m15, align 8
  %t299 = mul i64 %t298, 4
  %t300 = getelementptr inbounds i8, ptr %e16, i64 %t299
  call void @"??1Part@@QEAA@XZ"(ptr %t300) [ "funclet"(token %cl77) ]
  br label %L202
L204:
  cleanupret from %cl77 unwind label %L76
L78:
  %cl78 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e37) [ "funclet"(token %cl78) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e38) [ "funclet"(token %cl78) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e16) [ "funclet"(token %cl78) ]
  cleanupret from %cl78 unwind label %L76
L80:
  %cl80 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %e17) [ "funclet"(token %cl80) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e37) [ "funclet"(token %cl80) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e38) [ "funclet"(token %cl80) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e16) [ "funclet"(token %cl80) ]
  call void @"??1Part@@QEAA@XZ"(ptr %v98) [ "funclet"(token %cl80) ]
  cleanupret from %cl80 unwind to caller
L81:
  %cl81 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v99) [ "funclet"(token %cl81) ]
  cleanupret from %cl81 unwind label %L80
L82:
  %cl82 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e18) [ "funclet"(token %cl82) ]
  cleanupret from %cl82 unwind label %L81
L83:
  %cl83 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e19) [ "funclet"(token %cl83) ]
  cleanupret from %cl83 unwind label %L82
L84:
  %cl84 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e39) [ "funclet"(token %cl84) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e19) [ "funclet"(token %cl84) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e18) [ "funclet"(token %cl84) ]
  cleanupret from %cl84 unwind label %L81
L87:
  %cl87 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v100) [ "funclet"(token %cl87) ]
  cleanupret from %cl87 unwind to caller
L88:
  %cl88 = cleanuppad within none []
  br label %L205
L205:
  %t309 = load i64, ptr %m16, align 8
  %t310 = icmp ne i64 %t309, 0
  br i1 %t310, label %L206, label %L207
L206:
  %t311 = sub i64 %t309, 1
  store i64 %t311, ptr %m16, align 8
  %t312 = mul i64 %t311, 4
  %t313 = getelementptr inbounds i8, ptr %e21, i64 %t312
  call void @"??1Part@@QEAA@XZ"(ptr %t313) [ "funclet"(token %cl88) ]
  br label %L205
L207:
  cleanupret from %cl88 unwind label %L87
L92:
  %cl92 = cleanuppad within none []
  store i64 10, ptr %m25, align 8
  br label %L208
L208:
  %t314 = load i64, ptr %m25, align 8
  %t315 = icmp ne i64 %t314, 0
  br i1 %t315, label %L209, label %L210
L209:
  %t316 = sub i64 %t314, 1
  store i64 %t316, ptr %m25, align 8
  %t317 = mul i64 %t316, 4
  %t318 = getelementptr inbounds i8, ptr %e21, i64 %t317
  call void @"??1Part@@QEAA@XZ"(ptr %t318) [ "funclet"(token %cl92) ]
  br label %L208
L210:
  cleanupret from %cl92 unwind label %L87
L93:
  %cl93 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e22) [ "funclet"(token %cl93) ]
  cleanupret from %cl93 unwind label %L92
L94:
  %cl94 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e23) [ "funclet"(token %cl94) ]
  cleanupret from %cl94 unwind label %L93
L95:
  %cl95 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e24) [ "funclet"(token %cl95) ]
  cleanupret from %cl95 unwind label %L94
L96:
  %cl96 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e40) [ "funclet"(token %cl96) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e24) [ "funclet"(token %cl96) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e23) [ "funclet"(token %cl96) ]
  call void @"??1Part@@QEAA@XZ"(ptr %e22) [ "funclet"(token %cl96) ]
  store i64 10, ptr %m26, align 8
  br label %L211
L211:
  %t324 = load i64, ptr %m26, align 8
  %t325 = icmp ne i64 %t324, 0
  br i1 %t325, label %L212, label %L213
L212:
  %t326 = sub i64 %t324, 1
  store i64 %t326, ptr %m26, align 8
  %t327 = mul i64 %t326, 4
  %t328 = getelementptr inbounds i8, ptr %e21, i64 %t327
  call void @"??1Part@@QEAA@XZ"(ptr %t328) [ "funclet"(token %cl96) ]
  br label %L211
L213:
  call void @"??1Part@@QEAA@XZ"(ptr %v100) [ "funclet"(token %cl96) ]
  cleanupret from %cl96 unwind to caller
L97:
  %cl97 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %v101) [ "funclet"(token %cl97) ]
  cleanupret from %cl97 unwind label %L96
L98:
  %cl98 = cleanuppad within none []
  br label %L214
L214:
  %t329 = load i64, ptr %m17, align 8
  %t330 = icmp ne i64 %t329, 0
  br i1 %t330, label %L215, label %L216
L215:
  %t331 = sub i64 %t329, 1
  store i64 %t331, ptr %m17, align 8
  %t332 = mul i64 %t331, 4
  %t333 = getelementptr inbounds i8, ptr %e25, i64 %t332
  call void @"??1Part@@QEAA@XZ"(ptr %t333) [ "funclet"(token %cl98) ]
  br label %L214
L216:
  cleanupret from %cl98 unwind label %L97
L102:
  %cl102 = cleanuppad within none []
  store i64 10, ptr %m27, align 8
  br label %L217
L217:
  %t334 = load i64, ptr %m27, align 8
  %t335 = icmp ne i64 %t334, 0
  br i1 %t335, label %L218, label %L219
L218:
  %t336 = sub i64 %t334, 1
  store i64 %t336, ptr %m27, align 8
  %t337 = mul i64 %t336, 4
  %t338 = getelementptr inbounds i8, ptr %e25, i64 %t337
  call void @"??1Part@@QEAA@XZ"(ptr %t338) [ "funclet"(token %cl102) ]
  br label %L217
L219:
  cleanupret from %cl102 unwind label %L97
L103:
  %cl103 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e26) [ "funclet"(token %cl103) ]
  cleanupret from %cl103 unwind label %L102
L104:
  %cl104 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e27) [ "funclet"(token %cl104) ]
  cleanupret from %cl104 unwind label %L103
L105:
  %cl105 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %e28) [ "funclet"(token %cl105) ]
  cleanupret from %cl105 unwind label %L104
L113:
  %cl113 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m20) [ "funclet"(token %cl113) ]
  cleanupret from %cl113 unwind to caller
L114:
  %cl114 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m21) [ "funclet"(token %cl114) ]
  cleanupret from %cl114 unwind label %L113
L115:
  %cl115 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m22) [ "funclet"(token %cl115) ]
  cleanupret from %cl115 unwind label %L114
L116:
  %cl116 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %m23) [ "funclet"(token %cl116) ]
  cleanupret from %cl116 unwind label %L115
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v104 = alloca i32, align 4
  %v105 = alloca i32, align 4
  %v106 = alloca i32, align 4
  %v107 = alloca i32, align 4
  %v108 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  store i32 0, ptr %v105, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v105, align 4
  %t1 = icmp slt i32 %t0, 16
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v105, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t4 = phi i32 [ 2, %L5 ], [ 34, %L6 ]
  store i32 %t4, ptr %v106, align 4
  store i32 1, ptr %v107, align 4
  br label %L8
L8:
  %t5 = load i32, ptr %v107, align 4
  %t6 = load i32, ptr %v106, align 4
  %t7 = icmp sle i32 %t5, %t6
  br i1 %t7, label %L9, label %L11
L9:
  store i32 0, ptr @"?log@@3IA", align 4
  store i32 0, ptr @"?made@@3HA", align 4
  %t8 = load i32, ptr %v107, align 4
  store i32 %t8, ptr @"?throw_at@@3HA", align 4
  %t9 = load i32, ptr %v105, align 4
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
  %t13 = load i32, ptr %v104, align 4
  %t14 = mul i32 %t13, 131
  %t15 = load i32, ptr @"?log@@3IA", align 4
  %t16 = add i32 %t14, %t15
  store i32 %t16, ptr %v104, align 4
  br label %L10
L10:
  %t17 = load i32, ptr %v107, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v107, align 4
  br label %L8
L11:
  br label %L3
L3:
  %t19 = load i32, ptr %v105, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v105, align 4
  br label %L1
L4:
  %t21 = load i32, ptr %v104, align 4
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
          to label %L6 unwind label %L1
L6:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t5)
          to label %L7 unwind label %L2
L7:
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t7)
          to label %L8 unwind label %L3
L8:
  %t9 = getelementptr inbounds i8, ptr %t4, i64 8
  %t10 = getelementptr inbounds i8, ptr %t4, i64 16
  %t11 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t10, i32 1)
          to label %L9 unwind label %L4
L9:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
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
L4:
  %cl4 = cleanuppad within none []
  %t13 = getelementptr inbounds i8, ptr %t9, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t13) [ "funclet"(token %cl4) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t9) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L2
}

$"??0Whole@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Reader@@QEAA@AEBUPart@@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  store ptr %a1, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t1, i32 3)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Reader@@QEAA@AEBUPart@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Given@@QEAA@XZ"(ptr %this) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v65 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@H@Z"(ptr %t1, i32 1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i64 0, ptr %m0, align 8
  %t4 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t3, i32 2)
          to label %L8 unwind label %L2
L8:
  store i64 1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %t5, i32 3)
          to label %L9 unwind label %L2
L9:
  store i64 2, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t7)
          to label %L10 unwind label %L3
L10:
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  %t10 = invoke ptr @"??0Part@@QEAA@XZ"(ptr %t9)
          to label %L11 unwind label %L4
L11:
  %t11 = getelementptr inbounds i8, ptr %t1, i64 12
  %t12 = getelementptr inbounds i8, ptr %t1, i64 20
  %t13 = invoke ptr @"??0Other@@QEAA@H@Z"(ptr %t12, i32 4)
          to label %L12 unwind label %L5
L12:
  %t14 = invoke ptr @"??0Part@@QEAA@H@Z"(ptr %v65, i32 5)
          to label %L13 unwind label %L6
L13:
  call void @"??1Part@@QEAA@XZ"(ptr %v65)
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
L1:
  %cl1 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t1) [ "funclet"(token %cl1) ]
  cleanupret from %cl1 unwind to caller
L2:
  %cl2 = cleanuppad within none []
  br label %L14
L14:
  %t16 = load i64, ptr %m0, align 8
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %L15, label %L16
L15:
  %t18 = sub i64 %t16, 1
  store i64 %t18, ptr %m0, align 8
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t3, i64 %t19
  call void @"??1Part@@QEAA@XZ"(ptr %t20) [ "funclet"(token %cl2) ]
  br label %L14
L16:
  cleanupret from %cl2 unwind label %L1
L3:
  %cl3 = cleanuppad within none []
  %t21 = getelementptr inbounds i8, ptr %t3, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t21) [ "funclet"(token %cl3) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t3) [ "funclet"(token %cl3) ]
  cleanupret from %cl3 unwind label %L1
L4:
  %cl4 = cleanuppad within none []
  call void @"??1Part@@QEAA@XZ"(ptr %t7) [ "funclet"(token %cl4) ]
  cleanupret from %cl4 unwind label %L3
L5:
  %cl5 = cleanuppad within none []
  %t22 = getelementptr inbounds i8, ptr %t11, i64 4
  call void @"??1Part@@QEAA@XZ"(ptr %t22) [ "funclet"(token %cl5) ]
  call void @"??1Part@@QEAA@XZ"(ptr %t11) [ "funclet"(token %cl5) ]
  cleanupret from %cl5 unwind label %L3
L6:
  %cl6 = cleanuppad within none []
  call void @"??1Other@@QEAA@XZ"(ptr %t12) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind label %L5
}

$"??0Given@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"?start@Part@@QEAAXXZ"(ptr %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Part@@QEAA@AEBU0@@Z" = comdat any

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

