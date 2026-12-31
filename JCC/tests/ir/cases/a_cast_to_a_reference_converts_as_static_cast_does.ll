target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@@3UA@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr @"?$RT1@ge@@3AEBUE@@EB", ptr @"?ga@@3UA@@A")
  store ptr @"?$RT1@ge@@3AEBUE@@EB", ptr @"?ge@@3AEBUE@@EB", align 8
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$RT1@ge@@3AEBUE@@EB" = internal global [12 x i8] zeroinitializer, align 4

@"?ge@@3AEBUE@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr @"?$RT1@gs@@3AEBUE@@EB", ptr @"?ga@@3UA@@A")
  store ptr @"?$RT1@gs@@3AEBUE@@EB", ptr @"?gs@@3AEBUE@@EB", align 8
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?$RT1@gs@@3AEBUE@@EB" = internal global [12 x i8] zeroinitializer, align 4

@"?gs@@3AEBUE@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?by@@YAHAEBUE@@@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [1 x i8], align 1
  store i8 0, ptr %m8, align 1
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [12 x i8], align 4
  %m11 = alloca [1 x i8], align 1
  store i8 0, ptr %m11, align 1
  %m12 = alloca [1 x i8], align 1
  store i8 0, ptr %m12, align 1
  %m13 = alloca [1 x i8], align 1
  store i8 0, ptr %m13, align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [2 x i8], align 2
  %m17 = alloca [2 x i8], align 2
  %m18 = alloca [12 x i8], align 4
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [12 x i8], align 4
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [12 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca [12 x i8], align 4
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  %v81 = alloca [12 x i8], align 4
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca [12 x i8], align 4
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 3, ptr %v69, align 4
  store i32 0, ptr %v70, align 4
  %t0 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m0, ptr %v69)
  store ptr %m0, ptr %v71, align 8
  %t1 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m1, ptr %v69)
  store ptr %m1, ptr %v72, align 8
  %t2 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m2, ptr %v69)
  store ptr %m2, ptr %v73, align 8
  %t3 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m3, ptr %v69)
  store ptr %m3, ptr %v74, align 8
  %t4 = load ptr, ptr %v71, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 30
  br i1 %t6, label %L2, label %L1
L1:
  %t7 = load ptr, ptr %v72, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp ne i32 %t8, 30
  br label %L2
L2:
  %t10 = phi i1 [ true, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L4, label %L3
L3:
  %t11 = load ptr, ptr %v73, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 30
  br label %L4
L4:
  %t14 = phi i1 [ true, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L6, label %L5
L5:
  %t15 = load ptr, ptr %v74, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp ne i32 %t16, 30
  br label %L6
L6:
  %t18 = phi i1 [ true, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = load i32, ptr %v70, align 4
  %t20 = or i32 %t19, 1
  store i32 %t20, ptr %v70, align 4
  br label %L8
L8:
  %t21 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m4, ptr %v69)
  store ptr %m4, ptr %v75, align 8
  %t22 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m5, ptr %v69)
  %t23 = getelementptr inbounds i8, ptr %m5, i64 4
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  store ptr %t26, ptr %v76, align 8
  %t27 = load ptr, ptr %v75, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp ne i32 %t28, 30
  br i1 %t29, label %L10, label %L9
L9:
  %t30 = load ptr, ptr %v76, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp ne i32 %t31, 7
  br label %L10
L10:
  %t33 = phi i1 [ true, %L8 ], [ %t32, %L9 ]
  br i1 %t33, label %L11, label %L12
L11:
  %t34 = load i32, ptr %v70, align 4
  %t35 = or i32 %t34, 2
  store i32 %t35, ptr %v70, align 4
  br label %L12
L12:
  %t36 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %v77, ptr %v69)
  %t37 = load i32, ptr %v69, align 4
  %t38 = icmp eq i32 %t37, 3
  br i1 %t38, label %L13, label %L14
