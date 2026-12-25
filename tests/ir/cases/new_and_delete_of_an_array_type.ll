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
  %t28 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 32)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t29 = load i64, ptr %m0, align 8
  %t30 = icmp ult i64 %t29, 4
  br i1 %t30, label %L2, label %L3
L2:
  %t31 = getelementptr inbounds [8 x i8], ptr %t28, i64 %t29
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  store i32 7, ptr %t32, align 4
  %t33 = add i64 %t29, 1
  store i64 %t33, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t28, ptr %v36, align 8
  %t34 = load ptr, ptr %v36, align 8
  %t35 = icmp ne ptr %t34, null
  br i1 %t35, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t34)
  br label %L5
L5:
  %t36 = load ptr, ptr %v35, align 8
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 16
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = load ptr, ptr %v35, align 8
  %t46 = sext i32 0 to i64
  %t47 = mul i64 %t46, 16
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 8
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = getelementptr inbounds i8, ptr %t51, i64 4
  %t53 = load i32, ptr %t52, align 4
  %t54 = add nsw i32 %t44, %t53
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 16
  %t57 = getelementptr inbounds i8, ptr %v33, i64 %t56
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t54, %t61
  store i32 %t62, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  store i32 5, ptr %v38, align 4
  %t63 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 6, ptr %t63, align 4
  %t64 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 7, ptr %t64, align 4
  %t65 = getelementptr inbounds i8, ptr %v38, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t65, i8 0, i64 12, i1 false)
  store i32 8, ptr %t65, align 4
  %t66 = getelementptr inbounds i8, ptr %t65, i64 4
  store i32 9, ptr %t66, align 4
  %t67 = getelementptr inbounds i8, ptr %t65, i64 8
  store i32 10, ptr %t67, align 4
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 12
  %t70 = getelementptr inbounds i8, ptr %v38, i64 %t69
  %t71 = call ptr @"??$make_at@$$BY02H$$V@@YAPEAY02HPEAY02H@Z"(ptr %t70)
  store ptr %t71, ptr %v40, align 8
  %t72 = load ptr, ptr %v40, align 8
  %t73 = sext i32 0 to i64
  %t74 = mul i64 %t73, 12
  %t75 = getelementptr inbounds i8, ptr %t72, i64 %t74
  %t76 = sext i32 0 to i64
  %t77 = mul i64 %t76, 4
  %t78 = getelementptr inbounds i8, ptr %t75, i64 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = load ptr, ptr %v40, align 8
  %t81 = sext i32 0 to i64
  %t82 = mul i64 %t81, 12
  %t83 = getelementptr inbounds i8, ptr %t80, i64 %t82
  %t84 = sext i32 1 to i64
  %t85 = mul i64 %t84, 4
  %t86 = getelementptr inbounds i8, ptr %t83, i64 %t85
  %t87 = load i32, ptr %t86, align 4
  %t88 = add nsw i32 %t79, %t87
  %t89 = load ptr, ptr %v40, align 8
  %t90 = sext i32 0 to i64
  %t91 = mul i64 %t90, 12
  %t92 = getelementptr inbounds i8, ptr %t89, i64 %t91
  %t93 = sext i32 2 to i64
  %t94 = mul i64 %t93, 4
  %t95 = getelementptr inbounds i8, ptr %t92, i64 %t94
  %t96 = load i32, ptr %t95, align 4
  %t97 = add nsw i32 %t88, %t96
  %t98 = sext i32 0 to i64
  %t99 = mul i64 %t98, 12
  %t100 = getelementptr inbounds i8, ptr %v38, i64 %t99
  %t101 = sext i32 0 to i64
  %t102 = mul i64 %t101, 4
  %t103 = getelementptr inbounds i8, ptr %t100, i64 %t102
  %t104 = load i32, ptr %t103, align 4
  %t105 = add nsw i32 %t97, %t104
  %t106 = sext i32 0 to i64
  %t107 = mul i64 %t106, 12
  %t108 = getelementptr inbounds i8, ptr %v38, i64 %t107
  %t109 = sext i32 2 to i64
  %t110 = mul i64 %t109, 4
  %t111 = getelementptr inbounds i8, ptr %t108, i64 %t110
  %t112 = load i32, ptr %t111, align 4
  %t113 = add nsw i32 %t105, %t112
  store i32 %t113, ptr %v41, align 4
  %t114 = sext i32 2 to i64
  %t115 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  store ptr %t115, ptr %v42, align 8
  %t116 = load ptr, ptr %v42, align 8
  %t117 = sext i32 1 to i64
  %t118 = mul i64 %t117, 12
  %t119 = getelementptr inbounds i8, ptr %t116, i64 %t118
  %t120 = sext i32 2 to i64
  %t121 = mul i64 %t120, 4
  %t122 = getelementptr inbounds i8, ptr %t119, i64 %t121
  store i32 4, ptr %t122, align 4
  %t123 = load ptr, ptr %v42, align 8
  %t124 = sext i32 1 to i64
  %t125 = mul i64 %t124, 12
  %t126 = getelementptr inbounds i8, ptr %t123, i64 %t125
  %t127 = sext i32 2 to i64
  %t128 = mul i64 %t127, 4
  %t129 = getelementptr inbounds i8, ptr %t126, i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = load i32, ptr %v41, align 4
  %t132 = add nsw i32 %t131, %t130
  store i32 %t132, ptr %v41, align 4
  %t133 = load ptr, ptr %v42, align 8
  %t134 = icmp ne ptr %t133, null
  br i1 %t134, label %L6, label %L7
L6:
  call void @"??_V@YAXPEAX@Z"(ptr %t133)
  br label %L7
L7:
  %t135 = load i32, ptr %v41, align 4
  %t136 = load i32, ptr %v37, align 4
  %t137 = add nsw i32 %t135, %t136
  %t138 = load i32, ptr %v32, align 4
  %t139 = add nsw i32 %t137, %t138
  %t140 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1Counted@@QEAA@XZ"(ptr %t140)
  call void @"??1Counted@@QEAA@XZ"(ptr %v29)
  ret i32 %t139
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
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 12, i1 false)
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

