target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0, i64 %a1, double %a2, float %a3, ptr %a4, ptr %a5, i8 %a6) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [8 x i8], align 8
  %m18 = alloca [8 x i8], align 8
  %v108 = alloca i32, align 4
  %v109 = alloca i64, align 8
  %v110 = alloca double, align 8
  %v111 = alloca float, align 4
  %v112 = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  %v114 = alloca i8, align 1
  %v116 = alloca i128, align 16
  %v117 = alloca <4 x float>, align 16
  %v118 = alloca [128 x i8], align 64
  %v119 = alloca i32, align 4
  %v120 = alloca i8, align 1
  %v121 = alloca i16, align 2
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v108, align 4
  store i64 %a1, ptr %v109, align 8
  store double %a2, ptr %v110, align 8
  store float %a3, ptr %v111, align 4
  store ptr %a4, ptr %v112, align 8
  store ptr %a5, ptr %v113, align 8
  store i8 %a6, ptr %v114, align 1
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m0, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  %t0 = call ptr @"??0Pod@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a4)
  store ptr %m1, ptr %v112, align 8
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  %t6 = load i64, ptr %v109, align 8
  %t7 = sext i64 %t6 to i128
  %t8 = sext i32 70 to i128
  %t9 = shl i128 %t7, %t8
  %t10 = load i32, ptr %v108, align 4
  %t11 = sext i32 %t10 to i128
  %t12 = add nsw i128 %t9, %t11
  store i128 %t12, ptr %v116, align 16
  store <4 x float> zeroinitializer, ptr %v117, align 1
  store float 0x3FF0000000000000, ptr %v117, align 4
  %t13 = getelementptr inbounds i8, ptr %v117, i64 4
  store float 0x4000000000000000, ptr %t13, align 4
  %t14 = load float, ptr %v111, align 4
  %t15 = getelementptr inbounds i8, ptr %v117, i64 8
  store float %t14, ptr %t15, align 4
  %t16 = load i32, ptr %v108, align 4
  %t17 = sitofp i32 %t16 to float
  %t18 = getelementptr inbounds i8, ptr %v117, i64 12
  store float %t17, ptr %t18, align 4
  store i32 0, ptr %v119, align 4
  br label %L9
L9:
  %t19 = load i32, ptr %v119, align 4
  %t20 = icmp slt i32 %t19, 20
  br i1 %t20, label %L10, label %L12
L10:
  %t21 = load i32, ptr %v119, align 4
  %t22 = load i32, ptr %v108, align 4
  %t23 = mul nsw i32 %t21, %t22
  %t24 = load i32, ptr %v119, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %v118, i64 %t26
  store i32 %t23, ptr %t27, align 4
  br label %L11
L11:
  %t28 = load i32, ptr %v119, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %v119, align 4
  br label %L9
L12:
  %t30 = load i32, ptr %v108, align 4
  %t31 = srem i32 %t30, 2
  %t32 = icmp eq i32 %t31, 0
  %t33 = zext i1 %t32 to i8
  store i8 %t33, ptr %v120, align 1
  %t34 = load i32, ptr %v108, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = trunc i32 %t35 to i16
  store i16 %t36, ptr %v121, align 2
  store i32 0, ptr %v122, align 4
  br label %L13
L13:
  %t37 = load i32, ptr %v122, align 4
  %t38 = load i32, ptr %v108, align 4
  %t39 = icmp slt i32 %t37, %t38
  br i1 %t39, label %L14, label %L16
L14:
  %t40 = load i32, ptr %v122, align 4
  %t41 = load i64, ptr %v109, align 8
  %t42 = trunc i64 %t41 to i32
  %t43 = add nsw i32 %t40, %t42
  %t44 = load i32, ptr %v122, align 4
  %t45 = srem i32 %t44, 20
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v118, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t43, %t49
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m5, i32 %t50)
  %t51 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t51, label %L18, label %L17
L17:
  %t52 = call token @llvm.coro.save(ptr null)
  %t53 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t53, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t54 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t54)
  %t55 = call i8 @llvm.coro.suspend(token %t52, i1 false)
  switch i8 %t55, label %L3 [
    i8 0, label %L18
    i8 1, label %L19
  ]
L19:
  br label %L2
