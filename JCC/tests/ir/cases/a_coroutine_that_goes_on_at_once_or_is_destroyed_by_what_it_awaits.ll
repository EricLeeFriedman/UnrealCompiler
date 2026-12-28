target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"?parked@@3U?$coroutine_handle@X@std@@A" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

define private void @"?quick@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?quick@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i8 @"?quick@@YA?AUFire@@UNoisy@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v123 = alloca ptr, align 8
  store ptr %a0, ptr %v123, align 8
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
  %t0 = call ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v123, align 8
  call void @"?get_return_object@promise_type@Fire@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?quick@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  %t4 = load ptr, ptr %v123, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  call void @"?note@@YAX_K@Z"(i64 %t6)
  call void @"?return_void@promise_type@Fire@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t7 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?quick@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__1") nounwind
  %t9 = call i8 @llvm.coro.suspend(token %t8, i1 true)
  switch i8 %t9, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  call void @"??1Noisy@@QEAA@XZ"(ptr %m2)
  %t10 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L12, label %L13
L12:
  %t12 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t10, i64 %t12)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L15, label %L14
L14:
  call void @"??1Noisy@@QEAA@XZ"(ptr %a0)
  br label %L15
L15:
  %t13 = load i8, ptr %m0, align 1
  ret i8 %t13
}

define private void @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private i1 @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private i1 @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private i1 @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private i1 @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__4"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private i1 @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__5"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__6"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i8 @"?some@@YA?AUFire@@UNoisy@@H@Z"(ptr %a0, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %v125 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  %v130 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v125, align 8
  store i32 %a1, ptr %v126, align 4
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
  %t0 = call ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v125, align 8
  call void @"?get_return_object@promise_type@Fire@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  store i32 0, ptr %v128, align 4
  store i32 0, ptr %v129, align 4
  br label %L9
L9:
  %t4 = load i32, ptr %v129, align 4
  %t5 = load i32, ptr %v126, align 4
  %t6 = icmp slt i32 %t4, %t5
  br i1 %t6, label %L10, label %L12
L10:
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  %t7 = load i32, ptr %v129, align 4
  store i32 %t7, ptr %m4, align 4
  %t8 = getelementptr inbounds i8, ptr %m4, i64 4
  %t9 = load i32, ptr %v129, align 4
  %t10 = srem i32 %t9, 3
  %t11 = icmp eq i32 %t10, 0
  %t12 = zext i1 %t11 to i8
  store i8 %t12, ptr %t8, align 1
  %t13 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m4)
  br i1 %t13, label %L14, label %L13
L13:
  %t14 = call token @llvm.coro.save(ptr null)
  %t15 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__1")
  br i1 %t15, label %L16, label %L14
L16:
  %t16 = call i8 @llvm.coro.suspend(token %t14, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  %t17 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m4)
  %t18 = icmp sgt i32 %t17, 4
  br i1 %t18, label %L17, label %L18
L17:
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  %t19 = load i32, ptr %v129, align 4
  store i32 %t19, ptr %m5, align 4
  %t20 = getelementptr inbounds i8, ptr %m5, i64 4
  %t21 = zext i1 true to i8
  store i8 %t21, ptr %t20, align 1
  %t22 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m5)
  br i1 %t22, label %L20, label %L19
L19:
  %t23 = call token @llvm.coro.save(ptr null)
  %t24 = call i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__2")
  br i1 %t24, label %L22, label %L20
L22:
  %t25 = call i8 @llvm.coro.suspend(token %t23, i1 false)
  switch i8 %t25, label %L3 [
    i8 0, label %L20
    i8 1, label %L21
  ]
L21:
  br label %L2
L20:
  %t26 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m5)
  %t27 = icmp slt i32 %t26, 100
  br label %L18
L18:
  %t28 = phi i1 [ false, %L14 ], [ %t27, %L20 ]
  br i1 %t28, label %L23, label %L24
L23:
  %t29 = load i32, ptr %v129, align 4
  %t30 = load i32, ptr %v128, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v128, align 4
  br label %L25
L24:
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  %t32 = load i32, ptr %v129, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %m6, align 4
  %t34 = getelementptr inbounds i8, ptr %m6, i64 4
  %t35 = zext i1 false to i8
  store i8 %t35, ptr %t34, align 1
  %t36 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m6)
  br i1 %t36, label %L27, label %L26
