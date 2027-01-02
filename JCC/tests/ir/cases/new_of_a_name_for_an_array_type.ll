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
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t2, align 4
  store ptr %t0, ptr %v81, align 8
  %t3 = load ptr, ptr %v81, align 8
  %t4 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t3, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v81, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t5)
  br label %L2
L2:
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 1 %t7, i8 0, i64 12, i1 false)
  store ptr %t7, ptr %v81, align 8
  %t8 = load ptr, ptr %v81, align 8
  %t9 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t8, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %v81, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t10)
  br label %L4
L4:
  %t12 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t12, i8 0, i64 12, i1 false)
  store i32 4, ptr %t12, align 4
  store ptr %t12, ptr %v81, align 8
  %t13 = load ptr, ptr %v81, align 8
  %t14 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t13, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t14)
  %t15 = load ptr, ptr %v81, align 8
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t15)
  br label %L6
L6:
  %t17 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 1 %t17, i8 0, i64 12, i1 false)
  store ptr %t17, ptr %v81, align 8
  %t18 = load ptr, ptr %v81, align 8
  %t19 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t18, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t19)
  %t20 = load ptr, ptr %v81, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t20)
  br label %L8
L8:
  %t22 = call ptr @"??$mk@$$BY02H@@YA?A_PXZ"()
  store ptr %t22, ptr %v81, align 8
  %t23 = load ptr, ptr %v81, align 8
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  store i32 5, ptr %t26, align 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = load ptr, ptr %v81, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  store i32 %t27, ptr %t31, align 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = load ptr, ptr %v81, align 8
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  store i32 %t32, ptr %t36, align 4
  %t37 = load ptr, ptr %v81, align 8
  %t38 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t37, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t38)
  %t39 = load ptr, ptr %v81, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t39)
  br label %L10
L10:
  %t41 = call ptr @"??$mkv@$$BY02H@@YA?A_PXZ"()
  store ptr %t41, ptr %v81, align 8
  %t42 = load ptr, ptr %v81, align 8
  %t43 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t42, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t43)
  %t44 = load ptr, ptr %v81, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L11, label %L12
L11:
  call void @"??_V@YAXPEAX@Z"(ptr %t44)
  br label %L12
L12:
  %t46 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t46, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t46, i8 0, i64 12, i1 false)
  store i32 1, ptr %t46, align 4
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  store i32 2, ptr %t47, align 4
  %t48 = getelementptr inbounds i8, ptr %t46, i64 8
  store i32 3, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %t46, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t49, i8 0, i64 12, i1 false)
  store i32 4, ptr %t49, align 4
  %t50 = getelementptr inbounds i8, ptr %t49, i64 4
  store i32 5, ptr %t50, align 4
  %t51 = getelementptr inbounds i8, ptr %t49, i64 8
  store i32 6, ptr %t51, align 4
  store ptr %t46, ptr %v82, align 8
  %t52 = load ptr, ptr %v82, align 8
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 12
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t55, i32 6)
  call void @"?note@@YAXH@Z"(i32 %t56)
  %t57 = load ptr, ptr %v82, align 8
  %t58 = icmp ne ptr %t57, null
  br i1 %t58, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t57)
  br label %L14
L14:
  %t59 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 1 %t59, i8 0, i64 24, i1 false)
  store ptr %t59, ptr %v82, align 8
  %t60 = load ptr, ptr %v82, align 8
  %t61 = sext i32 0 to i64
  %t62 = mul i64 %t61, 12
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t63, i32 6)
  call void @"?note@@YAXH@Z"(i32 %t64)
  %t65 = load ptr, ptr %v82, align 8
  %t66 = icmp ne ptr %t65, null
  br i1 %t66, label %L15, label %L16
L15:
  call void @"??_V@YAXPEAX@Z"(ptr %t65)
  br label %L16