L18:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  %t56 = load i32, ptr %v122, align 4
  %t57 = load i128, ptr %v116, align 16
  %t58 = sext i32 %t56 to i128
  %t59 = add nsw i128 %t57, %t58
  store i128 %t59, ptr %v116, align 16
  %t60 = load <4 x float>, ptr %v117, align 1
  %t61 = load <4 x float>, ptr %v117, align 1
  %t62 = fadd <4 x float> %t61, %t60
  store <4 x float> %t62, ptr %v117, align 1
  %t63 = load i32, ptr %v122, align 4
  %t64 = load i32, ptr %v122, align 4
  %t65 = srem i32 %t64, 20
  %t66 = sext i32 %t65 to i64
  %t67 = mul i64 %t66, 4
  %t68 = getelementptr inbounds i8, ptr %v118, i64 %t67
  %t69 = load i32, ptr %t68, align 4
  %t70 = add nsw i32 %t69, %t63
  store i32 %t70, ptr %t68, align 4
  %t71 = load double, ptr %v110, align 8
  %t72 = fmul double %t71, 0x3FF8000000000000
  store double %t72, ptr %v110, align 8
  %t73 = load float, ptr %v111, align 4
  %t74 = fadd float %t73, 0x3FD0000000000000
  store float %t74, ptr %v111, align 4
  %t75 = load i16, ptr %v121, align 2
  %t76 = sext i16 %t75 to i32
  %t77 = xor i32 %t76, 5
  %t78 = trunc i32 %t77 to i16
  store i16 %t78, ptr %v121, align 2
  %t79 = load i8, ptr %v114, align 1
  %t80 = add i8 %t79, 1
  store i8 %t80, ptr %v114, align 1
  %t81 = load ptr, ptr %v113, align 8
  %t82 = getelementptr inbounds i8, ptr %t81, i64 8
  %t83 = load double, ptr %t82, align 8
  %t84 = load ptr, ptr %v112, align 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 8
  %t86 = load double, ptr %t85, align 8
  %t87 = fadd double %t86, %t83
  store double %t87, ptr %t85, align 8
  %t88 = load ptr, ptr %v112, align 8
  %t89 = getelementptr inbounds i8, ptr %t88, i64 16
  %t90 = load i32, ptr %v122, align 4
  %t91 = srem i32 %t90, 13
  %t92 = sext i32 %t91 to i64
  %t93 = getelementptr inbounds i8, ptr %t89, i64 %t92
  %t94 = load i8, ptr %t93, align 1
  %t95 = add i8 %t94, 1
  store i8 %t95, ptr %t93, align 1
  %t96 = sext i32 2 to i64
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %v117, i64 %t97
  %t99 = load float, ptr %t98, align 4
  %t100 = fptosi float %t99 to i32
  %t101 = load i128, ptr %v116, align 16
  %t102 = sext i32 70 to i128
  %t103 = ashr i128 %t101, %t102
  %t104 = trunc i128 %t103 to i32
  %t105 = add nsw i32 %t100, %t104
  %t106 = load i128, ptr %v116, align 16
  %t107 = trunc i128 %t106 to i32
  %t108 = add nsw i32 %t105, %t107
  %t109 = load i8, ptr %v120, align 1
  %t110 = trunc i8 %t109 to i1
  br i1 %t110, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t111 = phi i32 [ 1, %L20 ], [ 2, %L21 ]
  %t112 = add nsw i32 %t108, %t111
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m8, i32 %t112)
  %t113 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t113, label %L24, label %L23
L23:
  %t114 = call token @llvm.coro.save(ptr null)
  %t115 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t115, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t116 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t116)
  %t117 = call i8 @llvm.coro.suspend(token %t114, i1 false)
  switch i8 %t117, label %L3 [
    i8 0, label %L24
    i8 1, label %L25
  ]
L25:
  br label %L2
L24:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L15
L15:
  %t118 = load i32, ptr %v122, align 4
  %t119 = add nsw i32 %t118, 1
  store i32 %t119, ptr %v122, align 4
  br label %L13
