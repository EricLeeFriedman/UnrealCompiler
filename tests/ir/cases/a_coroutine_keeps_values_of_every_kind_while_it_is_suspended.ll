target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define private void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__4"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define dso_local void @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0, i64 %a1, double %a2, float %a3, ptr %a4, ptr %a5, i8 %a6) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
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
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  %t4 = load i64, ptr %v109, align 8
  %t5 = sext i64 %t4 to i128
  %t6 = sext i32 70 to i128
  %t7 = shl i128 %t5, %t6
  %t8 = load i32, ptr %v108, align 4
  %t9 = sext i32 %t8 to i128
  %t10 = add nsw i128 %t7, %t9
  store i128 %t10, ptr %v116, align 16
  store <4 x float> zeroinitializer, ptr %v117, align 1
  store float 0x3FF0000000000000, ptr %v117, align 4
  %t11 = getelementptr inbounds i8, ptr %v117, i64 4
  store float 0x4000000000000000, ptr %t11, align 4
  %t12 = load float, ptr %v111, align 4
  %t13 = getelementptr inbounds i8, ptr %v117, i64 8
  store float %t12, ptr %t13, align 4
  %t14 = load i32, ptr %v108, align 4
  %t15 = sitofp i32 %t14 to float
  %t16 = getelementptr inbounds i8, ptr %v117, i64 12
  store float %t15, ptr %t16, align 4
  store i32 0, ptr %v119, align 4
  br label %L9
L9:
  %t17 = load i32, ptr %v119, align 4
  %t18 = icmp slt i32 %t17, 20
  br i1 %t18, label %L10, label %L12
L10:
  %t19 = load i32, ptr %v119, align 4
  %t20 = load i32, ptr %v108, align 4
  %t21 = mul nsw i32 %t19, %t20
  %t22 = load i32, ptr %v119, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v118, i64 %t24
  store i32 %t21, ptr %t25, align 4
  br label %L11
L11:
  %t26 = load i32, ptr %v119, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v119, align 4
  br label %L9
L12:
  %t28 = load i32, ptr %v108, align 4
  %t29 = srem i32 %t28, 2
  %t30 = icmp eq i32 %t29, 0
  %t31 = zext i1 %t30 to i8
  store i8 %t31, ptr %v120, align 1
  %t32 = load i32, ptr %v108, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = trunc i32 %t33 to i16
  store i16 %t34, ptr %v121, align 2
  store i32 0, ptr %v122, align 4
  br label %L13
L13:
  %t35 = load i32, ptr %v122, align 4
  %t36 = load i32, ptr %v108, align 4
  %t37 = icmp slt i32 %t35, %t36
  br i1 %t37, label %L14, label %L16
L14:
  %t38 = load i32, ptr %v122, align 4
  %t39 = load i64, ptr %v109, align 8
  %t40 = trunc i64 %t39 to i32
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr %v122, align 4
  %t43 = srem i32 %t42, 20
  %t44 = sext i32 %t43 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %v118, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t41, %t47
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m3, i32 %t48)
  %t49 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t49, label %L18, label %L17
L17:
  %t50 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__1") nounwind
  %t51 = call i8 @llvm.coro.suspend(token %t50, i1 false)
  switch i8 %t51, label %L3 [
    i8 0, label %L18
    i8 1, label %L19
  ]
L19:
  br label %L2
