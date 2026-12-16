target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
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
  store ptr %t29, ptr %v36, align 8
  %t30 = load ptr, ptr %v36, align 8
  %t31 = icmp ne ptr %t30, null
  br i1 %t31, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t30)
  br label %L2
L2:
  %t32 = load ptr, ptr %v35, align 8
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 16
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = load ptr, ptr %v35, align 8
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 16
  %t44 = getelementptr inbounds i8, ptr %t41, i64 %t43
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 8
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = getelementptr inbounds i8, ptr %t47, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t40, %t49
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 16
  %t53 = getelementptr inbounds i8, ptr %v33, i64 %t52
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 8
  %t56 = getelementptr inbounds i8, ptr %t53, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t50, %t57
  store i32 %t58, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 12, i1 false)
  store i32 5, ptr %v38, align 4
  %t59 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 6, ptr %t59, align 4
  %t60 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 7, ptr %t60, align 4
  %t61 = getelementptr inbounds i8, ptr %v38, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t61, i8 0, i64 12, i1 false)
  store i32 8, ptr %t61, align 4
  %t62 = getelementptr inbounds i8, ptr %t61, i64 4
  store i32 9, ptr %t62, align 4
  %t63 = getelementptr inbounds i8, ptr %t61, i64 8
  store i32 10, ptr %t63, align 4
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 12
  %t66 = getelementptr inbounds i8, ptr %v38, i64 %t65
  %t67 = call ptr @"??$make_at@$$BY02H$$V@@YAPEAY02HPEAY02H@Z"(ptr %t66)
  store ptr %t67, ptr %v40, align 8
  %t68 = load ptr, ptr %v40, align 8
  %t69 = sext i32 0 to i64
  %t70 = mul i64 %t69, 12
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = sext i32 0 to i64
  %t73 = mul i64 %t72, 4
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  %t75 = load i32, ptr %t74, align 4
  %t76 = load ptr, ptr %v40, align 8
  %t77 = sext i32 0 to i64
  %t78 = mul i64 %t77, 12
  %t79 = getelementptr inbounds i8, ptr %t76, i64 %t78
  %t80 = sext i32 1 to i64
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr %t79, i64 %t81
  %t83 = load i32, ptr %t82, align 4
  %t84 = add nsw i32 %t75, %t83
  %t85 = load ptr, ptr %v40, align 8
  %t86 = sext i32 0 to i64
  %t87 = mul i64 %t86, 12
  %t88 = getelementptr inbounds i8, ptr %t85, i64 %t87
  %t89 = sext i32 2 to i64
  %t90 = mul i64 %t89, 4
  %t91 = getelementptr inbounds i8, ptr %t88, i64 %t90
  %t92 = load i32, ptr %t91, align 4
  %t93 = add nsw i32 %t84, %t92
  %t94 = sext i32 0 to i64
  %t95 = mul i64 %t94, 12
  %t96 = getelementptr inbounds i8, ptr %v38, i64 %t95
  %t97 = sext i32 0 to i64
  %t98 = mul i64 %t97, 4
  %t99 = getelementptr inbounds i8, ptr %t96, i64 %t98
  %t100 = load i32, ptr %t99, align 4
  %t101 = add nsw i32 %t93, %t100
  %t102 = sext i32 0 to i64
  %t103 = mul i64 %t102, 12
  %t104 = getelementptr inbounds i8, ptr %v38, i64 %t103
  %t105 = sext i32 2 to i64
  %t106 = mul i64 %t105, 4
  %t107 = getelementptr inbounds i8, ptr %t104, i64 %t106
  %t108 = load i32, ptr %t107, align 4
  %t109 = add nsw i32 %t101, %t108
  store i32 %t109, ptr %v41, align 4
  %t110 = sext i32 2 to i64
  %t111 = mul i64 %t110, 12
  %t112 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t111)
  store ptr %t112, ptr %v42, align 8
  %t113 = load ptr, ptr %v42, align 8
  %t114 = sext i32 1 to i64
  %t115 = mul i64 %t114, 12
  %t116 = getelementptr inbounds i8, ptr %t113, i64 %t115
  %t117 = sext i32 2 to i64
  %t118 = mul i64 %t117, 4
  %t119 = getelementptr inbounds i8, ptr %t116, i64 %t118
  store i32 4, ptr %t119, align 4
  %t120 = load ptr, ptr %v42, align 8
  %t121 = sext i32 1 to i64
  %t122 = mul i64 %t121, 12
  %t123 = getelementptr inbounds i8, ptr %t120, i64 %t122
  %t124 = sext i32 2 to i64
  %t125 = mul i64 %t124, 4
  %t126 = getelementptr inbounds i8, ptr %t123, i64 %t125
  %t127 = load i32, ptr %t126, align 4
  %t128 = load i32, ptr %v41, align 4
  %t129 = add nsw i32 %t128, %t127
  store i32 %t129, ptr %v41, align 4
  %t130 = load ptr, ptr %v42, align 8
  %t131 = icmp ne ptr %t130, null
  br i1 %t131, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t130)
  br label %L4
L4:
  %t132 = load i32, ptr %v41, align 4
  %t133 = load i32, ptr %v37, align 4
  %t134 = add nsw i32 %t132, %t133
  %t135 = load i32, ptr %v32, align 4
  %t136 = add nsw i32 %t134, %t135
  %t137 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1Counted@@QEAA@XZ"(ptr %t137)
  call void @"??1Counted@@QEAA@XZ"(ptr %v29)
  ret i32 %t136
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

