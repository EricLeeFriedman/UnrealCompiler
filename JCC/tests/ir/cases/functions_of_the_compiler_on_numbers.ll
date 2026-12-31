target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?room@@3PAHA" = dso_local global [32 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca i64, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i8, align 1
  %v30 = alloca float, align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca i8, align 1
  %v37 = alloca i128, align 16
  %v38 = alloca i128, align 16
  %v39 = alloca i8, align 1
  %v40 = alloca i64, align 8
  %v41 = alloca i64, align 8
  %v42 = alloca i128, align 16
  %v43 = alloca i8, align 1
  %t0 = sext i32 240 to i64
  store i64 %t0, ptr %v26, align 8
  %t1 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t2 = call i64 @llvm.ctpop.i64(i64 %t1)
  %t3 = trunc i64 %t2 to i32
  %t4 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t5 = trunc i64 %t4 to i8
  %t6 = call i8 @llvm.ctlz.i8(i8 %t5, i1 true)
  %t7 = zext i8 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  %t9 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t10 = trunc i64 %t9 to i16
  %t11 = sub nsw i32 0, 1
  %t12 = call i16 @llvm.cttz.i16(i16 %t10, i1 true)
  %t13 = zext i16 %t12 to i32
  %t14 = icmp eq i16 %t10, 0
  %t15 = select i1 %t14, i32 %t11, i32 %t13
  %t16 = add nsw i32 %t8, %t15
  %t17 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t18 = sext i32 1 to i64
  %t19 = and i64 %t17, %t18
  %t20 = trunc i64 %t19 to i32
  %t21 = call i32 @llvm.ctlz.i32(i32 %t20, i1 true)
  %t22 = icmp eq i32 %t20, 0
  %t23 = select i1 %t22, i32 77, i32 %t21
  %t24 = add nsw i32 %t16, %t23
  store i32 %t24, ptr %v27, align 4
  %t25 = load i32, ptr %v27, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t28 = trunc i64 %t27 to i32
  %t29 = call i32 @"?carried@@YAIII@Z"(i32 %t28, i32 4294967295)
  %t30 = add nsw i32 %t26, %t29
  %t31 = load atomic volatile i64, ptr %v26 acquire, align 8
  %t32 = trunc i64 %t31 to i8
  %t33 = trunc i32 3 to i8
  %t34 = call i8 @llvm.fshl.i8(i8 %t32, i8 %t32, i8 %t33)
  %t35 = zext i8 %t34 to i32
  %t36 = add nsw i32 %t30, %t35
  store i32 %t36, ptr %v27, align 4
  store i32 3, ptr %v28, align 4
  %t37 = load i32, ptr %v27, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = atomicrmw min ptr %v28, i32 1 seq_cst, align 4
  %t40 = add nsw i32 %t38, %t39
  %t41 = load i32, ptr %v28, align 4
  %t42 = add nsw i32 %t40, %t41
  %t43 = atomicrmw max ptr %v28, i32 11 seq_cst, align 4
  %t45 = icmp sgt i32 %t43, 11
  %t44 = select i1 %t45, i32 %t43, i32 11
  %t46 = add nsw i32 %t42, %t44
  %t47 = atomicrmw nand ptr %v28, i32 6 seq_cst, align 4
  %t49 = and i32 %t47, 6
  %t48 = xor i32 %t49, -1
  %t50 = add nsw i32 %t46, %t48
  store i32 %t50, ptr %v27, align 4
  %t51 = zext i1 false to i8
  store i8 %t51, ptr %v29, align 1
  %t52 = load i32, ptr %v27, align 4
  %t53 = mul nsw i32 %t52, 3
  %t54 = atomicrmw xchg ptr %v29, i8 1 seq_cst, align 1
  %t55 = icmp ne i8 %t54, 0
  %t56 = zext i1 %t55 to i32
  %t57 = add nsw i32 %t53, %t56
  %t58 = load i8, ptr %v29, align 1
  %t59 = trunc i8 %t58 to i1
  %t60 = zext i1 %t59 to i32
  %t61 = mul nsw i32 %t60, 2
  %t62 = add nsw i32 %t57, %t61
  %t63 = zext i1 false to i8
  %t64 = atomicrmw xchg ptr %v29, i8 %t63 seq_cst, align 1
  %t65 = trunc i8 %t64 to i1
  %t66 = zext i1 %t65 to i32
  %t67 = mul nsw i32 %t66, 4
  %t68 = add nsw i32 %t62, %t67
  %t69 = load atomic i8, ptr %v29 seq_cst, align 1
  %t70 = trunc i8 %t69 to i1
  %t71 = zext i1 %t70 to i32
  %t72 = mul nsw i32 %t71, 8
  %t73 = add nsw i32 %t68, %t72
  store i32 %t73, ptr %v27, align 4
  store float 0x3FF8000000000000, ptr %v30, align 4
  %t74 = load i32, ptr %v27, align 4
  %t75 = mul nsw i32 %t74, 3
  %t76 = atomicrmw fadd ptr %v30, float 0x4000000000000000 seq_cst, align 4
  %t77 = sitofp i32 2 to float
  %t78 = fmul float %t76, %t77
  %t79 = load float, ptr %v30, align 4
  %t80 = sitofp i32 10 to float
  %t81 = fmul float %t79, %t80
  %t82 = fadd float %t78, %t81
  %t83 = fptosi float %t82 to i32
  %t84 = add nsw i32 %t75, %t83
  store i32 %t84, ptr %v27, align 4
  %t85 = sext i32 8 to i64
  %t86 = mul i64 %t85, 4
  %t87 = getelementptr inbounds i8, ptr @"?room@@3PAHA", i64 %t86
  store ptr %t87, ptr %v31, align 8
  %t88 = load i32, ptr %v27, align 4
  %t89 = mul nsw i32 %t88, 3
  %t90 = sext i32 4 to i64
  %t91 = atomicrmw add ptr %v31, i64 %t90 seq_cst, align 8
  %t92 = add i64 %t91, %t90
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = ptrtoint ptr %t93 to i64
  %t95 = ptrtoint ptr @"?room@@3PAHA" to i64
  %t96 = sub i64 %t94, %t95
  %t97 = sdiv exact i64 %t96, 4
  %t98 = trunc i64 %t97 to i32
  %t99 = add nsw i32 %t89, %t98
  store i32 %t99, ptr %v27, align 4
  %t100 = sext i32 8 to i64
  %t101 = mul i64 %t100, 4
  %t102 = getelementptr inbounds i8, ptr @"?room@@3PAHA", i64 %t101
  store ptr %t102, ptr %v32, align 8
  %t103 = load i32, ptr %v27, align 4
  %t104 = mul nsw i32 %t103, 3
  %t105 = sext i32 3 to i64
  %t106 = mul i64 %t105, 4
  %t107 = atomicrmw sub ptr %v32, i64 %t106 seq_cst, align 8
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = ptrtoint ptr %t108 to i64
  %t110 = ptrtoint ptr @"?room@@3PAHA" to i64
  %t111 = sub i64 %t109, %t110
  %t112 = sdiv exact i64 %t111, 4
  %t113 = trunc i64 %t112 to i32
  %t114 = add nsw i32 %t104, %t113
  %t115 = load atomic ptr, ptr %v32 seq_cst, align 8
  %t116 = ptrtoint ptr %t115 to i64
  %t117 = ptrtoint ptr @"?room@@3PAHA" to i64
  %t118 = sub i64 %t116, %t117
  %t119 = sdiv exact i64 %t118, 4
  %t120 = trunc i64 %t119 to i32
  %t121 = add nsw i32 %t114, %t120
  store i32 %t121, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store i32 1, ptr %v33, align 4
  %t122 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t122, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 8, i1 false)
  store i32 1, ptr %v34, align 4
  %t123 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 2, ptr %t123, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  store i32 3, ptr %v35, align 4
  %t124 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 4, ptr %t124, align 4
  %t125 = load i32, ptr %v27, align 4
  %t126 = mul nsw i32 %t125, 3
  %t127 = load i64, ptr %v35, align 8
  %t128 = load i64, ptr %v34, align 8
  %t129 = cmpxchg ptr %v33, i64 %t128, i64 %t127 seq_cst seq_cst, align 8
  %t130 = extractvalue { i64, i1 } %t129, 0
  %t131 = extractvalue { i64, i1 } %t129, 1
  br i1 %t131, label %L2, label %L1
