target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?gone@@3HA" = dso_local global i32 0, align 4

@"?singles@@3HA" = dso_local global i32 0, align 4

@"?arrays@@3HA" = dso_local global i32 0, align 4

@"?pool@@3PADA" = dso_local global [256 x i8] zeroinitializer, align 16

@"?hash@@3IA" = dso_local global i32 2166136261, align 4

define dso_local ptr @"??2Own@@SAPEAX_K@Z"(i64 %a0) {
L0:
  %v41 = alloca i64, align 8
  store i64 %a0, ptr %v41, align 8
  %t0 = load i32, ptr @"?singles@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?singles@@3HA", align 4
  ret ptr @"?pool@@3PADA"
}

define dso_local ptr @"??_UOwn@@SAPEAX_K@Z"(i64 %a0) {
L0:
  %v43 = alloca i64, align 8
  store i64 %a0, ptr %v43, align 8
  %t0 = load i64, ptr %v43, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i32, ptr @"?arrays@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?arrays@@3HA", align 4
  ret ptr @"?pool@@3PADA"
}

define dso_local void @"??3Own@@SAXPEAX@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load i32, ptr @"?singles@@3HA", align 4
  %t1 = sub nsw i32 %t0, 100
  store i32 %t1, ptr @"?singles@@3HA", align 4
  ret void
}

define dso_local void @"??_VOwn@@SAXPEAX@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load i32, ptr @"?arrays@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?arrays@@3HA", align 4
  ret void
}

define dso_local i32 @"?sum@@YAHPEAHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v72 = alloca ptr, align 8
  %v73 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store ptr %a0, ptr %v72, align 8
  store i32 %a1, ptr %v73, align 4
  store i32 0, ptr %v75, align 4
  store i32 0, ptr %v76, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v76, align 4
  %t1 = load i32, ptr %v73, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v75, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v72, align 8
  %t6 = load i32, ptr %v76, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  store i32 %t11, ptr %v75, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v76, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v76, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v75, align 4
  ret i32 %t14
}

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr @"?hash@@3IA", align 4
  %t1 = load i32, ptr %v78, align 4
  %t2 = xor i32 %t0, %t1
  %t3 = mul i32 %t2, 16777619
  store i32 %t3, ptr @"?hash@@3IA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v89 = alloca [64 x i8], align 16
  %v90 = alloca ptr, align 8
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 %t0, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  store ptr %t1, ptr %v81, align 8
  %t4 = load ptr, ptr %v81, align 8
  %t5 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t4, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t5)
  %t6 = load ptr, ptr %v81, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t6)
  br label %L2
L2:
  %t8 = mul i64 3, 4
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t8)
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 %t8, i1 false)
  store ptr %t9, ptr %v81, align 8
  %t10 = load ptr, ptr %v81, align 8
  %t11 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t10, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t11)
  %t12 = load ptr, ptr %v81, align 8
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t12)
  br label %L4
L4:
  %t14 = mul i64 3, 4
  %t15 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t14)
  call void @llvm.memset.p0.i64(ptr align 1 %t15, i8 0, i64 %t14, i1 false)
  store i32 4, ptr %t15, align 4
  store ptr %t15, ptr %v81, align 8
  %t16 = load ptr, ptr %v81, align 8
  %t17 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t16, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t17)
  %t18 = load ptr, ptr %v81, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t18)
  br label %L6
L6:
  %t20 = mul i64 3, 4
  %t21 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t20)
  call void @llvm.memset.p0.i64(ptr align 1 %t21, i8 0, i64 %t20, i1 false)
  store ptr %t21, ptr %v81, align 8
  %t22 = load ptr, ptr %v81, align 8
  %t23 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t22, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t23)
  %t24 = load ptr, ptr %v81, align 8
  %t25 = icmp ne ptr %t24, null
  br i1 %t25, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t24)
  br label %L8