L26:
  %t37 = call token @llvm.coro.save(ptr null)
  %t38 = call i1 @llvm.coro.await.suspend.bool(ptr %m6, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__3")
  br i1 %t38, label %L29, label %L27
L29:
  %t39 = call i8 @llvm.coro.suspend(token %t37, i1 false)
  switch i8 %t39, label %L3 [
    i8 0, label %L27
    i8 1, label %L28
  ]
L28:
  br label %L2
L27:
  %t40 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m6)
  %t41 = load i32, ptr %v128, align 4
  %t42 = sub nsw i32 %t41, %t40
  store i32 %t42, ptr %v128, align 4
  br label %L25
L25:
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 8, i1 false)
  %t43 = load i32, ptr %v129, align 4
  %t44 = srem i32 %t43, 4
  store i32 %t44, ptr %m7, align 4
  %t45 = getelementptr inbounds i8, ptr %m7, i64 4
  %t46 = zext i1 true to i8
  store i8 %t46, ptr %t45, align 1
  %t47 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m7)
  br i1 %t47, label %L31, label %L30
L30:
  %t48 = call token @llvm.coro.save(ptr null)
  %t49 = call i1 @llvm.coro.await.suspend.bool(ptr %m7, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__4")
  br i1 %t49, label %L33, label %L31
L33:
  %t50 = call i8 @llvm.coro.suspend(token %t48, i1 false)
  switch i8 %t50, label %L3 [
    i8 0, label %L31
    i8 1, label %L32
  ]
L32:
  br label %L2
L31:
  %t51 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m7)
  switch i32 %t51, label %L37 [
    i32 0, label %L35
    i32 2, label %L36
  ]
L35:
  %t52 = sext i32 1 to i64
  call void @"?note@@YAX_K@Z"(i64 %t52)
  br label %L34
L36:
  %t53 = sext i32 2 to i64
  call void @"?note@@YAX_K@Z"(i64 %t53)
  br label %L37
L37:
  %t54 = sext i32 3 to i64
  call void @"?note@@YAX_K@Z"(i64 %t54)
  br label %L34
L34:
  %t55 = load i32, ptr %v129, align 4
  %t56 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v130, i32 %t55)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  store i32 3, ptr %m8, align 4
  %t57 = getelementptr inbounds i8, ptr %m8, i64 4
  %t58 = zext i1 true to i8
  store i8 %t58, ptr %t57, align 1
  %t59 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m8)
  br i1 %t59, label %L39, label %L38
L38:
  %t60 = call token @llvm.coro.save(ptr null)
  %t61 = call i1 @llvm.coro.await.suspend.bool(ptr %m8, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__5")
  br i1 %t61, label %L41, label %L39
L41:
  %t62 = call i8 @llvm.coro.suspend(token %t60, i1 false)
  switch i8 %t62, label %L3 [
    i8 0, label %L39
    i8 1, label %L40
  ]
L40:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v130)
  br label %L2
L39:
  %t63 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m8)
  %t64 = load i32, ptr %v130, align 4
  %t65 = load i32, ptr %v128, align 4
  %t66 = add nsw i32 %t65, %t64
  store i32 %t66, ptr %v128, align 4
  call void @"??1Noisy@@QEAA@XZ"(ptr %v130)
  br label %L11
L11:
  %t67 = load i32, ptr %v129, align 4
  %t68 = add nsw i32 %t67, 1
  store i32 %t68, ptr %v129, align 4
  br label %L9
L12:
  %t69 = load i32, ptr %v128, align 4
  %t70 = sext i32 %t69 to i64
  call void @"?note@@YAX_K@Z"(i64 %t70)
  call void @"?return_void@promise_type@Fire@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t71 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t71, label %L43, label %L42
L42:
  %t72 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m9, ptr %coro.frame, ptr @"?some@@YA?AUFire@@UNoisy@@H@Z.__await_suspend_wrapper__6") nounwind
  %t73 = call i8 @llvm.coro.suspend(token %t72, i1 true)
  switch i8 %t73, label %L3 [
    i8 0, label %L43
    i8 1, label %L44
  ]
L44:
  br label %L2
L43:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m9)
  br label %L2
L2:
  call void @"??1Noisy@@QEAA@XZ"(ptr %m2)
  %t74 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t75 = icmp ne ptr %t74, null
  br i1 %t75, label %L45, label %L46
L45:
  %t76 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t74, i64 %t76)
  br label %L46
L46:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L48, label %L47
L47:
  call void @"??1Noisy@@QEAA@XZ"(ptr %a0)
  br label %L48
L48:
  %t77 = load i8, ptr %m0, align 1
  ret i8 %t77
}

define private void @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private i1 @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@SelfDestroy@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i8 @"?suicide@@YA?AUFire@@UNoisy@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v131 = alloca ptr, align 8
  %v133 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v131, align 8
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
  %t0 = call ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v131, align 8
  call void @"?get_return_object@promise_type@Fire@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  %t4 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v133, i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 1, ptr %m4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 4
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = call zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %m4)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__1")
  br i1 %t9, label %L12, label %L10