L13:
  %t39 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m6, ptr %v69)
  store i8 1, ptr %m7, align 1
  br label %L15
L14:
  br label %L15
L15:
  %t40 = phi ptr [ %m6, %L13 ], [ %v77, %L14 ]
  store ptr %t40, ptr %v78, align 8
  %t43 = ptrtoint ptr %t40 to i64
  %t44 = ptrtoint ptr %m6 to i64
  %t41 = sub i64 %t43, %t44
  %t42 = icmp ult i64 %t41, 12
  %t46 = load i8, ptr %m7, align 1
  %t45 = icmp ne i8 %t46, 0
  store i8 0, ptr %m7, align 1
  %t47 = and i1 %t45, %t42
  %t48 = xor i1 %t42, true
  %t49 = and i1 %t45, %t48
  %t50 = zext i1 %t47 to i8
  %t51 = zext i1 %t49 to i8
  store i8 %t50, ptr %m8, align 1
  store i8 %t51, ptr %m9, align 1
  %t52 = load i8, ptr %m9, align 1
  %t53 = icmp ne i8 %t52, 0
  br i1 %t53, label %L16, label %L17
L16:
  call void @"??1E@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m9, align 1
  br label %L17
L17:
  %t54 = load i32, ptr %v69, align 4
  %t55 = icmp eq i32 %t54, 4
  br i1 %t55, label %L18, label %L19
L18:
  %t56 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m10, ptr %v69)
  store i8 1, ptr %m11, align 1
  br label %L20
L19:
  br label %L20
L20:
  %t57 = phi ptr [ %m10, %L18 ], [ %v77, %L19 ]
  store ptr %t57, ptr %v79, align 8
  %t60 = ptrtoint ptr %t57 to i64
  %t61 = ptrtoint ptr %m10 to i64
  %t58 = sub i64 %t60, %t61
  %t59 = icmp ult i64 %t58, 12
  %t63 = load i8, ptr %m11, align 1
  %t62 = icmp ne i8 %t63, 0
  store i8 0, ptr %m11, align 1
  %t64 = and i1 %t62, %t59
  %t65 = xor i1 %t59, true
  %t66 = and i1 %t62, %t65
  %t67 = zext i1 %t64 to i8
  %t68 = zext i1 %t66 to i8
  store i8 %t67, ptr %m12, align 1
  store i8 %t68, ptr %m13, align 1
  %t69 = load i8, ptr %m13, align 1
  %t70 = icmp ne i8 %t69, 0
  br i1 %t70, label %L21, label %L22
L21:
  call void @"??1E@@QEAA@XZ"(ptr %m10)
  store i8 0, ptr %m13, align 1
  br label %L22
L22:
  %t71 = load ptr, ptr %v78, align 8
  %t72 = load i32, ptr %t71, align 4
  %t73 = icmp ne i32 %t72, 30
  br i1 %t73, label %L24, label %L23
L23:
  %t74 = load ptr, ptr %v79, align 8
  %t75 = load i32, ptr %t74, align 4
  %t76 = icmp ne i32 %t75, 30
  br label %L24
L24:
  %t77 = phi i1 [ true, %L22 ], [ %t76, %L23 ]
  br i1 %t77, label %L25, label %L26
L25:
  %t78 = load i32, ptr %v70, align 4
  %t79 = or i32 %t78, 4
  store i32 %t79, ptr %v70, align 4
  br label %L26
L26:
  store i32 3, ptr %v80, align 4
  %t80 = load i32, ptr %v80, align 4
  %t81 = call ptr @"??0T@@QEAA@H@Z"(ptr %m14, i32 %t80)
  %t82 = load i32, ptr %m14, align 4
  %t83 = icmp ne i32 %t82, 4
  br i1 %t83, label %L28, label %L27
L27:
  %t84 = load i32, ptr %v80, align 4
  %t85 = call ptr @"??0T@@QEAA@H@Z"(ptr %m15, i32 %t84)
  %t86 = load i32, ptr %m15, align 4
  %t87 = icmp ne i32 %t86, 4
  br label %L28
