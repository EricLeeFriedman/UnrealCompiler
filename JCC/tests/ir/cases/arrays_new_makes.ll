target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hash@@3IA" = dso_local global i32 2166136261, align 4

@"?pool@@3PADA" = dso_local global [4096 x i8] zeroinitializer, align 16

@"?last@@3_KA" = dso_local global i64 0, align 8

@"?alive@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?hash@@3IA", align 4
  %t1 = load i32, ptr %v13, align 4
  %t2 = xor i32 %t0, %t1
  %t3 = mul i32 %t2, 16777619
  store i32 %t3, ptr @"?hash@@3IA", align 4
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KUPool@@@Z"(i64 %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v22 = alloca i64, align 8
  %v23 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  store i64 %a0, ptr %v22, align 8
  store i8 %a1, ptr %v23, align 1
  %t0 = load i64, ptr %v22, align 8
  store i64 %t0, ptr @"?last@@3_KA", align 8
  store ptr @"?pool@@3PADA", ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 4096
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v25, align 8
  %t6 = load ptr, ptr %v25, align 8
  %t7 = trunc i32 5 to i8
  store i8 %t7, ptr %t6, align 1
  br label %L3
L3:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %m0, align 8
  br label %L1
L4:
  %t10 = load i64, ptr %v22, align 8
  %t11 = trunc i64 %t10 to i32
  call void @"?note@@YAXH@Z"(i32 %t11)
  ret ptr @"?pool@@3PADA"
}

define dso_local ptr @"??2@YAPEAX_KPEAUPool@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v26 = alloca i64, align 8
  %v27 = alloca ptr, align 8
  store i64 %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load i64, ptr %v26, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 3
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret ptr @"?pool@@3PADA"
}

define dso_local ptr @"??_U@YAPEAX_KD@Z"(i64 %a0, i8 %a1) {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca i8, align 1
  store i64 %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  ret ptr null
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  call void @"?note@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v60, align 4
  ret i32 %t1
}

define dso_local void @"?numbers@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = sext i32 4 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 32, i1 false)
  store ptr %t1, ptr %v64, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = sext i32 3 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %v64, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t10)
  br label %L2
L2:
  %t12 = load i32, ptr %v62, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 2
  %t15 = mul i64 %t13, 8
  %t16 = icmp ult i64 %t13, 2
  %t17 = select i1 %t16, i64 -1, i64 %t15
  %t18 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t17)
  call void @llvm.memset.p0.i64(ptr align 4 %t18, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t18, i8 0, i64 8, i1 false)
  store i32 1, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  store i32 2, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t20, i8 0, i64 8, i1 false)
  store i32 3, ptr %t20, align 4
  %t21 = sub i64 %t15, 16
  %t22 = getelementptr inbounds i8, ptr %t18, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t22, i8 0, i64 %t21, i1 false)
  store ptr %t18, ptr %v65, align 8
  %t23 = load ptr, ptr %v65, align 8
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  call void @"?note@@YAXH@Z"(i32 %t30)
  %t31 = load ptr, ptr %v65, align 8
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  call void @"?note@@YAXH@Z"(i32 %t38)
  %t39 = load ptr, ptr %v65, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t39)
  br label %L4
L4:
  %t41 = load i32, ptr %v62, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = mul i64 %t42, 2
  %t44 = mul i64 %t42, 8
  %t45 = icmp ult i64 %t42, 2
  %t46 = select i1 %t45, i64 -1, i64 %t44
  %t47 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t46)
  call void @llvm.memset.p0.i64(ptr align 4 %t47, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t47, i8 0, i64 8, i1 false)
  store i32 1, ptr %t47, align 4
  %t48 = getelementptr inbounds i8, ptr %t47, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t48, i8 0, i64 8, i1 false)
  store i32 2, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %t48, i64 4
  store i32 3, ptr %t49, align 4
  %t50 = sub i64 %t44, 16
  %t51 = getelementptr inbounds i8, ptr %t47, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t51, i8 0, i64 %t50, i1 false)
  store ptr %t47, ptr %v66, align 8
  %t52 = load ptr, ptr %v66, align 8
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  call void @"?note@@YAXH@Z"(i32 %t59)
  %t60 = load ptr, ptr %v66, align 8
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 8
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 4
  %t66 = getelementptr inbounds i8, ptr %t63, i64 %t65
  %t67 = load i32, ptr %t66, align 4
  call void @"?note@@YAXH@Z"(i32 %t67)
  %t68 = load ptr, ptr %v66, align 8
  %t69 = sext i32 2 to i64
  %t70 = mul i64 %t69, 8
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = sext i32 0 to i64
  %t73 = mul i64 %t72, 4
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  %t75 = load i32, ptr %t74, align 4
  call void @"?note@@YAXH@Z"(i32 %t75)
  %t76 = load ptr, ptr %v66, align 8
  %t77 = icmp ne ptr %t76, null
  br i1 %t77, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t76)
  br label %L6
