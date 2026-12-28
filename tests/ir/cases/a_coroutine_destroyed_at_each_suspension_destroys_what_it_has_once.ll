target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__4"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__5"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__6"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1, i32 %a2) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %v99 = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v101 = alloca i32, align 4
  %v103 = alloca [16 x i8], align 8
  %v104 = alloca i32, align 4
  %v105 = alloca [16 x i8], align 8
  %v106 = alloca [16 x i8], align 8
  %v107 = alloca [16 x i8], align 8
  %v108 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v99, align 8
  store ptr %a1, ptr %v100, align 8
  store i32 %a2, ptr %v101, align 4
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
  %t0 = call ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v99, align 8
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  %t4 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v103, i32 1)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m3, i32 1)
  %t5 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__1") nounwind
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  store i32 0, ptr %v104, align 4
  br label %L12
L12:
  %t8 = load i32, ptr %v104, align 4
  %t9 = load i32, ptr %v101, align 4
  %t10 = icmp slt i32 %t8, %t9
  br i1 %t10, label %L13, label %L15
L13:
  %t11 = load i32, ptr %v104, align 4
  %t12 = add nsw i32 10, %t11
  %t13 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v105, i32 %t12)
  %t14 = load i32, ptr %v104, align 4
  %t15 = and i32 %t14, 1
  %t16 = icmp ne i32 %t15, 0
  br i1 %t16, label %L16, label %L17
L16:
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m4, i32 2)
  %t17 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t17, label %L19, label %L18
L18:
  %t18 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__2") nounwind
  %t19 = call i8 @llvm.coro.suspend(token %t18, i1 false)
  switch i8 %t19, label %L3 [
    i8 0, label %L19
    i8 1, label %L20
  ]
L20:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v105)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L2
L19:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L17
L17:
  %t20 = load i32, ptr %v104, align 4
  %t21 = add nsw i32 20, %t20
  %t22 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v106, i32 %t21)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m5, i32 3)
  %t23 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t23, label %L22, label %L21
L21:
  %t24 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__3") nounwind
  %t25 = call i8 @llvm.coro.suspend(token %t24, i1 false)
  switch i8 %t25, label %L3 [
    i8 0, label %L22
    i8 1, label %L23
  ]
L23:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v106)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v105)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L2
L22:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v106)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m6, i32 4)
  %t26 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t26, label %L25, label %L24
L24:
  %t27 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__4") nounwind
  %t28 = call i8 @llvm.coro.suspend(token %t27, i1 false)
  switch i8 %t28, label %L3 [
    i8 0, label %L25
    i8 1, label %L26
  ]
L26:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v105)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L2
L25:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v105)
  br label %L14
L14:
  %t29 = load i32, ptr %v104, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %v104, align 4
  br label %L12
L15:
  %t31 = load i32, ptr %v101, align 4
  %t32 = icmp sgt i32 %t31, 2
  br i1 %t32, label %L27, label %L28
L27:
  %t33 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v107, i32 50)
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v107)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L1
L28:
  %t34 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v108, i32 60)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m7, i32 5)
  %t35 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t35, label %L30, label %L29
L29:
  %t36 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m7, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__5") nounwind
  %t37 = call i8 @llvm.coro.suspend(token %t36, i1 false)
  switch i8 %t37, label %L3 [
    i8 0, label %L30
    i8 1, label %L31
  ]
L31:
  call void @"??1Noisy@@QEAA@XZ"(ptr %v108)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  br label %L2
L30:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v108)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v103)
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t38 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t38, label %L33, label %L32
L32:
  %t39 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m8, ptr %coro.frame, ptr @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z.__await_suspend_wrapper__6") nounwind
  %t40 = call i8 @llvm.coro.suspend(token %t39, i1 true)
  switch i8 %t40, label %L3 [
    i8 0, label %L33
    i8 1, label %L34
  ]
L34:
  br label %L2
L33:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  call void @"??1Noisy@@QEAA@XZ"(ptr %m1)
  %t41 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t42 = icmp ne ptr %t41, null
  br i1 %t42, label %L35, label %L36
L35:
  %t43 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t41, i64 %t43)
  br label %L36
L36:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L38, label %L37
L37:
  call void @"??1Noisy@@QEAA@XZ"(ptr %a0)
  br label %L38
L38:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v110 = alloca i32, align 4
  %v111 = alloca i32, align 4
  %v112 = alloca [16 x i8], align 8
  %v113 = alloca [8 x i8], align 8
  %v114 = alloca i32, align 4
  store i32 0, ptr %v110, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v110, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr %v111, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v111, align 4
  %t3 = icmp slt i32 %t2, 14
  br i1 %t3, label %L6, label %L8
L6:
  %t4 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v112, i32 3)
  %t5 = load i32, ptr %v110, align 4
  %t6 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %m0, i32 2)
  call void @"?body@@YA?AUGen@@UNoisy@@AEAU2@H@Z"(ptr sret([8 x i8]) align 8 %v113, ptr %m0, ptr %v112, i32 %t5)
  store i32 0, ptr %v114, align 4
  br label %L9
L9:
  %t7 = load i32, ptr %v114, align 4
  %t8 = load i32, ptr %v111, align 4
  %t9 = icmp slt i32 %t7, %t8
  br i1 %t9, label %L13, label %L14
L13:
  %t10 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %v113)
  %t11 = xor i1 %t10, true
  br label %L14
L14:
  %t12 = phi i1 [ false, %L9 ], [ %t11, %L13 ]
  br i1 %t12, label %L10, label %L12
L10:
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %v113)
  %t13 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v113)
  %t14 = sext i32 %t13 to i64
  call void @"?note@@YAX_K@Z"(i64 %t14)
  br label %L11
L11:
  %t15 = load i32, ptr %v114, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v114, align 4
  br label %L9
L12:
  %t17 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %v113)
  %t18 = zext i1 %t17 to i64
  call void @"?note@@YAX_K@Z"(i64 %t18)
  call void @"??1Gen@@QEAA@XZ"(ptr %v113)
  %t19 = load i32, ptr @"?alive@@3HA", align 4
  %t20 = sext i32 %t19 to i64
  call void @"?note@@YAX_K@Z"(i64 %t20)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v112)
  br label %L7
L7:
  %t21 = load i32, ptr %v111, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v111, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t23 = load i32, ptr %v110, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %v110, align 4
  br label %L1
L4:
  %t25 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t25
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

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