L8:
  %t26 = call ptr @"??$mk@$$BY02H@@YA?A_PXZ"()
  store ptr %t26, ptr %v81, align 8
  %t27 = load ptr, ptr %v81, align 8
  %t28 = sext i32 2 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  store i32 5, ptr %t30, align 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = load ptr, ptr %v81, align 8
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  store i32 %t31, ptr %t35, align 4
  %t36 = load i32, ptr %t35, align 4
  %t37 = load ptr, ptr %v81, align 8
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  store i32 %t36, ptr %t40, align 4
  %t41 = load ptr, ptr %v81, align 8
  %t42 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t41, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t42)
  %t43 = load ptr, ptr %v81, align 8
  %t44 = icmp ne ptr %t43, null
  br i1 %t44, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t43)
  br label %L10
L10:
  %t45 = call ptr @"??$mkv@$$BY02H@@YA?A_PXZ"()
  store ptr %t45, ptr %v81, align 8
  %t46 = load ptr, ptr %v81, align 8
  %t47 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t46, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t47)
  %t48 = load ptr, ptr %v81, align 8
  %t49 = icmp ne ptr %t48, null
  br i1 %t49, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t48)
  br label %L12
L12:
  %t50 = mul i64 2, 12
  %t51 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t50)
  call void @llvm.memset.p0.i64(ptr align 4 %t51, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t51, i8 0, i64 12, i1 false)
  store i32 1, ptr %t51, align 4
  %t52 = getelementptr inbounds i8, ptr %t51, i64 4
  store i32 2, ptr %t52, align 4
  %t53 = getelementptr inbounds i8, ptr %t51, i64 8
  store i32 3, ptr %t53, align 4
  %t54 = getelementptr inbounds i8, ptr %t51, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t54, i8 0, i64 12, i1 false)
  store i32 4, ptr %t54, align 4
  %t55 = getelementptr inbounds i8, ptr %t54, i64 4
  store i32 5, ptr %t55, align 4
  %t56 = getelementptr inbounds i8, ptr %t54, i64 8
  store i32 6, ptr %t56, align 4
  store ptr %t51, ptr %v82, align 8
  %t57 = load ptr, ptr %v82, align 8
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 12
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t60, i32 6)
  call void @"?note@@YAXH@Z"(i32 %t61)
  %t62 = load ptr, ptr %v82, align 8
  %t63 = icmp ne ptr %t62, null
  br i1 %t63, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t62)
  br label %L14
L14:
  %t64 = mul i64 2, 12
  %t65 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t64)
  call void @llvm.memset.p0.i64(ptr align 1 %t65, i8 0, i64 %t64, i1 false)
  store ptr %t65, ptr %v82, align 8
  %t66 = load ptr, ptr %v82, align 8
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 12
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t68
  %t70 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t69, i32 6)
  call void @"?note@@YAXH@Z"(i32 %t70)
  %t71 = load ptr, ptr %v82, align 8
  %t72 = icmp ne ptr %t71, null
  br i1 %t72, label %L15, label %L16
L15:
  call void @"??_V@YAXPEAX@Z"(ptr %t71)
  br label %L16
L16:
  %t73 = mul i64 2, 12
  %t74 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t73)
  store ptr %t74, ptr %v82, align 8
  %t75 = load ptr, ptr %v82, align 8
  %t76 = sext i32 1 to i64
  %t77 = mul i64 %t76, 12
  %t78 = getelementptr inbounds i8, ptr %t75, i64 %t77
  %t79 = sext i32 2 to i64
  %t80 = mul i64 %t79, 4
  %t81 = getelementptr inbounds i8, ptr %t78, i64 %t80
  store i32 9, ptr %t81, align 4
  %t82 = load ptr, ptr %v82, align 8
  %t83 = sext i32 1 to i64
  %t84 = mul i64 %t83, 12
  %t85 = getelementptr inbounds i8, ptr %t82, i64 %t84
  %t86 = sext i32 2 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %t85, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  call void @"?note@@YAXH@Z"(i32 %t89)
  %t90 = load ptr, ptr %v82, align 8
  %t91 = icmp ne ptr %t90, null
  br i1 %t91, label %L17, label %L18