L6:
  %t78 = load i32, ptr %v62, align 4
  %t79 = sext i32 %t78 to i64
  %t80 = mul i64 %t79, 4
  %t81 = mul i64 %t79, 4
  %t82 = icmp ult i64 %t79, 3
  %t83 = select i1 %t82, i64 -1, i64 %t81
  %t84 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t83)
  call void @llvm.memset.p0.i64(ptr align 1 %t84, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t84, ptr align 1 @.str.0, i64 3, i1 false)
  %t85 = getelementptr inbounds i8, ptr %t84, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t85, i8 0, i64 4, i1 false)
  store i8 99, ptr %t85, align 1
  %t86 = getelementptr inbounds i8, ptr %t84, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t86, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t86, ptr align 1 @.str.1, i64 3, i1 false)
  %t87 = sub i64 %t81, 12
  %t88 = getelementptr inbounds i8, ptr %t84, i64 12
  call void @llvm.memset.p0.i64(ptr align 1 %t88, i8 0, i64 %t87, i1 false)
  store ptr %t84, ptr %v67, align 8
  %t89 = load ptr, ptr %v67, align 8
  %t90 = sext i32 0 to i64
  %t91 = mul i64 %t90, 4
  %t92 = getelementptr inbounds i8, ptr %t89, i64 %t91
  %t93 = sext i32 1 to i64
  %t94 = getelementptr inbounds i8, ptr %t92, i64 %t93
  %t95 = load i8, ptr %t94, align 1
  %t96 = sext i8 %t95 to i32
  call void @"?note@@YAXH@Z"(i32 %t96)
  %t97 = load ptr, ptr %v67, align 8
  %t98 = sext i32 1 to i64
  %t99 = mul i64 %t98, 4
  %t100 = getelementptr inbounds i8, ptr %t97, i64 %t99
  %t101 = sext i32 0 to i64
  %t102 = getelementptr inbounds i8, ptr %t100, i64 %t101
  %t103 = load i8, ptr %t102, align 1
  %t104 = sext i8 %t103 to i32
  call void @"?note@@YAXH@Z"(i32 %t104)
  %t105 = load ptr, ptr %v67, align 8
  %t106 = sext i32 2 to i64
  %t107 = mul i64 %t106, 4
  %t108 = getelementptr inbounds i8, ptr %t105, i64 %t107
  %t109 = sext i32 1 to i64
  %t110 = getelementptr inbounds i8, ptr %t108, i64 %t109
  %t111 = load i8, ptr %t110, align 1
  %t112 = sext i8 %t111 to i32
  call void @"?note@@YAXH@Z"(i32 %t112)
  %t113 = load ptr, ptr %v67, align 8
  %t114 = sext i32 2 to i64
  %t115 = mul i64 %t114, 4
  %t116 = getelementptr inbounds i8, ptr %t113, i64 %t115
  %t117 = sext i32 3 to i64
  %t118 = getelementptr inbounds i8, ptr %t116, i64 %t117
  %t119 = load i8, ptr %t118, align 1
  %t120 = sext i8 %t119 to i32
  call void @"?note@@YAXH@Z"(i32 %t120)
  %t121 = load ptr, ptr %v67, align 8
  %t122 = icmp ne ptr %t121, null
  br i1 %t122, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t121)
  br label %L8
