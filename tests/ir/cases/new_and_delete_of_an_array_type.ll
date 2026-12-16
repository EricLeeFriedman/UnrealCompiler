target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca [2 x [4 x i8]], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca [2 x [2 x [8 x i8]]], align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca [2 x [3 x i32]], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  store i32 3, ptr %v29, align 4
  %t0 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 %t2
  store i32 9, ptr %t3, align 4
  %t4 = call ptr @"??$make_at@$$BY01UCounted@@$$V@@YAPEAY01UCounted@@PEAY01U0@@Z"(ptr %v29)
  store ptr %t4, ptr %v31, align 8
  %t5 = load ptr, ptr %v31, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v31, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  store i32 %t15, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 1, ptr %v33, align 4
  %t16 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v33, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 3, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 4, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v33, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t19, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t19, i8 0, i64 8, i1 false)
  store i32 5, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store i32 6, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %t19, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 8, i1 false)
  store i32 7, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store i32 8, ptr %t22, align 4
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr %v33, i64 %t24
  %t26 = call ptr @"??$make_at@$$BY01UItem@@$$V@@YAPEAY01UItem@@PEAY01U0@@Z"(ptr %t25)
  store ptr %t26, ptr %v35, align 8
  %t27 = sext i32 2 to i64
  %t28 = mul i64 %t27, 16
  %t29 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t28)
  %t30 = mul i64 %t27, 2
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t31 = load i64, ptr %m0, align 8
  %t32 = icmp ult i64 %t31, %t30
  br i1 %t32, label %L2, label %L3
L2:
  %t33 = getelementptr inbounds [8 x i8], ptr %t29, i64 %t31
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  store i32 7, ptr %t34, align 4
  %t35 = add i64 %t31, 1
  store i64 %t35, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t29, ptr %v36, align 8
  %t36 = load ptr, ptr %v36, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t36)
  br label %L5