L17:
  call void @"??_V@YAXPEAX@Z"(ptr %t90)
  br label %L18
L18:
  %t92 = call ptr @"??$mk2@$$BY02H@@YA?A_PH@Z"(i32 3)
  store ptr %t92, ptr %v82, align 8
  %t93 = load ptr, ptr %v82, align 8
  %t94 = sext i32 2 to i64
  %t95 = mul i64 %t94, 12
  %t96 = getelementptr inbounds i8, ptr %t93, i64 %t95
  %t97 = sext i32 2 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %t96, i64 %t98
  store i32 8, ptr %t99, align 4
  %t100 = load ptr, ptr %v82, align 8
  %t101 = sext i32 2 to i64
  %t102 = mul i64 %t101, 12
  %t103 = getelementptr inbounds i8, ptr %t100, i64 %t102
  %t104 = sext i32 2 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %t103, i64 %t105
  %t107 = load i32, ptr %t106, align 4
  call void @"?note@@YAXH@Z"(i32 %t107)
  %t108 = load ptr, ptr %v82, align 8
  %t109 = icmp ne ptr %t108, null
  br i1 %t109, label %L19, label %L20
L19:
  call void @"??_V@YAXPEAX@Z"(ptr %t108)
  br label %L20
L20:
  %t110 = mul i64 6, 1
  %t111 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t110)
  call void @llvm.memset.p0.i64(ptr align 1 %t111, i8 0, i64 %t110, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t111, ptr align 1 @.str.0, i64 6, i1 false)
  store ptr %t111, ptr %v83, align 8
  %t112 = load ptr, ptr %v83, align 8
  store ptr %t112, ptr %v84, align 8
  br label %L21
L21:
  %t113 = load ptr, ptr %v84, align 8
  %t114 = load i8, ptr %t113, align 1
  %t115 = icmp ne i8 %t114, 0
  br i1 %t115, label %L22, label %L24
L22:
  %t116 = load ptr, ptr %v84, align 8
  %t117 = load i8, ptr %t116, align 1
  %t118 = sext i8 %t117 to i32
  call void @"?note@@YAXH@Z"(i32 %t118)
  br label %L23
L23:
  %t119 = load ptr, ptr %v84, align 8
  %t120 = getelementptr inbounds i8, ptr %t119, i64 1
  store ptr %t120, ptr %v84, align 8
  br label %L21
L24:
  %t121 = load ptr, ptr %v83, align 8
  %t122 = icmp ne ptr %t121, null
  br i1 %t122, label %L25, label %L26
L25:
  call void @"??_V@YAXPEAX@Z"(ptr %t121)
  br label %L26
L26:
  %t123 = mul i64 6, 1
  %t124 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t123)
  call void @llvm.memset.p0.i64(ptr align 1 %t124, i8 0, i64 %t123, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t124, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %t124, ptr %v83, align 8
  %t125 = load ptr, ptr %v83, align 8
  %t126 = sext i32 1 to i64
  %t127 = getelementptr inbounds i8, ptr %t125, i64 %t126
  %t128 = load i8, ptr %t127, align 1
  %t129 = sext i8 %t128 to i32
  call void @"?note@@YAXH@Z"(i32 %t129)
  %t130 = load ptr, ptr %v83, align 8
  %t131 = sext i32 2 to i64
  %t132 = getelementptr inbounds i8, ptr %t130, i64 %t131
  %t133 = load i8, ptr %t132, align 1
  %t134 = sext i8 %t133 to i32
  call void @"?note@@YAXH@Z"(i32 %t134)
  %t135 = load ptr, ptr %v83, align 8
  %t136 = sext i32 5 to i64
  %t137 = getelementptr inbounds i8, ptr %t135, i64 %t136
  %t138 = load i8, ptr %t137, align 1
  %t139 = sext i8 %t138 to i32
  call void @"?note@@YAXH@Z"(i32 %t139)
  %t140 = load ptr, ptr %v83, align 8
  %t141 = icmp ne ptr %t140, null
  br i1 %t141, label %L27, label %L28
L27:
  call void @"??_V@YAXPEAX@Z"(ptr %t140)
  br label %L28
L28:
  %t142 = mul i64 3, 4
  %t143 = add i64 %t142, 8
  %t144 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t143)
  store i64 3, ptr %t144, align 8
  %t145 = getelementptr inbounds i8, ptr %t144, i64 8
  store i64 0, ptr %m0, align 8
  br label %L29