L8:
  %t123 = load i32, ptr %v62, align 4
  %t124 = mul nsw i32 2, %t123
  %t125 = sext i32 %t124 to i64
  %t126 = mul i64 %t125, 1
  %t127 = icmp ult i64 %t125, 4
  %t128 = select i1 %t127, i64 -1, i64 %t126
  %t129 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t128)
  call void @llvm.memset.p0.i64(ptr align 1 %t129, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t129, ptr align 1 @.str.2, i64 4, i1 false)
  %t130 = sub i64 %t126, 4
  %t131 = getelementptr inbounds i8, ptr %t129, i64 4
  call void @llvm.memset.p0.i64(ptr align 1 %t131, i8 0, i64 %t130, i1 false)
  store ptr %t129, ptr %v68, align 8
  %t132 = load ptr, ptr %v68, align 8
  %t133 = sext i32 2 to i64
  %t134 = getelementptr inbounds i8, ptr %t132, i64 %t133
  %t135 = load i8, ptr %t134, align 1
  %t136 = sext i8 %t135 to i32
  call void @"?note@@YAXH@Z"(i32 %t136)
  %t137 = load ptr, ptr %v68, align 8
  %t138 = sext i32 5 to i64
  %t139 = getelementptr inbounds i8, ptr %t137, i64 %t138
  %t140 = load i8, ptr %t139, align 1
  %t141 = sext i8 %t140 to i32
  call void @"?note@@YAXH@Z"(i32 %t141)
  %t142 = load ptr, ptr %v68, align 8
  %t143 = icmp ne ptr %t142, null
  br i1 %t143, label %L9, label %L10
L9:
  call void @"??_V@YAXPEAX@Z"(ptr %t142)
  br label %L10
L10:
  %t144 = sext i32 2 to i64
  %t145 = load i8, ptr %m0, align 1
  %t146 = call ptr @"??_U@YAPEAX_KUPool@@@Z"(i64 24, i8 %t145)
  call void @llvm.memset.p0.i64(ptr align 1 %t146, i8 0, i64 24, i1 false)
  store ptr %t146, ptr %v69, align 8
  %t147 = load ptr, ptr %v69, align 8
  %t148 = sext i32 1 to i64
  %t149 = mul i64 %t148, 12
  %t150 = getelementptr inbounds i8, ptr %t147, i64 %t149
  %t151 = sext i32 2 to i64
  %t152 = mul i64 %t151, 4
  %t153 = getelementptr inbounds i8, ptr %t150, i64 %t152
  %t154 = sext i32 1 to i64
  %t155 = mul i64 %t154, 2
  %t156 = getelementptr inbounds i8, ptr %t153, i64 %t155
  %t157 = load i16, ptr %t156, align 2
  %t158 = sext i16 %t157 to i32
  call void @"?note@@YAXH@Z"(i32 %t158)
  %t159 = sext i32 2 to i64
  %t160 = load i8, ptr %m1, align 1
  %t161 = call ptr @"??_U@YAPEAX_KUPool@@@Z"(i64 32, i8 %t160)
  call void @llvm.memset.p0.i64(ptr align 4 %t161, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t161, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t161, i8 0, i64 8, i1 false)
  store i32 1, ptr %t161, align 4
  %t162 = getelementptr inbounds i8, ptr %t161, i64 4
  store i32 2, ptr %t162, align 4
  %t163 = getelementptr inbounds i8, ptr %t161, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t163, i8 0, i64 8, i1 false)
  store i32 3, ptr %t163, align 4
  %t164 = getelementptr inbounds i8, ptr %t161, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t164, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t164, i8 0, i64 8, i1 false)
  store i32 4, ptr %t164, align 4
  %t165 = getelementptr inbounds i8, ptr %t164, i64 4
  store i32 5, ptr %t165, align 4
  store ptr %t161, ptr %v70, align 8
  %t166 = load ptr, ptr %v70, align 8
  %t167 = sext i32 0 to i64
  %t168 = mul i64 %t167, 16
  %t169 = getelementptr inbounds i8, ptr %t166, i64 %t168
  %t170 = sext i32 1 to i64
  %t171 = mul i64 %t170, 8
  %t172 = getelementptr inbounds i8, ptr %t169, i64 %t171
  %t173 = load i32, ptr %t172, align 4
  call void @"?note@@YAXH@Z"(i32 %t173)
  %t174 = load ptr, ptr %v70, align 8
  %t175 = sext i32 0 to i64
  %t176 = mul i64 %t175, 16
  %t177 = getelementptr inbounds i8, ptr %t174, i64 %t176
  %t178 = sext i32 1 to i64
  %t179 = mul i64 %t178, 8
  %t180 = getelementptr inbounds i8, ptr %t177, i64 %t179
  %t181 = getelementptr inbounds i8, ptr %t180, i64 4
  %t182 = load i32, ptr %t181, align 4
  call void @"?note@@YAXH@Z"(i32 %t182)
  %t183 = load ptr, ptr %v70, align 8
  %t184 = sext i32 1 to i64
  %t185 = mul i64 %t184, 16
  %t186 = getelementptr inbounds i8, ptr %t183, i64 %t185
  %t187 = sext i32 1 to i64
  %t188 = mul i64 %t187, 8
  %t189 = getelementptr inbounds i8, ptr %t186, i64 %t188
  %t190 = load i32, ptr %t189, align 4
  call void @"?note@@YAXH@Z"(i32 %t190)
  %t191 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 4, ptr %t191, align 4
  store ptr %t191, ptr %v71, align 8
  %t192 = load ptr, ptr %v71, align 8
  %t193 = load i32, ptr %t192, align 4
  call void @"?note@@YAXH@Z"(i32 %t193)
  %t194 = load ptr, ptr %v71, align 8
  %t195 = icmp ne ptr %t194, null
  br i1 %t195, label %L11, label %L12