L18:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t52 = load i32, ptr %v122, align 4
  %t53 = load i128, ptr %v116, align 16
  %t54 = sext i32 %t52 to i128
  %t55 = add nsw i128 %t53, %t54
  store i128 %t55, ptr %v116, align 16
  %t56 = load <4 x float>, ptr %v117, align 1
  %t57 = load <4 x float>, ptr %v117, align 1
  %t58 = fadd <4 x float> %t57, %t56
  store <4 x float> %t58, ptr %v117, align 1
  %t59 = load i32, ptr %v122, align 4
  %t60 = load i32, ptr %v122, align 4
  %t61 = srem i32 %t60, 20
  %t62 = sext i32 %t61 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v118, i64 %t63
  %t65 = load i32, ptr %t64, align 4
  %t66 = add nsw i32 %t65, %t59
  store i32 %t66, ptr %t64, align 4
  %t67 = load double, ptr %v110, align 8
  %t68 = fmul double %t67, 0x3FF8000000000000
  store double %t68, ptr %v110, align 8
  %t69 = load float, ptr %v111, align 4
  %t70 = fadd float %t69, 0x3FD0000000000000
  store float %t70, ptr %v111, align 4
  %t71 = load i16, ptr %v121, align 2
  %t72 = sext i16 %t71 to i32
  %t73 = xor i32 %t72, 5
  %t74 = trunc i32 %t73 to i16
  store i16 %t74, ptr %v121, align 2
  %t75 = load i8, ptr %v114, align 1
  %t76 = add i8 %t75, 1
  store i8 %t76, ptr %v114, align 1
  %t77 = load ptr, ptr %v113, align 8
  %t78 = getelementptr inbounds i8, ptr %t77, i64 8
  %t79 = load double, ptr %t78, align 8
  %t80 = load ptr, ptr %v112, align 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 8
  %t82 = load double, ptr %t81, align 8
  %t83 = fadd double %t82, %t79
  store double %t83, ptr %t81, align 8
  %t84 = load ptr, ptr %v112, align 8
  %t85 = getelementptr inbounds i8, ptr %t84, i64 16
  %t86 = load i32, ptr %v122, align 4
  %t87 = srem i32 %t86, 13
  %t88 = sext i32 %t87 to i64
  %t89 = getelementptr inbounds i8, ptr %t85, i64 %t88
  %t90 = load i8, ptr %t89, align 1
  %t91 = add i8 %t90, 1
  store i8 %t91, ptr %t89, align 1
  %t92 = sext i32 2 to i64
  %t93 = mul i64 %t92, 4
  %t94 = getelementptr inbounds i8, ptr %v117, i64 %t93
  %t95 = load float, ptr %t94, align 4
  %t96 = fptosi float %t95 to i32
  %t97 = load i128, ptr %v116, align 16
  %t98 = sext i32 70 to i128
  %t99 = ashr i128 %t97, %t98
  %t100 = trunc i128 %t99 to i32
  %t101 = add nsw i32 %t96, %t100
  %t102 = load i128, ptr %v116, align 16
  %t103 = trunc i128 %t102 to i32
  %t104 = add nsw i32 %t101, %t103
  %t105 = load i8, ptr %v120, align 1
  %t106 = trunc i8 %t105 to i1
  br i1 %t106, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t107 = phi i32 [ 1, %L20 ], [ 2, %L21 ]
  %t108 = add nsw i32 %t104, %t107
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m4, i32 %t108)
  %t109 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t109, label %L24, label %L23
L23:
  %t110 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__2") nounwind
  %t111 = call i8 @llvm.coro.suspend(token %t110, i1 false)
  switch i8 %t111, label %L3 [
    i8 0, label %L24
    i8 1, label %L25
  ]
L25:
  br label %L2
L24:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L15
L15:
  %t112 = load i32, ptr %v122, align 4
  %t113 = add nsw i32 %t112, 1
  store i32 %t113, ptr %v122, align 4
  br label %L13