L16:
  %t67 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  store ptr %t67, ptr %v82, align 8
  %t68 = load ptr, ptr %v82, align 8
  %t69 = sext i32 1 to i64
  %t70 = mul i64 %t69, 12
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = sext i32 2 to i64
  %t73 = mul i64 %t72, 4
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  store i32 9, ptr %t74, align 4
  %t75 = load ptr, ptr %v82, align 8
  %t76 = sext i32 1 to i64
  %t77 = mul i64 %t76, 12
  %t78 = getelementptr inbounds i8, ptr %t75, i64 %t77
  %t79 = sext i32 2 to i64
  %t80 = mul i64 %t79, 4
  %t81 = getelementptr inbounds i8, ptr %t78, i64 %t80
  %t82 = load i32, ptr %t81, align 4
  call void @"?note@@YAXH@Z"(i32 %t82)
  %t83 = load ptr, ptr %v82, align 8
  %t84 = icmp ne ptr %t83, null
  br i1 %t84, label %L17, label %L18
L17:
  call void @"??_V@YAXPEAX@Z"(ptr %t83)
  br label %L18
L18:
  %t85 = call ptr @"??$mk2@$$BY02H@@YA?A_PH@Z"(i32 3)
  store ptr %t85, ptr %v82, align 8
  %t86 = load ptr, ptr %v82, align 8
  %t87 = sext i32 2 to i64
  %t88 = mul i64 %t87, 12
  %t89 = getelementptr inbounds i8, ptr %t86, i64 %t88
  %t90 = sext i32 2 to i64
  %t91 = mul i64 %t90, 4
  %t92 = getelementptr inbounds i8, ptr %t89, i64 %t91
  store i32 8, ptr %t92, align 4
  %t93 = load ptr, ptr %v82, align 8
  %t94 = sext i32 2 to i64
  %t95 = mul i64 %t94, 12
  %t96 = getelementptr inbounds i8, ptr %t93, i64 %t95
  %t97 = sext i32 2 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %t96, i64 %t98
  %t100 = load i32, ptr %t99, align 4
  call void @"?note@@YAXH@Z"(i32 %t100)
  %t101 = load ptr, ptr %v82, align 8
  %t102 = icmp ne ptr %t101, null
  br i1 %t102, label %L19, label %L20
L19:
  call void @"??_V@YAXPEAX@Z"(ptr %t101)
  br label %L20
L20:
  %t103 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 6)
  call void @llvm.memset.p0.i64(ptr align 1 %t103, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t103, ptr align 1 @.str.0, i64 6, i1 false)
  store ptr %t103, ptr %v83, align 8
  %t104 = load ptr, ptr %v83, align 8
  store ptr %t104, ptr %v84, align 8
  br label %L21
L21:
  %t105 = load ptr, ptr %v84, align 8
  %t106 = load i8, ptr %t105, align 1
  %t107 = icmp ne i8 %t106, 0
  br i1 %t107, label %L22, label %L24
L22:
  %t108 = load ptr, ptr %v84, align 8
  %t109 = load i8, ptr %t108, align 1
  %t110 = sext i8 %t109 to i32
  call void @"?note@@YAXH@Z"(i32 %t110)
  br label %L23
L23:
  %t111 = load ptr, ptr %v84, align 8
  %t112 = getelementptr inbounds i8, ptr %t111, i64 1
  store ptr %t112, ptr %v84, align 8
  br label %L21
L24:
  %t113 = load ptr, ptr %v83, align 8
  %t114 = icmp ne ptr %t113, null
  br i1 %t114, label %L25, label %L26
L25:
  call void @"??_V@YAXPEAX@Z"(ptr %t113)
  br label %L26