L11:
  call void @"??3@YAXPEAX_K@Z"(ptr %t194, i64 4)
  br label %L12
L12:
  %t196 = call i32 @"?f@@YAHH@Z"(i32 2)
  %t197 = sext i32 %t196 to i64
  %t198 = mul i64 %t197, 3
  %t199 = mul i64 %t197, 12
  %t200 = call i32 @"?f@@YAHH@Z"(i32 3)
  %t201 = sext i32 %t200 to i64
  %t202 = mul i64 %t201, 4
  %t203 = sext i32 4 to i64
  %t204 = call ptr @"??_U@YAPEAX_KD@Z"(i64 16, i8 97)
  %t205 = icmp ne ptr %t204, null
  br i1 %t205, label %L13, label %L14
L13:
  call void @llvm.memset.p0.i64(ptr align 4 %t204, i8 0, i64 16, i1 false)
  store i32 1, ptr %t204, align 4
  %t206 = getelementptr inbounds i8, ptr %t204, i64 4
  store i32 2, ptr %t206, align 4
  br label %L14
L14:
  %t207 = icmp eq ptr %t204, null
  %t208 = zext i1 %t207 to i32
  call void @"?note@@YAXH@Z"(i32 %t208)
  ret void
}

define dso_local void @"?objects@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v72 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 4, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0C@@QEAA@HH@Z"(ptr %t2, i32 1, i32 2)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = call ptr @"??0C@@QEAA@H@Z"(ptr %t4, i32 3)
  %t6 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  %t7 = call ptr @"??0C@@QEAA@H@Z"(ptr %t6, i32 4)
  %t8 = getelementptr inbounds i8, ptr %t6, i64 4
  %t9 = call ptr @"??0C@@QEAA@XZ"(ptr %t8)
  store ptr %t2, ptr %v74, align 8
  %t10 = load ptr, ptr %v74, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  call void @"?note@@YAXH@Z"(i32 %t17)
  %t18 = load ptr, ptr %v74, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L1, label %L2
L1:
  %t20 = getelementptr inbounds i8, ptr %t18, i64 -8
  %t21 = load i64, ptr %t20, align 8
  store i64 %t21, ptr %m0, align 8
  br label %L3
L3:
  %t22 = load i64, ptr %m0, align 8
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %L4, label %L5
L4:
  %t24 = sub i64 %t22, 1
  store i64 %t24, ptr %m0, align 8
  %t25 = getelementptr inbounds [4 x i8], ptr %t18, i64 %t24
  call void @"??1C@@QEAA@XZ"(ptr %t25)
  br label %L3