L16:
  %t114 = load i128, ptr %v116, align 16
  %t115 = trunc i128 %t114 to i64
  call void @"?note@@YAX_K@Z"(i64 %t115)
  %t116 = load i128, ptr %v116, align 16
  %t117 = sext i32 64 to i128
  %t118 = ashr i128 %t116, %t117
  %t119 = trunc i128 %t118 to i64
  call void @"?note@@YAX_K@Z"(i64 %t119)
  %t120 = load double, ptr %v110, align 8
  %t121 = sitofp i32 1000 to double
  %t122 = fmul double %t120, %t121
  %t123 = fptoui double %t122 to i64
  call void @"?note@@YAX_K@Z"(i64 %t123)
  %t124 = load float, ptr %v111, align 4
  %t125 = sitofp i32 100 to float
  %t126 = fmul float %t124, %t125
  %t127 = fptoui float %t126 to i64
  call void @"?note@@YAX_K@Z"(i64 %t127)
  %t128 = load i16, ptr %v121, align 2
  %t129 = sext i16 %t128 to i64
  call void @"?note@@YAX_K@Z"(i64 %t129)
  %t130 = load i8, ptr %v114, align 1
  %t131 = zext i8 %t130 to i64
  call void @"?note@@YAX_K@Z"(i64 %t131)
  %t132 = load ptr, ptr %v112, align 8
  %t133 = getelementptr inbounds i8, ptr %t132, i64 8
  %t134 = load double, ptr %t133, align 8
  %t135 = sitofp i32 10 to double
  %t136 = fmul double %t134, %t135
  %t137 = fptoui double %t136 to i64
  call void @"?note@@YAX_K@Z"(i64 %t137)
  %t138 = load ptr, ptr %v112, align 8
  %t139 = getelementptr inbounds i8, ptr %t138, i64 16
  %t140 = sext i32 0 to i64
  %t141 = getelementptr inbounds i8, ptr %t139, i64 %t140
  %t142 = load i8, ptr %t141, align 1
  %t143 = sext i8 %t142 to i64
  call void @"?note@@YAX_K@Z"(i64 %t143)
  %t144 = load ptr, ptr %v112, align 8
  %t145 = load i32, ptr %t144, align 4
  %t146 = sext i32 %t145 to i64
  call void @"?note@@YAX_K@Z"(i64 %t146)
  store ptr %v118, ptr %m5, align 8
  %t147 = getelementptr inbounds i8, ptr %v118, i64 80
  store ptr %t147, ptr %m6, align 8
  br label %L26
L26:
  %t148 = load ptr, ptr %m5, align 8
  %t149 = load ptr, ptr %m6, align 8
  %t150 = icmp ne ptr %t148, %t149
  br i1 %t150, label %L27, label %L29
L27:
  %t151 = load ptr, ptr %m5, align 8
  %t152 = load i32, ptr %t151, align 4
  store i32 %t152, ptr %v123, align 4
  %t153 = load i32, ptr %v123, align 4
  %t154 = sext i32 %t153 to i64
  call void @"?note@@YAX_K@Z"(i64 %t154)
  br label %L28
L28:
  %t155 = load ptr, ptr %m5, align 8
  %t156 = getelementptr inbounds i8, ptr %t155, i64 4
  store ptr %t156, ptr %m5, align 8
  br label %L26
L29:
  %t157 = sext i32 0 to i64
  %t158 = mul i64 %t157, 4
  %t159 = getelementptr inbounds i8, ptr %v117, i64 %t158
  %t160 = load float, ptr %t159, align 4
  %t161 = fptosi float %t160 to i32
  %t162 = sext i32 3 to i64
  %t163 = mul i64 %t162, 4
  %t164 = getelementptr inbounds i8, ptr %v117, i64 %t163
  %t165 = load float, ptr %t164, align 4
  %t166 = fptosi float %t165 to i32
  %t167 = mul nsw i32 %t161, %t166
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m7, i32 %t167)
  %t168 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t168, label %L31, label %L30
L30:
  %t169 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m7, ptr %coro.frame, ptr @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__3") nounwind
  %t170 = call i8 @llvm.coro.suspend(token %t169, i1 false)
  switch i8 %t170, label %L3 [
    i8 0, label %L31
    i8 1, label %L32
  ]
L32:
  br label %L2
L31:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t171 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t171, label %L34, label %L33
L33:
  %t172 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m8, ptr %coro.frame, ptr @"?mix@@YA?AUGen@@H_JNMUPod@@AEBU2@E@Z.__await_suspend_wrapper__4") nounwind
  %t173 = call i8 @llvm.coro.suspend(token %t172, i1 true)
  switch i8 %t173, label %L3 [
    i8 0, label %L34
    i8 1, label %L35
  ]
L35:
  br label %L2
L34:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  %t174 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t175 = icmp ne ptr %t174, null
  br i1 %t175, label %L36, label %L37
L36:
  %t176 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t174, i64 %t176)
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

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.resume(ptr)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [12 x i8] c"hello world\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