L12:
  %t10 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v133)
  br label %L2
L10:
  %t11 = call i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %m4)
  %t12 = call zeroext i1 @"?await_ready@SelfDestroy@@QEAA_NXZ"(ptr %m5)
  br i1 %t12, label %L14, label %L13
L13:
  %t13 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__2")
  %t14 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t14, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v133)
  br label %L2
L14:
  call void @"?await_resume@SelfDestroy@@QEAAXXZ"(ptr %m5)
  %t15 = sext i32 999 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v133)
  call void @"?return_void@promise_type@Fire@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t16 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t16, label %L17, label %L16
L16:
  %t17 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"?suicide@@YA?AUFire@@UNoisy@@@Z.__await_suspend_wrapper__3") nounwind
  %t18 = call i8 @llvm.coro.suspend(token %t17, i1 true)
  switch i8 %t18, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m6)
  br label %L2
L2:
  call void @"??1Noisy@@QEAA@XZ"(ptr %m2)
  %t19 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L19, label %L20
L19:
  %t21 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 %t21)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L22, label %L21
L21:
  call void @"??1Noisy@@QEAA@XZ"(ptr %a0)
  br label %L22
L22:
  %t22 = load i8, ptr %m0, align 1
  ret i8 %t22
}

define private void @"lambda.0.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"lambda.0.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"lambda.0.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define internal void @"lambda.0"(ptr %closure, ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v137 = alloca ptr, align 8
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v137, align 8
  store i32 %a0, ptr %v139, align 4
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
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m1, ptr %coro.frame, ptr @"lambda.0.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  store i32 0, ptr %v140, align 4
  br label %L9
L9:
  %t3 = load i32, ptr %v140, align 4
  %t4 = load i32, ptr %v139, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L10, label %L12
L10:
  %t6 = load ptr, ptr %v137, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v140, align 4
  %t9 = add nsw i32 %t7, %t8
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m2, i32 %t9)
  %t10 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t10, label %L14, label %L13
L13:
  %t11 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"lambda.0.__await_suspend_wrapper__1") nounwind
  %t12 = call i8 @llvm.coro.suspend(token %t11, i1 false)
  switch i8 %t12, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  br label %L11
L11:
  %t13 = load i32, ptr %v140, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v140, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m3)
  %t15 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t15, label %L17, label %L16
L16:
  %t16 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"lambda.0.__await_suspend_wrapper__2") nounwind
  %t17 = call i8 @llvm.coro.suspend(token %t16, i1 true)
  switch i8 %t17, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  br label %L2
L2:
  %t18 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L19, label %L20
L19:
  %t20 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t18, i64 %t20)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %v135 = alloca [8 x i8], align 8
  %v136 = alloca [8 x i8], align 8
  %v137 = alloca i32, align 4
  %v138 = alloca [8 x i8], align 8
  %v141 = alloca [8 x i8], align 8
  %v147 = alloca [4 x i8], align 4
  %v148 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call i8 @"?quick@@YA?AUFire@@UNoisy@@@Z"(ptr %m0)
  store i8 %t1, ptr %m1, align 1
  %t2 = load i32, ptr @"?alive@@3HA", align 4
  %t3 = sext i32 %t2 to i64
  call void @"?note@@YAX_K@Z"(i64 %t3)
  %t4 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %m2, i32 2)
  %t5 = call i8 @"?some@@YA?AUFire@@UNoisy@@H@Z"(ptr %m2, i32 9)
  store i8 %t5, ptr %m3, align 1
  br label %L1
L1:
  %t6 = load ptr, ptr @"?parked@@3U?$coroutine_handle@X@std@@A", align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L2, label %L3
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v135, ptr align 8 @"?parked@@3U?$coroutine_handle@X@std@@A", i64 8, i1 false)
  store ptr null, ptr @"?parked@@3U?$coroutine_handle@X@std@@A", align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v135)
  br label %L1
L3:
  %t8 = load i32, ptr @"?alive@@3HA", align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %m4, i32 8)
  %t11 = call i8 @"?suicide@@YA?AUFire@@UNoisy@@@Z"(ptr %m4)
  store i8 %t11, ptr %m5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v136, ptr align 8 @"?parked@@3U?$coroutine_handle@X@std@@A", i64 8, i1 false)
  store ptr null, ptr @"?parked@@3U?$coroutine_handle@X@std@@A", align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v136)
  %t12 = load i32, ptr @"?alive@@3HA", align 4
  %t13 = sext i32 %t12 to i64
  call void @"?note@@YAX_K@Z"(i64 %t13)
  store i32 3, ptr %v137, align 4
  store ptr %v137, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v138, ptr align 8 %m6, i64 8, i1 false)
  call void @"lambda.0"(ptr %v138, ptr sret([8 x i8]) align 8 %v141, i32 5)
  br label %L4