L5:
  %t26 = mul i64 %t21, 4
  %t27 = add i64 %t26, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t20, i64 %t27)
  br label %L2
L2:
  %t28 = load i32, ptr %v72, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = mul i64 %t29, 2
  %t31 = mul i64 %t29, 8
  %t32 = add i64 %t31, 8
  %t33 = icmp ugt i64 %t29, 2305843009213693950
  %t34 = select i1 %t33, i64 -1, i64 %t32
  %t35 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t34)
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  store i64 %t30, ptr %t35, align 8
  store i64 0, ptr %m1, align 8
  br label %L6
L6:
  %t37 = load i64, ptr %m1, align 8
  %t38 = icmp ult i64 %t37, %t30
  br i1 %t38, label %L7, label %L8
L7:
  %t39 = getelementptr inbounds [4 x i8], ptr %t36, i64 %t37
  %t40 = call ptr @"??0C@@QEAA@XZ"(ptr %t39)
  %t41 = add i64 %t37, 1
  store i64 %t41, ptr %m1, align 8
  br label %L6
L8:
  store ptr %t36, ptr %v75, align 8
  %t42 = load ptr, ptr %v75, align 8
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  call void @"?note@@YAXH@Z"(i32 %t49)
  %t50 = load i32, ptr @"?alive@@3HA", align 4
  call void @"?note@@YAXH@Z"(i32 %t50)
  %t51 = load ptr, ptr %v75, align 8
  %t52 = icmp ne ptr %t51, null
  br i1 %t52, label %L9, label %L10
L9:
  %t53 = getelementptr inbounds i8, ptr %t51, i64 -8
  %t54 = load i64, ptr %t53, align 8
  store i64 %t54, ptr %m2, align 8
  br label %L11
L11:
  %t55 = load i64, ptr %m2, align 8
  %t56 = icmp ne i64 %t55, 0
  br i1 %t56, label %L12, label %L13
L12:
  %t57 = sub i64 %t55, 1
  store i64 %t57, ptr %m2, align 8
  %t58 = getelementptr inbounds [4 x i8], ptr %t51, i64 %t57
  call void @"??1C@@QEAA@XZ"(ptr %t58)
  br label %L11
L13:
  %t59 = mul i64 %t54, 4
  %t60 = add i64 %t59, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t53, i64 %t60)
  br label %L10
L10:
  %t61 = load i32, ptr %v72, align 4
  %t62 = sext i32 %t61 to i64
  %t63 = mul i64 %t62, 4
  %t64 = add i64 %t63, 8
  %t65 = icmp ugt i64 %t62, 4611686018427387901
  %t66 = select i1 %t65, i64 -1, i64 %t64
  %t67 = icmp ult i64 %t62, 2
  %t68 = select i1 %t67, i64 -1, i64 %t66
  %t69 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t68)
  %t70 = getelementptr inbounds i8, ptr %t69, i64 8
  store i64 %t62, ptr %t69, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t70, i8 0, i64 8, i1 false)
  %t71 = call ptr @"??0C@@QEAA@HH@Z"(ptr %t70, i32 1, i32 2)
  %t72 = getelementptr inbounds i8, ptr %t70, i64 4
  %t73 = call ptr @"??0C@@QEAA@H@Z"(ptr %t72, i32 3)
  store i64 2, ptr %m3, align 8
  br label %L14
L14:
  %t74 = load i64, ptr %m3, align 8
  %t75 = icmp ult i64 %t74, %t62
  br i1 %t75, label %L15, label %L16
L15:
  %t76 = getelementptr inbounds [4 x i8], ptr %t70, i64 %t74
  call void @llvm.memset.p0.i64(ptr align 1 %t76, i8 0, i64 4, i1 false)
  %t77 = call ptr @"??0C@@QEAA@XZ"(ptr %t76)
  %t78 = add i64 %t74, 1
  store i64 %t78, ptr %m3, align 8
  br label %L14