L29:
  %t146 = load i64, ptr %m0, align 8
  %t147 = icmp ult i64 %t146, 3
  br i1 %t147, label %L30, label %L31
L30:
  %t148 = getelementptr inbounds [4 x i8], ptr %t145, i64 %t146
  %t149 = call ptr @"??0C@@QEAA@XZ"(ptr %t148)
  %t150 = add i64 %t146, 1
  store i64 %t150, ptr %m0, align 8
  br label %L29
L31:
  store ptr %t145, ptr %v85, align 8
  %t151 = load ptr, ptr %v85, align 8
  %t152 = sext i32 0 to i64
  %t153 = mul i64 %t152, 4
  %t154 = getelementptr inbounds i8, ptr %t151, i64 %t153
  %t155 = load i32, ptr %t154, align 4
  call void @"?note@@YAXH@Z"(i32 %t155)
  %t156 = load ptr, ptr %v85, align 8
  %t157 = sext i32 2 to i64
  %t158 = mul i64 %t157, 4
  %t159 = getelementptr inbounds i8, ptr %t156, i64 %t158
  %t160 = load i32, ptr %t159, align 4
  call void @"?note@@YAXH@Z"(i32 %t160)
  %t161 = load ptr, ptr %v85, align 8
  %t162 = icmp ne ptr %t161, null
  br i1 %t162, label %L32, label %L33
L32:
  %t163 = getelementptr inbounds i8, ptr %t161, i64 -8
  %t164 = load i64, ptr %t163, align 8
  store i64 %t164, ptr %m1, align 8
  br label %L34
L34:
  %t165 = load i64, ptr %m1, align 8
  %t166 = icmp ne i64 %t165, 0
  br i1 %t166, label %L35, label %L36
L35:
  %t167 = sub i64 %t165, 1
  store i64 %t167, ptr %m1, align 8
  %t168 = getelementptr inbounds [4 x i8], ptr %t161, i64 %t167
  call void @"??1C@@QEAA@XZ"(ptr %t168)
  br label %L34
L36:
  %t169 = mul i64 %t164, 4
  %t170 = add i64 %t169, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t163, i64 %t170)
  br label %L33
L33:
  %t171 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t171)
  %t172 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t172)
  %t173 = mul i64 3, 4
  %t174 = add i64 %t173, 8
  %t175 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t174)
  store i64 3, ptr %t175, align 8
  %t176 = getelementptr inbounds i8, ptr %t175, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t176, i8 0, i64 8, i1 false)
  %t177 = call ptr @"??0C@@QEAA@H@Z"(ptr %t176, i32 10)
  %t178 = getelementptr inbounds i8, ptr %t176, i64 4
  %t179 = call ptr @"??0C@@QEAA@H@Z"(ptr %t178, i32 20)
  store i64 2, ptr %m2, align 8
  br label %L37
L37:
  %t180 = load i64, ptr %m2, align 8
  %t181 = icmp ult i64 %t180, 3
  br i1 %t181, label %L38, label %L39
L38:
  %t182 = getelementptr inbounds [4 x i8], ptr %t176, i64 %t180
  call void @llvm.memset.p0.i64(ptr align 1 %t182, i8 0, i64 4, i1 false)
  %t183 = call ptr @"??0C@@QEAA@XZ"(ptr %t182)
  %t184 = add i64 %t180, 1
  store i64 %t184, ptr %m2, align 8
  br label %L37