L5:
  %t38 = load ptr, ptr %v35, align 8
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 16
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 8
  %t44 = getelementptr inbounds i8, ptr %t41, i64 %t43
  %t45 = getelementptr inbounds i8, ptr %t44, i64 4
  %t46 = load i32, ptr %t45, align 4
  %t47 = load ptr, ptr %v35, align 8
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 16
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 8
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t46, %t55
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 16
  %t59 = getelementptr inbounds i8, ptr %v33, i64 %t58
  %t60 = sext i32 1 to i64
  %t61 = mul i64 %t60, 8
  %t62 = getelementptr inbounds i8, ptr %t59, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t56, %t63
  store i32 %t64, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  store i32 5, ptr %v38, align 4
  %t65 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 6, ptr %t65, align 4
  %t66 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 7, ptr %t66, align 4
  %t67 = getelementptr inbounds i8, ptr %v38, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t67, i8 0, i64 12, i1 false)
  store i32 8, ptr %t67, align 4
  %t68 = getelementptr inbounds i8, ptr %t67, i64 4
  store i32 9, ptr %t68, align 4
  %t69 = getelementptr inbounds i8, ptr %t67, i64 8
  store i32 10, ptr %t69, align 4
  %t70 = sext i32 1 to i64
  %t71 = mul i64 %t70, 12
  %t72 = getelementptr inbounds i8, ptr %v38, i64 %t71
  %t73 = call ptr @"??$make_at@$$BY02H$$V@@YAPEAY02HPEAY02H@Z"(ptr %t72)
  store ptr %t73, ptr %v40, align 8
  %t74 = load ptr, ptr %v40, align 8
  %t75 = sext i32 0 to i64
  %t76 = mul i64 %t75, 12
  %t77 = getelementptr inbounds i8, ptr %t74, i64 %t76
  %t78 = sext i32 0 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = load i32, ptr %t80, align 4
  %t82 = load ptr, ptr %v40, align 8
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 12
  %t85 = getelementptr inbounds i8, ptr %t82, i64 %t84
  %t86 = sext i32 1 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %t85, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t81, %t89
  %t91 = load ptr, ptr %v40, align 8
  %t92 = sext i32 0 to i64
  %t93 = mul i64 %t92, 12
  %t94 = getelementptr inbounds i8, ptr %t91, i64 %t93
  %t95 = sext i32 2 to i64
  %t96 = mul i64 %t95, 4
  %t97 = getelementptr inbounds i8, ptr %t94, i64 %t96
  %t98 = load i32, ptr %t97, align 4
  %t99 = add nsw i32 %t90, %t98
  %t100 = sext i32 0 to i64
  %t101 = mul i64 %t100, 12
  %t102 = getelementptr inbounds i8, ptr %v38, i64 %t101
  %t103 = sext i32 0 to i64
  %t104 = mul i64 %t103, 4
  %t105 = getelementptr inbounds i8, ptr %t102, i64 %t104
  %t106 = load i32, ptr %t105, align 4
  %t107 = add nsw i32 %t99, %t106
  %t108 = sext i32 0 to i64
  %t109 = mul i64 %t108, 12
  %t110 = getelementptr inbounds i8, ptr %v38, i64 %t109
  %t111 = sext i32 2 to i64
  %t112 = mul i64 %t111, 4
  %t113 = getelementptr inbounds i8, ptr %t110, i64 %t112
  %t114 = load i32, ptr %t113, align 4
  %t115 = add nsw i32 %t107, %t114
  store i32 %t115, ptr %v41, align 4
  %t116 = sext i32 2 to i64
  %t117 = mul i64 %t116, 12
  %t118 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t117)
  store ptr %t118, ptr %v42, align 8
  %t119 = load ptr, ptr %v42, align 8
  %t120 = sext i32 1 to i64
  %t121 = mul i64 %t120, 12
  %t122 = getelementptr inbounds i8, ptr %t119, i64 %t121
  %t123 = sext i32 2 to i64
  %t124 = mul i64 %t123, 4
  %t125 = getelementptr inbounds i8, ptr %t122, i64 %t124
  store i32 4, ptr %t125, align 4
  %t126 = load ptr, ptr %v42, align 8
  %t127 = sext i32 1 to i64
  %t128 = mul i64 %t127, 12
  %t129 = getelementptr inbounds i8, ptr %t126, i64 %t128
  %t130 = sext i32 2 to i64
  %t131 = mul i64 %t130, 4
  %t132 = getelementptr inbounds i8, ptr %t129, i64 %t131
  %t133 = load i32, ptr %t132, align 4
  %t134 = load i32, ptr %v41, align 4
  %t135 = add nsw i32 %t134, %t133
  store i32 %t135, ptr %v41, align 4
  %t136 = load ptr, ptr %v42, align 8
  %t137 = icmp ne ptr %t136, null
  br i1 %t137, label %L6, label %L7
L6:
  call void @"??_V@YAXPEAX@Z"(ptr %t136)
  br label %L7
L7:
  %t138 = load i32, ptr %v41, align 4
  %t139 = load i32, ptr %v37, align 4
  %t140 = add nsw i32 %t138, %t139
  %t141 = load i32, ptr %v32, align 4
  %t142 = add nsw i32 %t140, %t141
  %t143 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1Counted@@QEAA@XZ"(ptr %t143)
  call void @"??1Counted@@QEAA@XZ"(ptr %v29)
  ret i32 %t142
}

define linkonce_odr dso_local ptr @"??$make_at@$$BY01UCounted@@$$V@@YAPEAY01UCounted@@PEAY01U0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, 2
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [4 x i8], ptr %t0, i64 %t1
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = add i64 %t1, 1
  store i64 %t4, ptr %m0, align 8
  br label %L1
L3:
  %t5 = load ptr, ptr %v16, align 8
  ret ptr %t5
}

$"??$make_at@$$BY01UCounted@@$$V@@YAPEAY01UCounted@@PEAY01U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_at@$$BY01UItem@@$$V@@YAPEAY01UItem@@PEAY01U0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, 2
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [8 x i8], ptr %t0, i64 %t1
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 7, ptr %t4, align 4
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  %t6 = load ptr, ptr %v16, align 8
  ret ptr %t6
}

$"??$make_at@$$BY01UItem@@$$V@@YAPEAY01UItem@@PEAY01U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$make_at@$$BY02H$$V@@YAPEAY02HPEAY02H@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = load ptr, ptr %v16, align 8
  ret ptr %t1
}

$"??$make_at@$$BY02H$$V@@YAPEAY02HPEAY02H@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