L16:
  store ptr %t70, ptr %v76, align 8
  %t79 = load ptr, ptr %v76, align 8
  %t80 = sext i32 2 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr %t79, i64 %t81
  %t83 = load i32, ptr %t82, align 4
  call void @"?note@@YAXH@Z"(i32 %t83)
  %t84 = load ptr, ptr %v76, align 8
  %t85 = icmp ne ptr %t84, null
  br i1 %t85, label %L17, label %L18
L17:
  %t86 = getelementptr inbounds i8, ptr %t84, i64 -8
  %t87 = load i64, ptr %t86, align 8
  store i64 %t87, ptr %m4, align 8
  br label %L19
L19:
  %t88 = load i64, ptr %m4, align 8
  %t89 = icmp ne i64 %t88, 0
  br i1 %t89, label %L20, label %L21
L20:
  %t90 = sub i64 %t88, 1
  store i64 %t90, ptr %m4, align 8
  %t91 = getelementptr inbounds [4 x i8], ptr %t84, i64 %t90
  call void @"??1C@@QEAA@XZ"(ptr %t91)
  br label %L19
L21:
  %t92 = mul i64 %t87, 4
  %t93 = add i64 %t92, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t86, i64 %t93)
  br label %L18
L18:
  %t94 = sext i32 3 to i64
  %t95 = load i8, ptr %m5, align 1
  %t96 = call ptr @"??_U@YAPEAX_KUPool@@@Z"(i64 20, i8 %t95)
  %t97 = getelementptr inbounds i8, ptr %t96, i64 8
  store i64 3, ptr %t96, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t97, i8 0, i64 12, i1 false)
  %t98 = call ptr @"??0C@@QEAA@H@Z"(ptr %t97, i32 5)
  %t99 = getelementptr inbounds i8, ptr %t97, i64 4
  %t100 = call ptr @"??0C@@QEAA@XZ"(ptr %t99)
  %t101 = getelementptr inbounds i8, ptr %t99, i64 4
  %t102 = call ptr @"??0C@@QEAA@XZ"(ptr %t101)
  store ptr %t97, ptr %v77, align 8
  %t103 = load ptr, ptr %v77, align 8
  %t104 = sext i32 0 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %t103, i64 %t105
  %t107 = load i32, ptr %t106, align 4
  call void @"?note@@YAXH@Z"(i32 %t107)
  %t108 = load ptr, ptr %v77, align 8
  %t109 = sext i32 2 to i64
  %t110 = mul i64 %t109, 4
  %t111 = getelementptr inbounds i8, ptr %t108, i64 %t110
  %t112 = load i32, ptr %t111, align 4
  call void @"?note@@YAXH@Z"(i32 %t112)
  %t113 = sext i32 2 to i64
  call void @llvm.memset.p0.i64(ptr align 4 @"?pool@@3PADA", i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?pool@@3PADA", i8 0, i64 4, i1 false)
  %t114 = call ptr @"??0C@@QEAA@H@Z"(ptr @"?pool@@3PADA", i32 6)
  %t115 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t115, i8 0, i64 4, i1 false)
  %t116 = call ptr @"??0C@@QEAA@XZ"(ptr %t115)
  store ptr @"?pool@@3PADA", ptr %v78, align 8
  %t117 = load ptr, ptr %v78, align 8
  %t118 = sext i32 0 to i64
  %t119 = mul i64 %t118, 4
  %t120 = getelementptr inbounds i8, ptr %t117, i64 %t119
  %t121 = sext i32 0 to i64
  %t122 = mul i64 %t121, 4
  %t123 = getelementptr inbounds i8, ptr %t120, i64 %t122
  %t124 = load i32, ptr %t123, align 4
  call void @"?note@@YAXH@Z"(i32 %t124)
  %t125 = load ptr, ptr %v78, align 8
  %t126 = sext i32 1 to i64
  %t127 = mul i64 %t126, 4
  %t128 = getelementptr inbounds i8, ptr %t125, i64 %t127
  %t129 = sext i32 0 to i64
  %t130 = mul i64 %t129, 4
  %t131 = getelementptr inbounds i8, ptr %t128, i64 %t130
  %t132 = load i32, ptr %t131, align 4
  call void @"?note@@YAXH@Z"(i32 %t132)
  %t133 = sext i32 2 to i64
  %t134 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  call void @llvm.memset.p0.i64(ptr align 4 %t134, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t134, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t134, i8 0, i64 8, i1 false)
  store i32 1, ptr %t134, align 4
  %t135 = getelementptr inbounds i8, ptr %t134, i64 4
  store i32 2, ptr %t135, align 4
  %t136 = getelementptr inbounds i8, ptr %t134, i64 8
  store i32 7, ptr %t136, align 4
  %t137 = getelementptr inbounds i8, ptr %t134, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t137, i8 0, i64 16, i1 false)
  store i32 7, ptr %t137, align 4
  %t138 = getelementptr inbounds i8, ptr %t137, i64 8
  store i32 7, ptr %t138, align 4
  store ptr %t134, ptr %v79, align 8
  %t139 = load ptr, ptr %v79, align 8
  %t140 = sext i32 0 to i64
  %t141 = mul i64 %t140, 16
  %t142 = getelementptr inbounds i8, ptr %t139, i64 %t141
  %t143 = sext i32 0 to i64
  %t144 = mul i64 %t143, 8
  %t145 = getelementptr inbounds i8, ptr %t142, i64 %t144
  %t146 = getelementptr inbounds i8, ptr %t145, i64 4
  %t147 = load i32, ptr %t146, align 4
  call void @"?note@@YAXH@Z"(i32 %t147)
  %t148 = load ptr, ptr %v79, align 8
  %t149 = sext i32 0 to i64
  %t150 = mul i64 %t149, 16
  %t151 = getelementptr inbounds i8, ptr %t148, i64 %t150
  %t152 = sext i32 1 to i64
  %t153 = mul i64 %t152, 8
  %t154 = getelementptr inbounds i8, ptr %t151, i64 %t153
  %t155 = load i32, ptr %t154, align 4
  call void @"?note@@YAXH@Z"(i32 %t155)
  %t156 = load ptr, ptr %v79, align 8
  %t157 = sext i32 0 to i64
  %t158 = mul i64 %t157, 16
  %t159 = getelementptr inbounds i8, ptr %t156, i64 %t158
  %t160 = sext i32 1 to i64
  %t161 = mul i64 %t160, 8
  %t162 = getelementptr inbounds i8, ptr %t159, i64 %t161
  %t163 = getelementptr inbounds i8, ptr %t162, i64 4
  %t164 = load i32, ptr %t163, align 4
  call void @"?note@@YAXH@Z"(i32 %t164)
  %t165 = load ptr, ptr %v79, align 8
  %t166 = icmp ne ptr %t165, null
  br i1 %t166, label %L22, label %L23