L16:
  %t120 = load i128, ptr %v116, align 16
  %t121 = trunc i128 %t120 to i64
  call void @"?note@@YAX_K@Z"(i64 %t121)
  %t122 = load i128, ptr %v116, align 16
  %t123 = sext i32 64 to i128
  %t124 = ashr i128 %t122, %t123
  %t125 = trunc i128 %t124 to i64
  call void @"?note@@YAX_K@Z"(i64 %t125)
  %t126 = load double, ptr %v110, align 8
  %t127 = sitofp i32 1000 to double
  %t128 = fmul double %t126, %t127
  %t129 = fptoui double %t128 to i64
  call void @"?note@@YAX_K@Z"(i64 %t129)
  %t130 = load float, ptr %v111, align 4
  %t131 = sitofp i32 100 to float
  %t132 = fmul float %t130, %t131
  %t133 = fptoui float %t132 to i64
  call void @"?note@@YAX_K@Z"(i64 %t133)
  %t134 = load i16, ptr %v121, align 2
  %t135 = sext i16 %t134 to i64
  call void @"?note@@YAX_K@Z"(i64 %t135)
  %t136 = load i8, ptr %v114, align 1
  %t137 = zext i8 %t136 to i64
  call void @"?note@@YAX_K@Z"(i64 %t137)
  %t138 = load ptr, ptr %v112, align 8
  %t139 = getelementptr inbounds i8, ptr %t138, i64 8
  %t140 = load double, ptr %t139, align 8
  %t141 = sitofp i32 10 to double
  %t142 = fmul double %t140, %t141
  %t143 = fptoui double %t142 to i64
  call void @"?note@@YAX_K@Z"(i64 %t143)
  %t144 = load ptr, ptr %v112, align 8
  %t145 = getelementptr inbounds i8, ptr %t144, i64 16
  %t146 = sext i32 0 to i64
  %t147 = getelementptr inbounds i8, ptr %t145, i64 %t146
  %t148 = load i8, ptr %t147, align 1
  %t149 = sext i8 %t148 to i64
  call void @"?note@@YAX_K@Z"(i64 %t149)
  %t150 = load ptr, ptr %v112, align 8
  %t151 = load i32, ptr %t150, align 4
  %t152 = sext i32 %t151 to i64
  call void @"?note@@YAX_K@Z"(i64 %t152)
  store ptr %v118, ptr %m11, align 8
  %t153 = getelementptr inbounds i8, ptr %v118, i64 80
  store ptr %t153, ptr %m12, align 8
  br label %L26
L26:
  %t154 = load ptr, ptr %m11, align 8
  %t155 = load ptr, ptr %m12, align 8
  %t156 = icmp ne ptr %t154, %t155
  br i1 %t156, label %L27, label %L29
L27:
  %t157 = load ptr, ptr %m11, align 8
  %t158 = load i32, ptr %t157, align 4
  store i32 %t158, ptr %v123, align 4
  %t159 = load i32, ptr %v123, align 4
  %t160 = sext i32 %t159 to i64
  call void @"?note@@YAX_K@Z"(i64 %t160)
  br label %L28
L28:
  %t161 = load ptr, ptr %m11, align 8
  %t162 = getelementptr inbounds i8, ptr %t161, i64 4
  store ptr %t162, ptr %m11, align 8
  br label %L26
L29:
  %t163 = sext i32 0 to i64
  %t164 = mul i64 %t163, 4
  %t165 = getelementptr inbounds i8, ptr %v117, i64 %t164
  %t166 = load float, ptr %t165, align 4
  %t167 = fptosi float %t166 to i32
  %t168 = sext i32 3 to i64
  %t169 = mul i64 %t168, 4
  %t170 = getelementptr inbounds i8, ptr %v117, i64 %t169
  %t171 = load float, ptr %t170, align 4
  %t172 = fptosi float %t171 to i32
  %t173 = mul nsw i32 %t167, %t172
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m13, i32 %t173)
  %t174 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m13)
  br i1 %t174, label %L31, label %L30
L30:
  %t175 = call token @llvm.coro.save(ptr null)
  %t176 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t176, ptr %m14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m14, i64 8, i1 false)
  %t177 = load i64, ptr %m15, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m13, i64 %t177)
  %t178 = call i8 @llvm.coro.suspend(token %t175, i1 false)
  switch i8 %t178, label %L3 [
    i8 0, label %L31
    i8 1, label %L32
  ]
L32:
  br label %L2
L31:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m13)
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m16)
  %t179 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m16)
  br i1 %t179, label %L34, label %L33