L39:
  store ptr %t176, ptr %v85, align 8
  %t185 = load ptr, ptr %v85, align 8
  %t186 = sext i32 0 to i64
  %t187 = mul i64 %t186, 4
  %t188 = getelementptr inbounds i8, ptr %t185, i64 %t187
  %t189 = load i32, ptr %t188, align 4
  call void @"?note@@YAXH@Z"(i32 %t189)
  %t190 = load ptr, ptr %v85, align 8
  %t191 = sext i32 1 to i64
  %t192 = mul i64 %t191, 4
  %t193 = getelementptr inbounds i8, ptr %t190, i64 %t192
  %t194 = load i32, ptr %t193, align 4
  call void @"?note@@YAXH@Z"(i32 %t194)
  %t195 = load ptr, ptr %v85, align 8
  %t196 = sext i32 2 to i64
  %t197 = mul i64 %t196, 4
  %t198 = getelementptr inbounds i8, ptr %t195, i64 %t197
  %t199 = load i32, ptr %t198, align 4
  call void @"?note@@YAXH@Z"(i32 %t199)
  %t200 = load ptr, ptr %v85, align 8
  %t201 = icmp ne ptr %t200, null
  br i1 %t201, label %L40, label %L41
L40:
  %t202 = getelementptr inbounds i8, ptr %t200, i64 -8
  %t203 = load i64, ptr %t202, align 8
  store i64 %t203, ptr %m3, align 8
  br label %L42
L42:
  %t204 = load i64, ptr %m3, align 8
  %t205 = icmp ne i64 %t204, 0
  br i1 %t205, label %L43, label %L44
L43:
  %t206 = sub i64 %t204, 1
  store i64 %t206, ptr %m3, align 8
  %t207 = getelementptr inbounds [4 x i8], ptr %t200, i64 %t206
  call void @"??1C@@QEAA@XZ"(ptr %t207)
  br label %L42
L44:
  %t208 = mul i64 %t203, 4
  %t209 = add i64 %t208, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t202, i64 %t209)
  br label %L41
L41:
  %t210 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t210)
  %t211 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t211)
  %t212 = mul i64 2, 2
  %t213 = mul i64 %t212, 4
  %t214 = add i64 %t213, 8
  %t215 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t214)
  store i64 %t212, ptr %t215, align 8
  %t216 = getelementptr inbounds i8, ptr %t215, i64 8
  store i64 0, ptr %m4, align 8
  br label %L45
L45:
  %t217 = load i64, ptr %m4, align 8
  %t218 = icmp ult i64 %t217, %t212
  br i1 %t218, label %L46, label %L47
L46:
  %t219 = getelementptr inbounds [4 x i8], ptr %t216, i64 %t217
  %t220 = call ptr @"??0C@@QEAA@XZ"(ptr %t219)
  %t221 = add i64 %t217, 1
  store i64 %t221, ptr %m4, align 8
  br label %L45
L47:
  store ptr %t216, ptr %v86, align 8
  %t222 = load ptr, ptr %v86, align 8
  %t223 = sext i32 1 to i64
  %t224 = mul i64 %t223, 8
  %t225 = getelementptr inbounds i8, ptr %t222, i64 %t224
  %t226 = sext i32 1 to i64
  %t227 = mul i64 %t226, 4
  %t228 = getelementptr inbounds i8, ptr %t225, i64 %t227
  %t229 = load i32, ptr %t228, align 4
  call void @"?note@@YAXH@Z"(i32 %t229)
  %t230 = load ptr, ptr %v86, align 8
  %t231 = icmp ne ptr %t230, null
  br i1 %t231, label %L48, label %L49
L48:
  %t232 = getelementptr inbounds i8, ptr %t230, i64 -8
  %t233 = load i64, ptr %t232, align 8
  store i64 %t233, ptr %m5, align 8
  br label %L50
L50:
  %t234 = load i64, ptr %m5, align 8
  %t235 = icmp ne i64 %t234, 0
  br i1 %t235, label %L51, label %L52