L28:
  %t88 = phi i1 [ true, %L26 ], [ %t87, %L27 ]
  br i1 %t88, label %L29, label %L30
L29:
  %t89 = load i32, ptr %v70, align 4
  %t90 = or i32 %t89, 8
  store i32 %t90, ptr %v70, align 4
  br label %L30
L30:
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 12, i1 false)
  store i32 1, ptr %v81, align 4
  %t91 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 2, ptr %t91, align 4
  %t92 = getelementptr inbounds i8, ptr %v81, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t92, i8 0, i64 4, i1 false)
  store i32 3, ptr %t92, align 4
  %t93 = call ptr @"??BW@@QEAAAEAHXZ"(ptr %v81)
  %t94 = load i32, ptr %t93, align 4
  %t95 = icmp ne i32 %t94, 2
  br i1 %t95, label %L32, label %L31
L31:
  %t96 = call ptr @"??BW@@QEAAAEAHXZ"(ptr %v81)
  %t97 = load i32, ptr %t96, align 4
  %t98 = icmp ne i32 %t97, 2
  br label %L32
L32:
  %t99 = phi i1 [ true, %L30 ], [ %t98, %L31 ]
  br i1 %t99, label %L34, label %L33
L33:
  %t100 = call ptr @"??BW@@QEAAAEBUA@@XZ"(ptr %v81)
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp ne i32 %t101, 3
  br label %L34
L34:
  %t103 = phi i1 [ true, %L32 ], [ %t102, %L33 ]
  br i1 %t103, label %L35, label %L36
L35:
  %t104 = load i32, ptr %v70, align 4
  %t105 = or i32 %t104, 16
  store i32 %t105, ptr %v70, align 4
  br label %L36
L36:
  %t106 = load i32, ptr %v81, align 4
  %t107 = icmp ne i32 %t106, 1
  br i1 %t107, label %L37, label %L38
L37:
  %t108 = load i32, ptr %v70, align 4
  %t109 = or i32 %t108, 32
  store i32 %t109, ptr %v70, align 4
  br label %L38
L38:
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 8, i1 false)
  store i32 1, ptr %v82, align 4
  %t110 = getelementptr inbounds i8, ptr %v82, i64 4
  store i32 2, ptr %t110, align 4
  %t111 = call i16 @"??BX@@QEBAFXZ"(ptr %v82)
  store i16 %t111, ptr %m16, align 2
  %t112 = load i16, ptr %m16, align 2
  %t113 = sext i16 %t112 to i32
  %t114 = icmp ne i32 %t113, 2
  br i1 %t114, label %L40, label %L39
L39:
  %t115 = call i16 @"??BX@@QEBAFXZ"(ptr %v82)
  store i16 %t115, ptr %m17, align 2
  %t116 = load i16, ptr %m17, align 2
  %t117 = sext i16 %t116 to i32
  %t118 = icmp ne i32 %t117, 2
  br label %L40
L40:
  %t119 = phi i1 [ true, %L38 ], [ %t118, %L39 ]
  br i1 %t119, label %L41, label %L42
L41:
  %t120 = load i32, ptr %v70, align 4
  %t121 = or i32 %t120, 64
  store i32 %t121, ptr %v70, align 4
  br label %L42
L42:
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 12, i1 false)
  store i32 1, ptr %v83, align 4
  %t122 = getelementptr inbounds i8, ptr %v83, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t122, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t122, i8 0, i64 4, i1 false)
  store i32 4, ptr %t122, align 4
  %t123 = getelementptr inbounds i8, ptr %t122, i64 4
  store i32 5, ptr %t123, align 4
  %t124 = call ptr @"??BH@@QEAAAEAUD@@XZ"(ptr %v83)
  %t125 = load i32, ptr %t124, align 4
  %t126 = icmp ne i32 %t125, 4
  br i1 %t126, label %L44, label %L43