L33:
  %t180 = call token @llvm.coro.save(ptr null)
  %t181 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t181, ptr %m17, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m17, i64 8, i1 false)
  %t182 = load i64, ptr %m18, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m16, i64 %t182)
  %t183 = call i8 @llvm.coro.suspend(token %t180, i1 true)
  switch i8 %t183, label %L3 [
    i8 0, label %L34
    i8 1, label %L35
  ]
L35:
  br label %L2
L34:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m16)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L36, label %L37
L36:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L37
L37:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %v125 = alloca [32 x i8], align 8
  %v126 = alloca [32 x i8], align 8
  %v127 = alloca [8 x i8], align 8
  %v128 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v125, i8 0, i64 32, i1 false)
  store i32 5, ptr %v125, align 4
  %t0 = getelementptr inbounds i8, ptr %v125, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v125, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 13, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v126, i8 0, i64 32, i1 false)
  store i32 6, ptr %v126, align 4
  %t2 = getelementptr inbounds i8, ptr %v126, i64 8
  store double 0x3FE0000000000000, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v126, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t3, i8 0, i64 13, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 @.str.1, i64 2, i1 false)
  %t4 = trunc i32 250 to i8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v125, i64 32, i1 false)
  %t5 = sext i32 1234567 to i64
  call void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z"(ptr sret([8 x i8]) align 8 %v127, i32 7, i64 %t5, double 0x3FF4000000000000, float 0x400C000000000000, ptr %m0, ptr %v126, i8 %t4)
  store i32 9, ptr %v125, align 4
  %t6 = getelementptr inbounds i8, ptr %v125, i64 8
  %t7 = sitofp i32 0 to double
  store double %t7, ptr %t6, align 8
  br label %L1
L1:
  %t8 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v127)
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v127)
  %t10 = sext i32 %t9 to i64
  call void @"?note@@YAX_K@Z"(i64 %t10)
  br label %L1
L3:
  call void @"??1Gen@@QEAA@XZ"(ptr %v127)
  %t11 = trunc i32 1 to i8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v125, i64 32, i1 false)
  %t12 = sext i32 77 to i64
  call void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z"(ptr sret([8 x i8]) align 8 %v128, i32 4, i64 %t12, double 0x3FF4000000000000, float 0x400C000000000000, ptr %m1, ptr %v126, i8 %t11)
  %t13 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v128)
  %t14 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v128)
  %t15 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v128)
  %t16 = sext i32 %t15 to i64
  call void @"?note@@YAX_K@Z"(i64 %t16)
  call void @"??1Gen@@QEAA@XZ"(ptr %v128)
  %t17 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0Pod@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 32, i1 false)
  ret ptr %this
}

$"??0Pod@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0Gen@@QEAA@U?$coroutine_handle@Upromise_type@Gen@@@std@@@Z"(ptr %ret, i64 %t2)
  ret void
}

$"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@suspend_always@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v24, align 8
  store ptr null, ptr %v30, align 8
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v30, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v51, align 8
  ret void
}

$"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@suspend_always@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?note@@YAX_K@Z"(i64 %a0) comdat {
L0:
  %v62 = alloca i64, align 8
  store i64 %a0, ptr %v62, align 8
  %t0 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t1 = load i64, ptr %v62, align 8
  %t2 = xor i64 %t0, %t1
  %t3 = mul i64 %t2, 1099511628211
  store i64 %t3, ptr @"?trace_hash@@3_KA", align 8
  %t4 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t5 = sext i32 29 to i64
  %t6 = lshr i64 %t4, %t5
  %t7 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t8 = xor i64 %t7, %t6
  store i64 %t8, ptr @"?trace_hash@@3_KA", align 8
  ret void
}

$"?note@@YAX_K@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@Gen@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"?next@Gen@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Gen@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@Gen@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Gen@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Gen@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?finish@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  call void @"?note@@YAX_K@Z"(i64 %t1)
  %t2 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t3 = sext i32 1073741823 to i64
  %t4 = and i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"?finish@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Gen@@QEAA@U?$coroutine_handle@Upromise_type@Gen@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v89, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Gen@@QEAA@U?$coroutine_handle@Upromise_type@Gen@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [12 x i8] c"hello world\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