L51:
  %t236 = sub i64 %t234, 1
  store i64 %t236, ptr %m5, align 8
  %t237 = getelementptr inbounds [4 x i8], ptr %t230, i64 %t236
  call void @"??1C@@QEAA@XZ"(ptr %t237)
  br label %L50
L52:
  %t238 = mul i64 %t233, 4
  %t239 = add i64 %t238, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t232, i64 %t239)
  br label %L49
L49:
  %t240 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t240)
  %t241 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t241)
  %t242 = mul i64 4, 8
  %t243 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t242)
  store i64 0, ptr %m6, align 8
  br label %L53
L53:
  %t244 = load i64, ptr %m6, align 8
  %t245 = icmp ult i64 %t244, 4
  br i1 %t245, label %L54, label %L55
L54:
  %t246 = getelementptr inbounds [8 x i8], ptr %t243, i64 %t244
  store i32 7, ptr %t246, align 4
  %t247 = add i64 %t244, 1
  store i64 %t247, ptr %m6, align 8
  br label %L53
L55:
  store ptr %t243, ptr %v87, align 8
  %t248 = load ptr, ptr %v87, align 8
  %t249 = sext i32 0 to i64
  %t250 = mul i64 %t249, 8
  %t251 = getelementptr inbounds i8, ptr %t248, i64 %t250
  %t252 = load i32, ptr %t251, align 4
  call void @"?note@@YAXH@Z"(i32 %t252)
  %t253 = load ptr, ptr %v87, align 8
  %t254 = sext i32 3 to i64
  %t255 = mul i64 %t254, 8
  %t256 = getelementptr inbounds i8, ptr %t253, i64 %t255
  %t257 = load i32, ptr %t256, align 4
  call void @"?note@@YAXH@Z"(i32 %t257)
  %t258 = load ptr, ptr %v87, align 8
  %t259 = icmp ne ptr %t258, null
  br i1 %t259, label %L56, label %L57
L56:
  call void @"??_V@YAXPEAX@Z"(ptr %t258)
  br label %L57
L57:
  %t260 = mul i64 4, 8
  %t261 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t260)
  call void @llvm.memset.p0.i64(ptr align 4 %t261, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t261, i8 0, i64 8, i1 false)
  store i32 1, ptr %t261, align 4
  %t262 = getelementptr inbounds i8, ptr %t261, i64 4
  store i32 2, ptr %t262, align 4
  %t263 = getelementptr inbounds i8, ptr %t261, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t263, i8 0, i64 8, i1 false)
  store i32 3, ptr %t263, align 4
  store i64 2, ptr %m7, align 8
  br label %L58
L58:
  %t264 = load i64, ptr %m7, align 8
  %t265 = icmp ult i64 %t264, 4
  br i1 %t265, label %L59, label %L60
L59:
  %t266 = getelementptr inbounds [8 x i8], ptr %t261, i64 %t264
  call void @llvm.memset.p0.i64(ptr align 1 %t266, i8 0, i64 8, i1 false)
  store i32 7, ptr %t266, align 4
  %t267 = add i64 %t264, 1
  store i64 %t267, ptr %m7, align 8
  br label %L58