L43:
  %t127 = call ptr @"??BH@@QEAAAEAUD@@XZ"(ptr %v83)
  %t128 = load i32, ptr %t127, align 4
  %t129 = icmp ne i32 %t128, 4
  br label %L44
L44:
  %t130 = phi i1 [ true, %L42 ], [ %t129, %L43 ]
  br i1 %t130, label %L45, label %L46
L45:
  %t131 = load i32, ptr %v70, align 4
  %t132 = or i32 %t131, 128
  store i32 %t132, ptr %v70, align 4
  br label %L46
L46:
  %t133 = load i32, ptr %v69, align 4
  %t134 = icmp ne i32 %t133, 3
  br i1 %t134, label %L48, label %L47
L47:
  %t135 = load i32, ptr %v80, align 4
  %t136 = icmp ne i32 %t135, 3
  br label %L48
L48:
  %t137 = phi i1 [ true, %L46 ], [ %t136, %L47 ]
  br i1 %t137, label %L49, label %L50
L49:
  %t138 = load i32, ptr %v70, align 4
  %t139 = or i32 %t138, 256
  store i32 %t139, ptr %v70, align 4
  br label %L50
L50:
  store i32 0, ptr %v84, align 4
  %t140 = call ptr @"??0R@@QEAA@AEBUA@@@Z"(ptr %m18, ptr %v69)
  %t141 = call ptr @"?begin@R@@QEBAPEBHXZ"(ptr %m18)
  store ptr %t141, ptr %m19, align 8
  %t142 = call ptr @"?end@R@@QEBAPEBHXZ"(ptr %m18)
  store ptr %t142, ptr %m20, align 8
  br label %L51
L51:
  %t143 = load ptr, ptr %m19, align 8
  %t144 = load ptr, ptr %m20, align 8
  %t145 = icmp ne ptr %t143, %t144
  br i1 %t145, label %L52, label %L54
L52:
  %t146 = load ptr, ptr %m19, align 8
  %t147 = load i32, ptr %t146, align 4
  store i32 %t147, ptr %v85, align 4
  %t148 = load i32, ptr %v85, align 4
  %t149 = load i32, ptr %v84, align 4
  %t150 = add nsw i32 %t149, %t148
  store i32 %t150, ptr %v84, align 4
  br label %L53
L53:
  %t151 = load ptr, ptr %m19, align 8
  %t152 = getelementptr inbounds i8, ptr %t151, i64 4
  store ptr %t152, ptr %m19, align 8
  br label %L51
L54:
  call void @"??1R@@QEAA@XZ"(ptr %m18)
  %t153 = call ptr @"??0R@@QEAA@AEBUA@@@Z"(ptr %m21, ptr %v69)
  %t154 = call ptr @"?begin@R@@QEBAPEBHXZ"(ptr %m21)
  store ptr %t154, ptr %m22, align 8
  %t155 = call ptr @"?end@R@@QEBAPEBHXZ"(ptr %m21)
  store ptr %t155, ptr %m23, align 8
  br label %L55
L55:
  %t156 = load ptr, ptr %m22, align 8
  %t157 = load ptr, ptr %m23, align 8
  %t158 = icmp ne ptr %t156, %t157
  br i1 %t158, label %L56, label %L58
L56:
  %t159 = load ptr, ptr %m22, align 8
  %t160 = load i32, ptr %t159, align 4
  store i32 %t160, ptr %v86, align 4
  %t161 = load i32, ptr %v86, align 4
  %t162 = load i32, ptr %v84, align 4
  %t163 = add nsw i32 %t162, %t161
  store i32 %t163, ptr %v84, align 4
  br label %L57
L57:
  %t164 = load ptr, ptr %m22, align 8
  %t165 = getelementptr inbounds i8, ptr %t164, i64 4
  store ptr %t165, ptr %m22, align 8
  br label %L55