L22:
  call void @"??_V@YAXPEAX@Z"(ptr %t165)
  br label %L23
L23:
  %t167 = sext i32 2 to i64
  %t168 = call ptr @"??_UOwn@@SAPEAX_K@Z"(i64 224)
  %t169 = getelementptr inbounds i8, ptr %t168, i64 32
  store i64 6, ptr %t168, align 8
  store i64 0, ptr %m6, align 8
  br label %L24
L24:
  %t170 = load i64, ptr %m6, align 8
  %t171 = icmp ult i64 %t170, 6
  br i1 %t171, label %L25, label %L26
L25:
  %t172 = getelementptr inbounds [32 x i8], ptr %t169, i64 %t170
  store i32 2, ptr %t172, align 4
  %t173 = add i64 %t170, 1
  store i64 %t173, ptr %m6, align 8
  br label %L24
L26:
  store ptr %t169, ptr %v80, align 8
  %t174 = load ptr, ptr %v80, align 8
  %t175 = sext i32 1 to i64
  %t176 = mul i64 %t175, 96
  %t177 = getelementptr inbounds i8, ptr %t174, i64 %t176
  %t178 = sext i32 2 to i64
  %t179 = mul i64 %t178, 32
  %t180 = getelementptr inbounds i8, ptr %t177, i64 %t179
  %t181 = load i32, ptr %t180, align 4
  call void @"?note@@YAXH@Z"(i32 %t181)
  %t182 = load ptr, ptr %v80, align 8
  %t183 = icmp ne ptr %t182, null
  br i1 %t183, label %L27, label %L28