L60:
  store ptr %t261, ptr %v87, align 8
  %t268 = load ptr, ptr %v87, align 8
  %t269 = sext i32 0 to i64
  %t270 = mul i64 %t269, 8
  %t271 = getelementptr inbounds i8, ptr %t268, i64 %t270
  %t272 = getelementptr inbounds i8, ptr %t271, i64 4
  %t273 = load i32, ptr %t272, align 4
  call void @"?note@@YAXH@Z"(i32 %t273)
  %t274 = load ptr, ptr %v87, align 8
  %t275 = sext i32 1 to i64
  %t276 = mul i64 %t275, 8
  %t277 = getelementptr inbounds i8, ptr %t274, i64 %t276
  %t278 = load i32, ptr %t277, align 4
  call void @"?note@@YAXH@Z"(i32 %t278)
  %t279 = load ptr, ptr %v87, align 8
  %t280 = sext i32 1 to i64
  %t281 = mul i64 %t280, 8
  %t282 = getelementptr inbounds i8, ptr %t279, i64 %t281
  %t283 = getelementptr inbounds i8, ptr %t282, i64 4
  %t284 = load i32, ptr %t283, align 4
  call void @"?note@@YAXH@Z"(i32 %t284)
  %t285 = load ptr, ptr %v87, align 8
  %t286 = sext i32 2 to i64
  %t287 = mul i64 %t286, 8
  %t288 = getelementptr inbounds i8, ptr %t285, i64 %t287
  %t289 = load i32, ptr %t288, align 4
  call void @"?note@@YAXH@Z"(i32 %t289)
  %t290 = load ptr, ptr %v87, align 8
  %t291 = icmp ne ptr %t290, null
  br i1 %t291, label %L61, label %L62
L61:
  call void @"??_V@YAXPEAX@Z"(ptr %t290)
  br label %L62
L62:
  %t292 = mul i64 5, 4
  %t294 = call ptr @"??_UOwn@@SAPEAX_K@Z"(i64 %t292)
  store ptr %t294, ptr %v88, align 8
  %t295 = load i32, ptr @"?singles@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t295)
  %t296 = load i32, ptr @"?arrays@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t296)
  %t297 = load ptr, ptr %v88, align 8
  %t298 = icmp ne ptr %t297, null
  br i1 %t298, label %L63, label %L64
L63:
  call void @"??_VOwn@@SAXPEAX@Z"(ptr %t297)
  br label %L64
L64:
  %t299 = load i32, ptr @"?singles@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t299)
  %t300 = load i32, ptr @"?arrays@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t300)
  store ptr %v89, ptr %m8, align 8
  %t301 = getelementptr inbounds i8, ptr %v89, i64 64
  store ptr %t301, ptr %m9, align 8
  br label %L65
L65:
  %t302 = load ptr, ptr %m8, align 8
  %t303 = load ptr, ptr %m9, align 8
  %t304 = icmp ne ptr %t302, %t303
  br i1 %t304, label %L66, label %L68
L66:
  %t305 = load ptr, ptr %m8, align 8
  store ptr %t305, ptr %v90, align 8
  %t306 = load ptr, ptr %v90, align 8
  %t307 = trunc i32 1 to i8
  store i8 %t307, ptr %t306, align 1
  br label %L67
L67:
  %t308 = load ptr, ptr %m8, align 8
  %t309 = getelementptr inbounds i8, ptr %t308, i64 1
  store ptr %t309, ptr %m8, align 8
  br label %L65
L68:
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 12, i1 false)
  store ptr %v89, ptr %v81, align 8
  %t310 = load ptr, ptr %v81, align 8
  %t311 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t310, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t311)
  store ptr %v89, ptr %v81, align 8
  %t312 = load ptr, ptr %v81, align 8
  %t313 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t312, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t313)
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 12, i1 false)
  store i32 6, ptr %v89, align 4
  %t314 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 7, ptr %t314, align 4
  %t315 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 8, ptr %t315, align 4
  store ptr %v89, ptr %v81, align 8
  %t316 = load ptr, ptr %v81, align 8
  %t317 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t316, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t317)
  %t318 = load i32, ptr @"?hash@@3IA", align 4
  ret i32 %t318
}

define linkonce_odr dso_local ptr @"??$mk@$$BY02H@@YA?A_PXZ"() comdat {
L0:
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  ret ptr %t1
}

$"??$mk@$$BY02H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mkv@$$BY02H@@YA?A_PXZ"() comdat {
L0:
  %t0 = mul i64 3, 4
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 %t0, i1 false)
  ret ptr %t1
}

$"??$mkv@$$BY02H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mk2@$$BY02H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 12
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  ret ptr %t3
}

$"??$mk2@$$BY02H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@H@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