L1:
  store i64 %t130, ptr %v34, align 8
  br label %L2
L2:
  %t132 = zext i1 %t131 to i32
  %t133 = add nsw i32 %t126, %t132
  %t134 = getelementptr inbounds i8, ptr %v33, i64 4
  %t135 = load i32, ptr %t134, align 4
  %t136 = add nsw i32 %t133, %t135
  store i32 %t136, ptr %v27, align 4
  %t137 = trunc i32 0 to i8
  store i8 %t137, ptr %v36, align 1
  %t138 = sext i32 0 to i128
  store i128 %t138, ptr %v37, align 16
  %t139 = sext i32 1 to i128
  %t140 = sext i32 126 to i128
  %t141 = shl i128 %t139, %t140
  store i128 %t141, ptr %v38, align 16
  %t142 = zext i1 true to i8
  store i8 %t142, ptr %v39, align 1
  %t143 = load i32, ptr %v27, align 4
  %t144 = mul nsw i32 %t143, 3
  %t145 = zext i32 200 to i128
  %t146 = load atomic volatile i8, ptr %v39 acquire, align 1
  %t147 = trunc i8 %t146 to i1
  %t148 = zext i1 %t147 to i128
  %t149 = sub i128 %t145, %t148
  %t150 = trunc i128 %t149 to i8
  %t151 = sext i8 %t150 to i128
  store i8 %t150, ptr %v36, align 1
  %t152 = icmp ne i128 %t151, %t149
  %t153 = zext i1 %t152 to i32
  %t154 = add nsw i32 %t144, %t153
  %t155 = load i8, ptr %v36, align 1
  %t156 = sext i8 %t155 to i32
  %t157 = add nsw i32 %t154, %t156
  %t158 = load volatile i128, ptr %v38, align 16
  %t159 = load volatile i128, ptr %v38, align 16
  %t160 = call { i128, i1 } @llvm.sadd.with.overflow.i128(i128 %t158, i128 %t159)
  %t161 = extractvalue { i128, i1 } %t160, 0
  store i128 %t161, ptr %v37, align 16
  %t162 = extractvalue { i128, i1 } %t160, 1
  %t163 = zext i1 %t162 to i32
  %t164 = add nsw i32 %t157, %t163
  %t165 = load i128, ptr %v37, align 16
  %t166 = sext i32 0 to i128
  %t167 = icmp slt i128 %t165, %t166
  %t168 = zext i1 %t167 to i32
  %t169 = mul nsw i32 %t168, 2
  %t170 = add nsw i32 %t164, %t169
  store i32 %t170, ptr %v27, align 4
  store i64 5000000000, ptr %v40, align 8
  %t171 = sub nsw i64 0, 3000000000
  store i64 %t171, ptr %v41, align 8
  %t172 = load i32, ptr %v27, align 4
  %t173 = mul nsw i32 %t172, 3
  %t174 = load atomic volatile i64, ptr %v40 acquire, align 8
  %t175 = zext i64 %t174 to i128
  %t176 = load atomic volatile i64, ptr %v41 acquire, align 8
  %t177 = sext i64 %t176 to i128
  %t178 = mul i128 %t175, %t177
  store i128 %t178, ptr %v37, align 16
  %t181 = icmp slt i128 %t178, -170141183460469231731687303715884105728
  %t182 = zext i1 %t181 to i32
  %t183 = add nsw i32 %t173, %t182
  %t184 = load i128, ptr %v37, align 16
  %t185 = sext i32 60 to i128
  %t186 = ashr i128 %t184, %t185
  %t187 = trunc i128 %t186 to i32
  %t188 = add nsw i32 %t183, %t187
  %t189 = load atomic volatile i64, ptr %v40 acquire, align 8
  %t190 = zext i64 %t189 to i128
  %t191 = sext i64 2 to i128
  %t192 = mul i128 %t190, %t191
  %t193 = trunc i128 %t192 to i32
  %t194 = sext i32 %t193 to i128
  store i32 %t193, ptr %v28, align 4
  %t195 = icmp ne i128 %t194, %t192
  %t196 = zext i1 %t195 to i32
  %t197 = add nsw i32 %t188, %t196
  %t198 = load i32, ptr %v28, align 4
  %t199 = srem i32 %t198, 7
  %t200 = add nsw i32 %t197, %t199
  store i32 %t200, ptr %v27, align 4
  %t201 = sext i32 0 to i128
  %t202 = xor i128 %t201, -1
  store i128 %t202, ptr %v42, align 16
  %t203 = load i32, ptr %v27, align 4
  %t204 = mul nsw i32 %t203, 3
  %t205 = load volatile i128, ptr %v42, align 16
  %t206 = zext i32 0 to i128
  %t207 = call { i128, i1 } @llvm.uadd.with.overflow.i128(i128 %t205, i128 %t206)
  %t208 = extractvalue { i128, i1 } %t207, 0
  %t209 = extractvalue { i128, i1 } %t207, 1
  %t210 = trunc i128 %t208 to i8
  %t211 = lshr i128 %t208, 7
  %t212 = icmp ne i128 %t211, 0
  store i8 %t210, ptr %v43, align 1
  %t213 = or i1 %t209, %t212
  %t214 = zext i1 %t213 to i32
  %t215 = add nsw i32 %t204, %t214
  %t216 = load volatile i128, ptr %v42, align 16
  %t217 = zext i32 1 to i128
  %t218 = call { i128, i1 } @llvm.umul.with.overflow.i128(i128 %t216, i128 %t217)
  %t219 = extractvalue { i128, i1 } %t218, 0
  %t220 = extractvalue { i128, i1 } %t218, 1
  %t221 = trunc i128 %t219 to i8
  %t222 = lshr i128 %t219, 7
  %t223 = icmp ne i128 %t222, 0
  store i8 %t221, ptr %v36, align 1
  %t224 = or i1 %t220, %t223
  %t225 = zext i1 %t224 to i32
  %t226 = mul nsw i32 %t225, 2
  %t227 = add nsw i32 %t215, %t226
  %t228 = load i8, ptr %v43, align 1
  %t229 = sext i8 %t228 to i32
  %t230 = add nsw i32 %t227, %t229
  %t231 = load i8, ptr %v36, align 1
  %t232 = sext i8 %t231 to i32
  %t233 = add nsw i32 %t230, %t232
  store i32 %t233, ptr %v27, align 4
  %t234 = load i32, ptr %v27, align 4
  %t235 = and i32 %t234, 16777215
  ret i32 %t235
}

