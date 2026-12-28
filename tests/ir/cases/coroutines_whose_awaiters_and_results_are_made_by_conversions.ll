target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??__Ln@@YA?AUWait@0@AEBUFree@0@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v77, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"??__Ln@@YA?AUWait@0@AEAUBoth@0@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"??__L@YA?AUWait@n@@W4E@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v92, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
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
  call void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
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
  call void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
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
  call void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__5"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m2, align 8
  call void @"?await_suspend@Next@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %coro.awaiter, ptr sret([8 x i8]) align 8 %m1, i64 %t1)
  %t2 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m1)
  ret ptr %t2
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__6"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__7"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  %v144 = alloca i32, align 4
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v144, align 4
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
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@Promise@@QEAA?AUGiven@1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %m1)
  call void @"?initial_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %v146, i8 0, i64 4, i1 false)
  store i32 3, ptr %v146, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v144, align 4
  store i32 %t3, ptr %m3, align 4
  %t4 = call i32 @"??__Ln@@YA?AUWait@0@AEBUFree@0@@Z"(ptr %m3)
  store i32 %t4, ptr %m4, align 4
  %t5 = call zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %m4)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__1")
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  %t8 = call i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %m4)
  store i32 %t8, ptr %v148, align 4
  %t9 = load i32, ptr %v148, align 4
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t9)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  %t11 = load i32, ptr %v148, align 4
  store i32 %t11, ptr %m5, align 4
  call void @"??__LBoth@n@@QEHAA?AUWait@1@XZ"(ptr %m5, ptr sret([4 x i8]) align 4 %m6)
  %t12 = call zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %m6)
  br i1 %t12, label %L13, label %L12
L12:
  %t13 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__2")
  %t14 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t14, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  %t15 = call i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %m6)
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t15)
  %t17 = call i32 @"??__Ln@@YA?AUWait@0@AEAUBoth@0@@Z"(ptr %v146)
  store i32 %t17, ptr %m7, align 4
  %t18 = call zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %m7)
  br i1 %t18, label %L16, label %L15
L15:
  %t19 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m7, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__3")
  %t20 = call i8 @llvm.coro.suspend(token %t19, i1 false)
  switch i8 %t20, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  %t21 = call i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %m7)
  %t22 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t21)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  store i32 7, ptr %m8, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %m8, i64 4, i1 false)
  %t23 = load i32, ptr %m10, align 4
  %t24 = call i32 @"??$?__LJ@n@@YA?AUWait@0@U?$Any@J@0@@Z"(i32 %t23)
  store i32 %t24, ptr %m9, align 4
  %t25 = call zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %m9)
  br i1 %t25, label %L19, label %L18
L18:
  %t26 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m9, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__4")
  %t27 = call i8 @llvm.coro.suspend(token %t26, i1 false)
  switch i8 %t27, label %L3 [
    i8 0, label %L19
    i8 1, label %L20
  ]
L20:
  br label %L2
L19:
  %t28 = call i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %m9)
  %t29 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t28)
  call void @llvm.memset.p0.i64(ptr align 8 %m11, i8 0, i64 8, i1 false)
  store ptr %v147, ptr %m11, align 8
  %t30 = call zeroext i1 @"?await_ready@Next@@QEAA_NXZ"(ptr %m11)
  br i1 %t30, label %L22, label %L21
L21:
  %t31 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.handle(ptr %m11, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__5")
  %t32 = call i8 @llvm.coro.suspend(token %t31, i1 false)
  switch i8 %t32, label %L3 [
    i8 0, label %L22
    i8 1, label %L23
  ]
L23:
  br label %L2
L22:
  call void @"?await_resume@Next@@QEAAXXZ"(ptr %m11)
  %t33 = call i32 @"??__L@YA?AUWait@n@@W4E@@@Z"(i32 5)
  store i32 %t33, ptr %m12, align 4
  %t34 = call zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %m12)
  br i1 %t34, label %L25, label %L24
L24:
  %t35 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m12, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__6")
  %t36 = call i8 @llvm.coro.suspend(token %t35, i1 false)
  switch i8 %t36, label %L3 [
    i8 0, label %L25
    i8 1, label %L26
  ]
L26:
  br label %L2
L25:
  %t37 = call i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %m12)
  call void @"?return_value@Promise@@QEAAXH@Z"(ptr %m0, i32 %t37)
  br label %L1
L1:
  call void @"?final_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m13)
  %t38 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m13)
  br i1 %t38, label %L28, label %L27
L27:
  %t39 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m13, ptr %coro.frame, ptr @"?f@@YA?AUTask@@H@Z.__await_suspend_wrapper__7") nounwind
  %t40 = call i8 @llvm.coro.suspend(token %t39, i1 true)
  switch i8 %t40, label %L3 [
    i8 0, label %L28
    i8 1, label %L29
  ]
L29:
  br label %L2
L28:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m13)
  br label %L2
L2:
  %t41 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t42 = icmp ne ptr %t41, null
  br i1 %t42, label %L30, label %L31
L30:
  %t43 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t41, i64 %t43)
  br label %L31
L31:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L33, label %L32
L32:
  %t44 = call ptr @"??0Task@@QEAA@AEBUGiven@Promise@@@Z"(ptr %ret, ptr %m1)
  call void @"??1Given@Promise@@QEAA@XZ"(ptr %m1)
  br label %L33
L33:
  ret void
}