L27:
  %t184 = getelementptr inbounds i8, ptr %t182, i64 -32
  %t185 = load i64, ptr %t184, align 8
  store i64 %t185, ptr %m7, align 8
  br label %L29
L29:
  %t186 = load i64, ptr %m7, align 8
  %t187 = icmp ne i64 %t186, 0
  br i1 %t187, label %L30, label %L31
L30:
  %t188 = sub i64 %t186, 1
  store i64 %t188, ptr %m7, align 8
  %t189 = getelementptr inbounds [32 x i8], ptr %t182, i64 %t188
  call void @"??1Own@@QEAA@XZ"(ptr %t189)
  br label %L29
L31:
  %t190 = mul i64 %t185, 32
  %t191 = add i64 %t190, 32
  call void @"??_VOwn@@SAXPEAX_K@Z"(ptr %t184, i64 %t191)
  br label %L28
L28:
  %t192 = sext i32 2 to i64
  %t193 = call ptr @"??2@YAPEAX_KPEAUPool@@@Z"(i64 96, ptr null)
  %t194 = getelementptr inbounds i8, ptr %t193, i64 32
  store i64 2, ptr %t193, align 8
  store i64 0, ptr %m8, align 8
  br label %L32
L32:
  %t195 = load i64, ptr %m8, align 8
  %t196 = icmp ult i64 %t195, 2
  br i1 %t196, label %L33, label %L34
L33:
  %t197 = getelementptr inbounds [32 x i8], ptr %t194, i64 %t195
  store i32 2, ptr %t197, align 4
  %t198 = add i64 %t195, 1
  store i64 %t198, ptr %m8, align 8
  br label %L32
L34:
  store ptr %t194, ptr %v81, align 8
  %t199 = load ptr, ptr %v81, align 8
  %t200 = sext i32 1 to i64
  %t201 = mul i64 %t200, 32
  %t202 = getelementptr inbounds i8, ptr %t199, i64 %t201
  %t203 = load i32, ptr %t202, align 4
  call void @"?note@@YAXH@Z"(i32 %t203)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v83 = alloca i64, align 8
  call void @"?numbers@@YAXH@Z"(i32 3)
  call void @"?objects@@YAXH@Z"(i32 3)
  %t0 = sext i32 61 to i64
  %t1 = shl i64 1, %t0
  %t2 = sext i32 1 to i64
  %t3 = add nsw i64 %t1, %t2
  store i64 %t3, ptr %v83, align 8
  %t4 = load atomic volatile i64, ptr %v83 acquire, align 8
  %t5 = mul i64 %t4, 8
  %t6 = icmp ugt i64 %t4, 2305843009213693951
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = load i8, ptr %m0, align 1
  %t9 = call ptr @"??_U@YAPEAX_KUPool@@@Z"(i64 %t7, i8 %t8)
  %t10 = load i64, ptr @"?last@@3_KA", align 8
  %t11 = xor i64 0, -1
  %t12 = icmp eq i64 %t10, %t11
  %t13 = zext i1 %t12 to i32
  call void @"?note@@YAXH@Z"(i32 %t13)
  %t14 = load i32, ptr @"?hash@@3IA", align 4
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v43, align 4
  %t3 = load i32, ptr %v44, align 4
  %t4 = mul nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr %v43, align 4
  %t6 = load i32, ptr %v44, align 4
  %t7 = sub nsw i32 %t5, %t6
  call void @"?note@@YAXH@Z"(i32 %t7)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v41, align 4
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?alive@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?alive@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_UOwn@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v55 = alloca i64, align 8
  store i64 %a0, ptr %v55, align 8
  %t0 = load i64, ptr %v55, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret ptr @"?pool@@3PADA"
}

$"??_UOwn@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??1Own@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 8)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Own@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VOwn@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca i64, align 8
  store ptr %a0, ptr %v57, align 8
  store i64 %a1, ptr %v58, align 8
  %t0 = load i64, ptr %v58, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 2
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret void
}

$"??_VOwn@@SAXPEAX_K@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"de\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"hey\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