define linkonce_odr dso_local i32 @"?carried@@YAIII@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  store i32 0, ptr %v18, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %t0, i32 %t1)
  %t3 = extractvalue { i32, i1 } %t2, 0
  %t4 = extractvalue { i32, i1 } %t2, 1
  %t5 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %t3, i32 1)
  %t6 = extractvalue { i32, i1 } %t5, 0
  %t7 = extractvalue { i32, i1 } %t5, 1
  %t8 = or i1 %t4, %t7
  %t9 = zext i1 %t8 to i32
  store i32 %t9, ptr %v18, align 4
  store i32 %t6, ptr %v19, align 4
  %t10 = load i32, ptr %v19, align 4
  %t11 = mul i32 %t10, 2
  %t12 = load i32, ptr %v18, align 4
  %t13 = add i32 %t11, %t12
  ret i32 %t13
}

$"?carried@@YAIII@Z" = comdat any

declare i64 @llvm.ctpop.i64(i64)

declare i8 @llvm.ctlz.i8(i8, i1)

declare i16 @llvm.cttz.i16(i16, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i8 @llvm.fshl.i8(i8, i8, i8)

declare { i128, i1 } @llvm.sadd.with.overflow.i128(i128, i128)

declare { i128, i1 } @llvm.uadd.with.overflow.i128(i128, i128)

declare { i128, i1 } @llvm.umul.with.overflow.i128(i128, i128)

declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

