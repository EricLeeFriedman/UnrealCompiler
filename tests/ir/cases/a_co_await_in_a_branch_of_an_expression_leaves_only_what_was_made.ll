target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?run1@@YAXAEAUTask@@@Z"(ptr %a0) {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v95, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v95, align 8
  %t4 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %t3)
  %t5 = xor i1 %t4, true
  br label %L5
L5:
  %t6 = phi i1 [ false, %L1 ], [ %t5, %L4 ]
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %v95, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %t7)
  br label %L1
L3:
  ret void
}

define dso_local i32 @"?two@@YAHAEBUG@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  store ptr %a1, ptr %v98, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v98, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__4"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local void @"?f@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [1 x i8], align 1
  store i8 0, ptr %m11, align 1
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  store i8 0, ptr %m13, align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [1 x i8], align 1
  store i8 0, ptr %m15, align 1
  %m16 = alloca [1 x i8], align 1
  %v100 = alloca i32, align 4
  %v102 = alloca [4 x i8], align 4
  %v103 = alloca i8, align 1
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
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
  %t0 = call ptr @"??0promise_type@Task@@QEAA@XZ"(ptr %m0)
  call void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m1, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m1)
  %t4 = call ptr @"??0G@@QEAA@H@Z"(ptr %v102, i32 1)
  %t5 = load i32, ptr %v100, align 4
  %t6 = icmp ne i32 %t5, 3
  br i1 %t6, label %L9, label %L10
L9:
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t7 = call ptr @"??0G@@QEAA@H@Z"(ptr %m2, i32 5)
  %t8 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 0, ptr %t8, align 4
  store i8 1, ptr %m3, align 1
  %t9 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %m2)
  br i1 %t9, label %L12, label %L11
L11:
  %t10 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__1")
  %t11 = call i8 @llvm.coro.suspend(token %t10, i1 false)
  switch i8 %t11, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  %t12 = load i8, ptr %m3, align 1
  %t13 = icmp ne i8 %t12, 0
  br i1 %t13, label %L14, label %L15
L14:
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L15
L15:
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  br label %L2
L12:
  call void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %m2, ptr sret([4 x i8]) align 4 %m4)
  store i8 1, ptr %m5, align 1
  %t14 = load i32, ptr %m4, align 4
  %t15 = icmp sgt i32 %t14, 0
  br label %L10
L10:
  %t16 = phi i1 [ false, %L7 ], [ %t15, %L12 ]
  %t17 = zext i1 %t16 to i8
  store i8 %t17, ptr %v103, align 1
  %t18 = load i8, ptr %m5, align 1
  %t19 = icmp ne i8 %t18, 0
  br i1 %t19, label %L16, label %L17
L16:
  call void @"??1G@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m5, align 1
  br label %L17
L17:
  %t20 = load i8, ptr %m3, align 1
  %t21 = icmp ne i8 %t20, 0
  br i1 %t21, label %L18, label %L19
L18:
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L19
L19:
  %t22 = load i32, ptr %v100, align 4
  %t23 = icmp ne i32 %t22, 0
  br i1 %t23, label %L20, label %L21
L20:
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  %t24 = call ptr @"??0G@@QEAA@H@Z"(ptr %m6, i32 7)
  %t25 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 0, ptr %t25, align 4
  store i8 1, ptr %m7, align 1
  %t26 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %m6)
  br i1 %t26, label %L24, label %L23
L23:
  %t27 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__2")
  %t28 = call i8 @llvm.coro.suspend(token %t27, i1 false)
  switch i8 %t28, label %L3 [
    i8 0, label %L24
    i8 1, label %L25
  ]
L25:
  %t29 = load i8, ptr %m7, align 1
  %t30 = icmp ne i8 %t29, 0
  br i1 %t30, label %L26, label %L27
L26:
  call void @"??1G@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m7, align 1
  br label %L27
L27:
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  br label %L2
L24:
  call void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %m6, ptr sret([4 x i8]) align 4 %m8)
  store i8 1, ptr %m9, align 1
  %t31 = call ptr @"??0G@@QEAA@H@Z"(ptr %m10, i32 6)
  store i8 1, ptr %m11, align 1
  %t32 = call i32 @"?two@@YAHAEBUG@@0@Z"(ptr %m10, ptr %m8)
  br label %L22
L21:
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 8, i1 false)
  %t33 = call ptr @"??0G@@QEAA@H@Z"(ptr %m12, i32 8)
  %t34 = getelementptr inbounds i8, ptr %m12, i64 4
  store i32 0, ptr %t34, align 4
  store i8 1, ptr %m13, align 1
  %t35 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %m12)
  br i1 %t35, label %L29, label %L28
L28:
  %t36 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m12, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__3")
  %t37 = call i8 @llvm.coro.suspend(token %t36, i1 false)
  switch i8 %t37, label %L3 [
    i8 0, label %L29
    i8 1, label %L30
  ]
L30:
  %t38 = load i8, ptr %m13, align 1
  %t39 = icmp ne i8 %t38, 0
  br i1 %t39, label %L31, label %L32
L31:
  call void @"??1G@@QEAA@XZ"(ptr %m12)
  store i8 0, ptr %m13, align 1
  br label %L32
L32:
  %t40 = load i8, ptr %m11, align 1
  %t41 = icmp ne i8 %t40, 0
  br i1 %t41, label %L33, label %L34
L33:
  call void @"??1G@@QEAA@XZ"(ptr %m10)
  store i8 0, ptr %m11, align 1
  br label %L34
L34:
  %t42 = load i8, ptr %m9, align 1
  %t43 = icmp ne i8 %t42, 0
  br i1 %t43, label %L35, label %L36