L26:
  %t115 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 6)
  call void @llvm.memset.p0.i64(ptr align 1 %t115, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t115, ptr align 1 @.str.1, i64 3, i1 false)
  store ptr %t115, ptr %v83, align 8
  %t116 = load ptr, ptr %v83, align 8
  %t117 = sext i32 1 to i64
  %t118 = getelementptr inbounds i8, ptr %t116, i64 %t117
  %t119 = load i8, ptr %t118, align 1
  %t120 = sext i8 %t119 to i32
  call void @"?note@@YAXH@Z"(i32 %t120)
  %t121 = load ptr, ptr %v83, align 8
  %t122 = sext i32 2 to i64
  %t123 = getelementptr inbounds i8, ptr %t121, i64 %t122
  %t124 = load i8, ptr %t123, align 1
  %t125 = sext i8 %t124 to i32
  call void @"?note@@YAXH@Z"(i32 %t125)
  %t126 = load ptr, ptr %v83, align 8
  %t127 = sext i32 5 to i64
  %t128 = getelementptr inbounds i8, ptr %t126, i64 %t127
  %t129 = load i8, ptr %t128, align 1
  %t130 = sext i8 %t129 to i32
  call void @"?note@@YAXH@Z"(i32 %t130)
  %t131 = load ptr, ptr %v83, align 8
  %t132 = icmp ne ptr %t131, null
  br i1 %t132, label %L27, label %L28
L27:
  call void @"??_V@YAXPEAX@Z"(ptr %t131)
  br label %L28
L28:
  %t133 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 20)
  %t134 = getelementptr inbounds i8, ptr %t133, i64 8
  store i64 3, ptr %t133, align 8
  store i64 0, ptr %m0, align 8
  br label %L29
L29:
  %t135 = load i64, ptr %m0, align 8
  %t136 = icmp ult i64 %t135, 3
  br i1 %t136, label %L30, label %L31
L30:
  %t137 = getelementptr inbounds [4 x i8], ptr %t134, i64 %t135
  %t138 = call ptr @"??0C@@QEAA@XZ"(ptr %t137)
  %t139 = add i64 %t135, 1
  store i64 %t139, ptr %m0, align 8
  br label %L29
L31:
  store ptr %t134, ptr %v85, align 8
  %t140 = load ptr, ptr %v85, align 8
  %t141 = sext i32 0 to i64
  %t142 = mul i64 %t141, 4
  %t143 = getelementptr inbounds i8, ptr %t140, i64 %t142
  %t144 = load i32, ptr %t143, align 4
  call void @"?note@@YAXH@Z"(i32 %t144)
  %t145 = load ptr, ptr %v85, align 8
  %t146 = sext i32 2 to i64
  %t147 = mul i64 %t146, 4
  %t148 = getelementptr inbounds i8, ptr %t145, i64 %t147
  %t149 = load i32, ptr %t148, align 4
  call void @"?note@@YAXH@Z"(i32 %t149)
  %t150 = load ptr, ptr %v85, align 8
  %t151 = icmp ne ptr %t150, null
  br i1 %t151, label %L32, label %L33
L32:
  %t152 = getelementptr inbounds i8, ptr %t150, i64 -8
  %t153 = load i64, ptr %t152, align 8
  store i64 %t153, ptr %m1, align 8
  br label %L34
L34:
  %t154 = load i64, ptr %m1, align 8
  %t155 = icmp ne i64 %t154, 0
  br i1 %t155, label %L35, label %L36
L35:
  %t156 = sub i64 %t154, 1
  store i64 %t156, ptr %m1, align 8
  %t157 = getelementptr inbounds [4 x i8], ptr %t150, i64 %t156
  call void @"??1C@@QEAA@XZ"(ptr %t157)
  br label %L34
L36:
  %t158 = mul i64 %t153, 4
  %t159 = add i64 %t158, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t152, i64 %t159)
  br label %L33