L58:
  call void @"??1R@@QEAA@XZ"(ptr %m21)
  %t166 = load i32, ptr %v84, align 4
  %t167 = icmp ne i32 %t166, 24
  br i1 %t167, label %L59, label %L60
L59:
  %t168 = load i32, ptr %v70, align 4
  %t169 = or i32 %t168, 512
  store i32 %t169, ptr %v70, align 4
  br label %L60
L60:
  %t170 = call ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %m24, ptr %v69)
  %t171 = call i32 @"?by@@YAHAEBUE@@@Z"(ptr %m24)
  %t172 = icmp ne i32 %t171, 30
  br i1 %t172, label %L62, label %L61
L61:
  %t173 = load ptr, ptr @"?ge@@3AEBUE@@EB", align 8
  %t174 = load i32, ptr %t173, align 4
  %t175 = icmp ne i32 %t174, 50
  br label %L62
L62:
  %t176 = phi i1 [ true, %L60 ], [ %t175, %L61 ]
  br i1 %t176, label %L64, label %L63
L63:
  %t177 = load ptr, ptr @"?gs@@3AEBUE@@EB", align 8
  %t178 = load i32, ptr %t177, align 4
  %t179 = icmp ne i32 %t178, 50
  br label %L64
L64:
  %t180 = phi i1 [ true, %L62 ], [ %t179, %L63 ]
  call void @"??1E@@QEAA@XZ"(ptr %m24)
  br i1 %t180, label %L65, label %L66
L65:
  %t181 = load i32, ptr %v70, align 4
  %t182 = or i32 %t181, 1024
  store i32 %t182, ptr %v70, align 4
  br label %L66
L66:
  %t183 = load i32, ptr %v70, align 4
  %t184 = load i8, ptr %m12, align 1
  %t185 = icmp ne i8 %t184, 0
  br i1 %t185, label %L67, label %L68
L67:
  call void @"??1E@@QEAA@XZ"(ptr %m10)
  store i8 0, ptr %m12, align 1
  br label %L68
L68:
  %t186 = load i8, ptr %m8, align 1
  %t187 = icmp ne i8 %t186, 0
  br i1 %t187, label %L69, label %L70
L69:
  call void @"??1E@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m8, align 1
  br label %L70
L70:
  call void @"??1E@@QEAA@XZ"(ptr %v77)
  call void @"??1E@@QEAA@XZ"(ptr %m5)
  call void @"??1E@@QEAA@XZ"(ptr %m4)
  call void @"??1E@@QEAA@XZ"(ptr %m3)
  call void @"??1E@@QEAA@XZ"(ptr %m2)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret i32 %t183
}

define internal void @"static.end.0"() {
L0:
  call void @"??1E@@QEAA@XZ"(ptr @"?$RT1@ge@@3AEBUE@@EB")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1E@@QEAA@XZ"(ptr @"?$RT1@gs@@3AEBUE@@EB")
  ret void
}

define linkonce_odr dso_local ptr @"??0E@@QEAA@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  %t6 = load ptr, ptr %v18, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 7, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0E@@QEAA@AEBUA@@@Z" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 7
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = sub nsw i32 0, 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L1
L1:
  %t8 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BW@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??BW@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BW@@QEAAAEBUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  ret ptr %t1
}

$"??BW@@QEAAAEBUA@@XZ" = comdat any

define linkonce_odr dso_local i16 @"??BX@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = trunc i32 %t2 to i16
  ret i16 %t3
}

$"??BX@@QEBAFXZ" = comdat any

define linkonce_odr dso_local ptr @"??BH@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??BH@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load ptr, ptr %v58, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t4, align 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = load ptr, ptr %v58, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 2
  store i32 %t11, ptr %t8, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0R@@QEAA@AEBUA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@R@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@R@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@R@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@R@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 0, ptr %t3, align 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store i32 %t4, ptr %t8, align 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  store i32 %t9, ptr %t13, align 4
  br label %L1
L1:
  %t14 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