L4:
  %t14 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v141)
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v141)
  %t16 = sext i32 %t15 to i64
  call void @"?note@@YAX_K@Z"(i64 %t16)
  %t17 = load i32, ptr %v137, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v137, align 4
  br label %L4
L6:
  call void @llvm.memset.p0.i64(ptr align 4 %v147, i8 0, i64 4, i1 false)
  store i32 3, ptr %v147, align 4
  call void @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z"(ptr %v147, ptr sret([8 x i8]) align 8 %v148, i32 6)
  br label %L7
L7:
  %t19 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v148)
  br i1 %t19, label %L8, label %L9
L8:
  %t20 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v148)
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  br label %L7
L9:
  %t22 = call i32 @"?finish@@YAHXZ"()
  call void @"??1Gen@@QEAA@XZ"(ptr %v148)
  call void @"??1Gen@@QEAA@XZ"(ptr %v141)
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %this.addr, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = load i32, ptr @"?alive@@3HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?alive@@3HA", align 4
  %t9 = sub nsw i32 0, 1
  %t10 = load ptr, ptr %v73, align 8
  store i32 %t9, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  call void @"?note@@YAX_K@Z"(i64 %t13)
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Noisy@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Fire@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?get_return_object@promise_type@Fire@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v57, align 8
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

define linkonce_odr dso_local void @"?return_void@promise_type@Fire@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@Fire@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Fire@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??1Noisy@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = icmp eq ptr %t7, %t8
  br i1 %t9, label %L2, label %L3
L2:
  br label %L4
L3:
  br label %L4
L4:
  %t10 = phi i32 [ 1, %L2 ], [ 99, %L3 ]
  %t11 = add nsw i32 %t4, %t10
  %t12 = sext i32 %t11 to i64
  call void @"?note@@YAX_K@Z"(i64 %t12)
  %t13 = sub nsw i32 0, 5
  %t14 = load ptr, ptr %this.addr, align 8
  store i32 %t13, ptr %t14, align 4
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Noisy@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Maybe@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"?await_ready@Maybe@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v114 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  call void @"?note@@YAX_K@Z"(i64 %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?parked@@3U?$coroutine_handle@X@std@@A", ptr align 8 %v114, i64 8, i1 false)
  br label %L2
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  ret i1 %t10
}

$"?await_suspend@Maybe@@QEAA_NU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@Maybe@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?await_resume@Maybe@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Noisy@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v69, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load i32, ptr @"?alive@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?alive@@3HA", align 4
  %t7 = load i32, ptr %v69, align 4
  %t8 = sext i32 %t7 to i64
  call void @"?note@@YAX_K@Z"(i64 %t8)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Noisy@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@SelfDestroy@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@SelfDestroy@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@SelfDestroy@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v120, align 8
  call void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v120)
  ret void
}

$"?await_suspend@SelfDestroy@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@SelfDestroy@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 12345 to i64
  call void @"?note@@YAX_K@Z"(i64 %t0)
  ret void
}

$"?await_resume@SelfDestroy@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@X@std@@QEBAXXZ" = comdat any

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

define private void @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v145 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v145, align 4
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
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m1, ptr %coro.frame, ptr @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  br label %L9
L9:
  %t3 = load i32, ptr %v145, align 4
  %t4 = add nsw i32 %t3, -1
  store i32 %t4, ptr %v145, align 4
  %t5 = icmp ne i32 %t3, 0
  br i1 %t5, label %L10, label %L11
L10:
  %t6 = load i32, ptr %v145, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  %t10 = load i32, ptr %t7, align 4
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m2, i32 %t10)
  %t11 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t11, label %L13, label %L12
L12:
  %t12 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__1") nounwind
  %t13 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t13, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  br label %L9
L11:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m3)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L16, label %L15
L15:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z.__await_suspend_wrapper__2") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 true)
  switch i8 %t16, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  br label %L2
L2:
  %t17 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L18, label %L19
L18:
  %t19 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t17, i64 %t19)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

$"?each@M@?1??run@@YAHXZ@QEAA?AUGen@@H@Z" = comdat any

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

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@X@std@@QEBAXXZ" = comdat any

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

declare i1 @llvm.coro.await.suspend.bool(ptr, ptr, ptr)

declare void @llvm.coro.resume(ptr)

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare i1 @llvm.coro.done(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