L33:
  %t160 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t160)
  %t161 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t161)
  %t162 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 20)
  %t163 = getelementptr inbounds i8, ptr %t162, i64 8
  store i64 3, ptr %t162, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t163, i8 0, i64 12, i1 false)
  %t164 = call ptr @"??0C@@QEAA@H@Z"(ptr %t163, i32 10)
  %t165 = getelementptr inbounds i8, ptr %t163, i64 4
  %t166 = call ptr @"??0C@@QEAA@H@Z"(ptr %t165, i32 20)
  %t167 = getelementptr inbounds i8, ptr %t163, i64 8
  %t168 = call ptr @"??0C@@QEAA@XZ"(ptr %t167)
  store ptr %t163, ptr %v85, align 8
  %t169 = load ptr, ptr %v85, align 8
  %t170 = sext i32 0 to i64
  %t171 = mul i64 %t170, 4
  %t172 = getelementptr inbounds i8, ptr %t169, i64 %t171
  %t173 = load i32, ptr %t172, align 4
  call void @"?note@@YAXH@Z"(i32 %t173)
  %t174 = load ptr, ptr %v85, align 8
  %t175 = sext i32 1 to i64
  %t176 = mul i64 %t175, 4
  %t177 = getelementptr inbounds i8, ptr %t174, i64 %t176
  %t178 = load i32, ptr %t177, align 4
  call void @"?note@@YAXH@Z"(i32 %t178)
  %t179 = load ptr, ptr %v85, align 8
  %t180 = sext i32 2 to i64
  %t181 = mul i64 %t180, 4
  %t182 = getelementptr inbounds i8, ptr %t179, i64 %t181
  %t183 = load i32, ptr %t182, align 4
  call void @"?note@@YAXH@Z"(i32 %t183)
  %t184 = load ptr, ptr %v85, align 8
  %t185 = icmp ne ptr %t184, null
  br i1 %t185, label %L37, label %L38
L37:
  %t186 = getelementptr inbounds i8, ptr %t184, i64 -8
  %t187 = load i64, ptr %t186, align 8
  store i64 %t187, ptr %m2, align 8
  br label %L39
L39:
  %t188 = load i64, ptr %m2, align 8
  %t189 = icmp ne i64 %t188, 0
  br i1 %t189, label %L40, label %L41
L40:
  %t190 = sub i64 %t188, 1
  store i64 %t190, ptr %m2, align 8
  %t191 = getelementptr inbounds [4 x i8], ptr %t184, i64 %t190
  call void @"??1C@@QEAA@XZ"(ptr %t191)
  br label %L39
L41:
  %t192 = mul i64 %t187, 4
  %t193 = add i64 %t192, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t186, i64 %t193)
  br label %L38
L38:
  %t194 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t194)
  %t195 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t195)
  %t196 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  %t197 = getelementptr inbounds i8, ptr %t196, i64 8
  store i64 4, ptr %t196, align 8
  store i64 0, ptr %m3, align 8
  br label %L42
L42:
  %t198 = load i64, ptr %m3, align 8
  %t199 = icmp ult i64 %t198, 4
  br i1 %t199, label %L43, label %L44
L43:
  %t200 = getelementptr inbounds [4 x i8], ptr %t197, i64 %t198
  %t201 = call ptr @"??0C@@QEAA@XZ"(ptr %t200)
  %t202 = add i64 %t198, 1
  store i64 %t202, ptr %m3, align 8
  br label %L42
L44:
  store ptr %t197, ptr %v86, align 8
  %t203 = load ptr, ptr %v86, align 8
  %t204 = sext i32 1 to i64
  %t205 = mul i64 %t204, 8
  %t206 = getelementptr inbounds i8, ptr %t203, i64 %t205
  %t207 = sext i32 1 to i64
  %t208 = mul i64 %t207, 4
  %t209 = getelementptr inbounds i8, ptr %t206, i64 %t208
  %t210 = load i32, ptr %t209, align 4
  call void @"?note@@YAXH@Z"(i32 %t210)
  %t211 = load ptr, ptr %v86, align 8
  %t212 = icmp ne ptr %t211, null
  br i1 %t212, label %L45, label %L46
L45:
  %t213 = getelementptr inbounds i8, ptr %t211, i64 -8
  %t214 = load i64, ptr %t213, align 8
  store i64 %t214, ptr %m4, align 8
  br label %L47