L35:
  call void @"??1G@@QEAA@XZ"(ptr %m8)
  store i8 0, ptr %m9, align 1
  br label %L36
L36:
  %t44 = load i8, ptr %m7, align 1
  %t45 = icmp ne i8 %t44, 0
  br i1 %t45, label %L37, label %L38
L37:
  call void @"??1G@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m7, align 1
  br label %L38
L38:
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  br label %L2
L29:
  call void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %m12, ptr sret([4 x i8]) align 4 %m14)
  store i8 1, ptr %m15, align 1
  %t46 = load i32, ptr %m14, align 4
  br label %L22
L22:
  %t47 = phi i32 [ %t32, %L24 ], [ %t46, %L29 ]
  store i32 %t47, ptr %v104, align 4
  %t48 = load i8, ptr %m15, align 1
  %t49 = icmp ne i8 %t48, 0
  br i1 %t49, label %L39, label %L40
L39:
  call void @"??1G@@QEAA@XZ"(ptr %m14)
  store i8 0, ptr %m15, align 1
  br label %L40
L40:
  %t50 = load i8, ptr %m13, align 1
  %t51 = icmp ne i8 %t50, 0
  br i1 %t51, label %L41, label %L42
L41:
  call void @"??1G@@QEAA@XZ"(ptr %m12)
  store i8 0, ptr %m13, align 1
  br label %L42
L42:
  %t52 = load i8, ptr %m11, align 1
  %t53 = icmp ne i8 %t52, 0
  br i1 %t53, label %L43, label %L44
L43:
  call void @"??1G@@QEAA@XZ"(ptr %m10)
  store i8 0, ptr %m11, align 1
  br label %L44
L44:
  %t54 = load i8, ptr %m9, align 1
  %t55 = icmp ne i8 %t54, 0
  br i1 %t55, label %L45, label %L46
L45:
  call void @"??1G@@QEAA@XZ"(ptr %m8)
  store i8 0, ptr %m9, align 1
  br label %L46
L46:
  %t56 = load i8, ptr %m7, align 1
  %t57 = icmp ne i8 %t56, 0
  br i1 %t57, label %L47, label %L48
L47:
  call void @"??1G@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m7, align 1
  br label %L48
L48:
  %t58 = load i8, ptr %v103, align 1
  %t59 = trunc i8 %t58 to i1
  %t60 = load i32, ptr %v104, align 4
  %t61 = zext i1 %t59 to i32
  %t62 = add nsw i32 %t61, %t60
  call void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %m0, i32 %t62)
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m16)
  %t63 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m16)
  br i1 %t63, label %L50, label %L49
L49:
  %t64 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m16, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__4") nounwind
  %t65 = call i8 @llvm.coro.suspend(token %t64, i1 true)
  switch i8 %t65, label %L3 [
    i8 0, label %L50
    i8 1, label %L51
  ]
L51:
  br label %L2
L50:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m16)
  br label %L2
L2:
  call void @"??1promise_type@Task@@QEAA@XZ"(ptr %m0)
  %t66 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t67 = icmp ne ptr %t66, null
  br i1 %t67, label %L52, label %L53
L52:
  %t68 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t66, i64 %t68)
  br label %L53
L53:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v106 = alloca i32, align 4
  %v107 = alloca i32, align 4
  %v108 = alloca [8 x i8], align 8
  %v109 = alloca i32, align 4
  store i32 0, ptr %v106, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v106, align 4
  %t1 = icmp sle i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr %v107, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v107, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L6, label %L8
L6:
  %t4 = load i32, ptr %v106, align 4
  call void @"?f@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %v108, i32 %t4)
  store i32 0, ptr %v109, align 4
  br label %L9
L9:
  %t5 = load i32, ptr %v109, align 4
  %t6 = load i32, ptr %v107, align 4
  %t7 = icmp slt i32 %t5, %t6
  br i1 %t7, label %L13, label %L14
L13:
  %t8 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %v108)
  %t9 = xor i1 %t8, true
  br label %L14
L14:
  %t10 = phi i1 [ false, %L9 ], [ %t9, %L13 ]
  br i1 %t10, label %L10, label %L12
L10:
  call void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %v108)
  br label %L11
L11:
  %t11 = load i32, ptr %v109, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v109, align 4
  br label %L9
L12:
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  call void @"??1Task@@QEAA@XZ"(ptr %v108)
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  br label %L7
L7:
  %t15 = load i32, ptr %v107, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v107, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t17 = load i32, ptr %v106, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v106, align 4
  br label %L1
L4:
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0promise_type@Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0G@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0promise_type@Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@Task@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@suspend_never@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v60, align 8
  ret void
}

$"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@suspend_never@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.3)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 4
  ret i1 %t4
}

$"?await_ready@Aw@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v76, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.4)
  ret void
}

$"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.6)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = call ptr @"??0G@@QEAA@H@Z"(ptr %ret, i32 %t3)
  ret void
}

$"?await_resume@Aw@@QEAA?AUG@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t0)
  ret void
}

$"?return_value@promise_type@Task@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@suspend_always@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v54, align 8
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

define linkonce_odr dso_local void @"??1promise_type@Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.8)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1G@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??1promise_type@Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"G%d \00", align 1

@.str.3 = private unnamed_addr constant [7 x i8] c"ready \00", align 1

@.str.4 = private unnamed_addr constant [6 x i8] c"susp \00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

@.str.6 = private unnamed_addr constant [8 x i8] c"resume \00", align 1

@.str.7 = private unnamed_addr constant [7 x i8] c"ret%d \00", align 1

@.str.8 = private unnamed_addr constant [4 x i8] c"~P \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