define private void @"?g@@YAJH@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YAJH@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i32 @"?g@@YAJH@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v149 = alloca i32, align 4
  store i32 %a0, ptr %v149, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  %t0 = call i32 @"?get_return_object@promise_type@Number@@QEAAHXZ"(ptr %m1)
  store i32 %t0, ptr %m2, align 4
  call void @"?initial_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?g@@YAJH@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  %t4 = load i32, ptr %v149, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t4)
  call void @"?return_void@promise_type@Number@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?g@@YAJH@Z.__await_suspend_wrapper__1") nounwind
  %t8 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t8, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t9 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L12, label %L13
L12:
  %t11 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t9, i64 %t11)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L15, label %L14
L14:
  %t12 = load i32, ptr %m2, align 4
  store i32 %t12, ptr %m0, align 4
  br label %L15
L15:
  %t13 = load i32, ptr %m0, align 4
  ret i32 %t13
}

define private void @"?v@@YAXH@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?v@@YAXH@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local void @"?v@@YAXH@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v151 = alloca i32, align 4
  store i32 %a0, ptr %v151, align 4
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
  %t0 = call i8 @"?get_return_object@promise_type@?$coroutine_traits@XH@std@@QEAADXZ"(ptr %m0)
  call void @"?initial_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m1, ptr %coro.frame, ptr @"?v@@YAXH@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m1)
  %t4 = load i32, ptr %v151, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t4)
  call void @"?return_void@promise_type@?$coroutine_traits@XH@std@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?v@@YAXH@Z.__await_suspend_wrapper__1") nounwind
  %t8 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t8, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  br label %L2
L2:
  %t9 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L12, label %L13
L12:
  %t11 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t9, i64 %t11)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v154 = alloca [8 x i8], align 8
  call void @"?f@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %v154, i32 4)
  br label %L1
L1:
  %t0 = call zeroext i1 @"?done@?$coroutine_handle@UPromise@@@std@@QEBA_NXZ"(ptr %v154)
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.6)
  call void @"?resume@?$coroutine_handle@UPromise@@@std@@QEBAXXZ"(ptr %v154)
  br label %L1
L3:
  %t3 = call i32 @"?g@@YAJH@Z"(i32 1)
  %t4 = call ptr @"?promise@?$coroutine_handle@UPromise@@@std@@QEBAAEAUPromise@@XZ"(ptr %v154)
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t5, i32 %t3)
  call void @"?v@@YAXH@Z"(i32 2)
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.8)
  call void @"??1Task@@QEAA@XZ"(ptr %v154)
  ret i32 0
}

define linkonce_odr dso_local void @"?get_return_object@Promise@@QEAA?AUGiven@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?get_return_object@Promise@@QEAA?AUGiven@1@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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
  store ptr %a0, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v48, align 8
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

define linkonce_odr dso_local zeroext i1 @"?await_ready@Wait@n@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Wait@n@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v67, align 8
  ret void
}

$"?await_suspend@Wait@n@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@Wait@n@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?await_resume@Wait@n@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??__LBoth@n@@QEHAA?AUWait@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"??__LBoth@n@@QEHAA?AUWait@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__LJ@n@@YA?AUWait@0@U?$Any@J@0@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v87, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$?__LJ@n@@YA?AUWait@0@U?$Any@J@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Next@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Next@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Next@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v98, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v98, i64 8, i1 false)
  ret void
}

$"?await_suspend@Next@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Next@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Next@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@Promise@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr %v112, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?return_value@Promise@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@Promise@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Task@@QEAA@AEBUGiven@Promise@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v119 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v119, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v119, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i64 @"?from_promise@?$coroutine_handle@UPromise@@@std@@SA?AU12@AEAUPromise@@@Z"(ptr %t3)
  store i64 %t4, ptr %t1, align 8
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.9)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Task@@QEAA@AEBUGiven@Promise@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Given@Promise@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.10)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Given@Promise@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get_return_object@promise_type@Number@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 42
}

$"?get_return_object@promise_type@Number@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@suspend_never@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v54, align 8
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

define linkonce_odr dso_local void @"?return_void@promise_type@Number@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.11)
  ret void
}

$"?return_void@promise_type@Number@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Number@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local i8 @"?get_return_object@promise_type@?$coroutine_traits@XH@std@@QEAADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i8 99
}

$"?get_return_object@promise_type@?$coroutine_traits@XH@std@@QEAADXZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$coroutine_traits@XH@std@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.12)
  ret void
}

$"?return_void@promise_type@?$coroutine_traits@XH@std@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$coroutine_traits@XH@std@@QEAA?AUsuspend_never@3@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@UPromise@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@UPromise@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@UPromise@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@UPromise@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@UPromise@@@std@@QEBAAEAUPromise@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@UPromise@@@std@@QEBAAEAUPromise@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@UPromise@@@std@@QEBAXXZ"(ptr %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@UPromise@@@std@@SA?AU12@AEAUPromise@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@UPromise@@@std@@SA?AU12@AEAUPromise@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@UPromise@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@UPromise@@@std@@QEBAXXZ" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare void @llvm.coro.await.suspend.handle(ptr, ptr, ptr)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"g%d \00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"v%d \00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.7 = private unnamed_addr constant [8 x i8] c"%d %ld \00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.9 = private unnamed_addr constant [6 x i8] c"Task \00", align 1

@.str.10 = private unnamed_addr constant [8 x i8] c"~Given \00", align 1

@.str.11 = private unnamed_addr constant [6 x i8] c"over \00", align 1

@.str.12 = private unnamed_addr constant [6 x i8] c"void \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