L47:
  %t215 = load i64, ptr %m4, align 8
  %t216 = icmp ne i64 %t215, 0
  br i1 %t216, label %L48, label %L49
L48:
  %t217 = sub i64 %t215, 1
  store i64 %t217, ptr %m4, align 8
  %t218 = getelementptr inbounds [4 x i8], ptr %t211, i64 %t217
  call void @"??1C@@QEAA@XZ"(ptr %t218)
  br label %L47
L49:
  %t219 = mul i64 %t214, 4
  %t220 = add i64 %t219, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t213, i64 %t220)
  br label %L46
L46:
  %t221 = load i32, ptr @"?made@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t221)
  %t222 = load i32, ptr @"?gone@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t222)
  %t223 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  store i64 0, ptr %m5, align 8
  br label %L50
L50:
  %t224 = load i64, ptr %m5, align 8
  %t225 = icmp ult i64 %t224, 4
  br i1 %t225, label %L51, label %L52
L51:
  %t226 = getelementptr inbounds [8 x i8], ptr %t223, i64 %t224
  store i32 7, ptr %t226, align 4
  %t227 = add i64 %t224, 1
  store i64 %t227, ptr %m5, align 8
  br label %L50
L52:
  store ptr %t223, ptr %v87, align 8
  %t228 = load ptr, ptr %v87, align 8
  %t229 = sext i32 0 to i64
  %t230 = mul i64 %t229, 8
  %t231 = getelementptr inbounds i8, ptr %t228, i64 %t230
  %t232 = load i32, ptr %t231, align 4
  call void @"?note@@YAXH@Z"(i32 %t232)
  %t233 = load ptr, ptr %v87, align 8
  %t234 = sext i32 3 to i64
  %t235 = mul i64 %t234, 8
  %t236 = getelementptr inbounds i8, ptr %t233, i64 %t235
  %t237 = load i32, ptr %t236, align 4
  call void @"?note@@YAXH@Z"(i32 %t237)
  %t238 = load ptr, ptr %v87, align 8
  %t239 = icmp ne ptr %t238, null
  br i1 %t239, label %L53, label %L54
L53:
  call void @"??_V@YAXPEAX@Z"(ptr %t238)
  br label %L54
L54:
  %t240 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 4 %t240, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t240, i8 0, i64 8, i1 false)
  store i32 1, ptr %t240, align 4
  %t241 = getelementptr inbounds i8, ptr %t240, i64 4
  store i32 2, ptr %t241, align 4
  %t242 = getelementptr inbounds i8, ptr %t240, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t242, i8 0, i64 8, i1 false)
  store i32 3, ptr %t242, align 4
  %t243 = getelementptr inbounds i8, ptr %t240, i64 16
  store i32 7, ptr %t243, align 4
  %t244 = getelementptr inbounds i8, ptr %t243, i64 8
  store i32 7, ptr %t244, align 4
  store ptr %t240, ptr %v87, align 8
  %t245 = load ptr, ptr %v87, align 8
  %t246 = sext i32 0 to i64
  %t247 = mul i64 %t246, 8
  %t248 = getelementptr inbounds i8, ptr %t245, i64 %t247
  %t249 = getelementptr inbounds i8, ptr %t248, i64 4
  %t250 = load i32, ptr %t249, align 4
  call void @"?note@@YAXH@Z"(i32 %t250)
  %t251 = load ptr, ptr %v87, align 8
  %t252 = sext i32 1 to i64
  %t253 = mul i64 %t252, 8
  %t254 = getelementptr inbounds i8, ptr %t251, i64 %t253
  %t255 = load i32, ptr %t254, align 4
  call void @"?note@@YAXH@Z"(i32 %t255)
  %t256 = load ptr, ptr %v87, align 8
  %t257 = sext i32 1 to i64
  %t258 = mul i64 %t257, 8
  %t259 = getelementptr inbounds i8, ptr %t256, i64 %t258
  %t260 = getelementptr inbounds i8, ptr %t259, i64 4
  %t261 = load i32, ptr %t260, align 4
  call void @"?note@@YAXH@Z"(i32 %t261)
  %t262 = load ptr, ptr %v87, align 8
  %t263 = sext i32 2 to i64
  %t264 = mul i64 %t263, 8
  %t265 = getelementptr inbounds i8, ptr %t262, i64 %t264
  %t266 = load i32, ptr %t265, align 4
  call void @"?note@@YAXH@Z"(i32 %t266)
  %t267 = load ptr, ptr %v87, align 8
  %t268 = icmp ne ptr %t267, null
  br i1 %t268, label %L55, label %L56
L55:
  call void @"??_V@YAXPEAX@Z"(ptr %t267)
  br label %L56
L56:
  %t269 = call ptr @"??_UOwn@@SAPEAX_K@Z"(i64 20)
  store ptr %t269, ptr %v88, align 8
  %t270 = load i32, ptr @"?singles@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t270)
  %t271 = load i32, ptr @"?arrays@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t271)
  %t272 = load ptr, ptr %v88, align 8
  %t273 = icmp ne ptr %t272, null
  br i1 %t273, label %L57, label %L58
L57:
  call void @"??_VOwn@@SAXPEAX@Z"(ptr %t272)
  br label %L58
L58:
  %t274 = load i32, ptr @"?singles@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t274)
  %t275 = load i32, ptr @"?arrays@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t275)
  store ptr %v89, ptr %m6, align 8
  %t276 = getelementptr inbounds i8, ptr %v89, i64 64
  store ptr %t276, ptr %m7, align 8
  br label %L59
L59:
  %t277 = load ptr, ptr %m6, align 8
  %t278 = load ptr, ptr %m7, align 8
  %t279 = icmp ne ptr %t277, %t278
  br i1 %t279, label %L60, label %L62
L60:
  %t280 = load ptr, ptr %m6, align 8
  store ptr %t280, ptr %v90, align 8
  %t281 = load ptr, ptr %v90, align 8
  %t282 = trunc i32 1 to i8
  store i8 %t282, ptr %t281, align 1
  br label %L61
L61:
  %t283 = load ptr, ptr %m6, align 8
  %t284 = getelementptr inbounds i8, ptr %t283, i64 1
  store ptr %t284, ptr %m6, align 8
  br label %L59
L62:
  call void @llvm.memset.p0.i64(ptr align 1 %v89, i8 0, i64 12, i1 false)
  store ptr %v89, ptr %v81, align 8
  %t285 = load ptr, ptr %v81, align 8
  %t286 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t285, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t286)
  store ptr %v89, ptr %v81, align 8
  %t287 = load ptr, ptr %v81, align 8
  %t288 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t287, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t288)
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 12, i1 false)
  store i32 6, ptr %v89, align 4
  %t289 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 7, ptr %t289, align 4
  %t290 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 8, ptr %t290, align 4
  store ptr %v89, ptr %v81, align 8
  %t291 = load ptr, ptr %v81, align 8
  %t292 = call i32 @"?sum@@YAHPEAHH@Z"(ptr %t291, i32 3)
  call void @"?note@@YAXH@Z"(i32 %t292)
  %t293 = load i32, ptr @"?hash@@3IA", align 4
  ret i32 %t293
}

define linkonce_odr dso_local ptr @"??$mk@$$BY02H@@YA?A_PXZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  ret ptr %t0
}

$"??$mk@$$BY02H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mkv@$$BY02H@@YA?A_PXZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 12, i1 false)
  ret ptr %t0
}

$"??$mkv@$$BY02H@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$mk2@$$BY02H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 3
  %t3 = mul i64 %t1, 12
  %t4 = icmp ugt i64 %t1, 1537228672809129301
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  ret ptr %t6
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

