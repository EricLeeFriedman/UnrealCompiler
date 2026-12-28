target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"?pool@@3PADA" = dso_local global [4096 x i8] zeroinitializer, align 16

@"?used@@3HA" = dso_local global i32 0, align 4

@"?frees@@3HA" = dso_local global i32 0, align 4

@"?place@@3PADA" = dso_local global [2048 x i8] zeroinitializer, align 16

@"?kept@@3US@@A" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?kept_r@@3UR@@A" = dso_local global [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define private void @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local void @"?f@@YA?AUR@@UNoisy@@H@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v121 = alloca ptr, align 8
  %v122 = alloca i32, align 4
  store ptr %a0, ptr %v121, align 8
  store i32 %a1, ptr %v122, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m0, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = call ptr @"??2promise_type@R@@SAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t0, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  %t1 = call ptr @"??0Noisy@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v121, align 8
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@R@@QEAA?AU2@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@R@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  %t5 = load ptr, ptr %v121, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  call void @"?note@@YAX_K@Z"(i64 %t7)
  %t8 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__1") nounwind
  %t10 = call i8 @llvm.coro.suspend(token %t9, i1 false)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t11 = load i32, ptr %v122, align 4
  %t12 = sext i32 %t11 to i64
  call void @"?note@@YAX_K@Z"(i64 %t12)
  call void @"?return_void@promise_type@R@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@R@@QEAA?AUsuspend_never@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m4)
  %t13 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t13, label %L13, label %L12
L12:
  %t14 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?f@@YA?AUR@@UNoisy@@H@Z.__await_suspend_wrapper__2") nounwind
  %t15 = call i8 @llvm.coro.suspend(token %t14, i1 true)
  switch i8 %t15, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  call void @"??1Noisy@@QEAA@XZ"(ptr %m1)
  %t16 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L15, label %L16
L15:
  %t18 = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@R@@SAXPEAX_K@Z"(ptr %t16, i64 %t18)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L18, label %L17
L17:
  call void @"??1Noisy@@QEAA@XZ"(ptr %a0)
  br label %L18
L18:
  ret void
}

define private void @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?g@@YA?AUS@@HPEAD@Z"(i32 %a0, ptr %a1) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  %v142 = alloca ptr, align 8
  store i32 %a0, ptr %v141, align 4
  store ptr %a1, ptr %v142, align 8
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = load ptr, ptr %v142, align 8
  %t1 = call ptr @"??2promise_type@S@@SAPEAX_KAEAHPEAD@Z"(i64 %coro.size, ptr %v141, ptr %t0)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t1, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @"?get_return_object@promise_type@S@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@S@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  %t5 = load i32, ptr %v141, align 4
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr %v141, align 4
  %t7 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__1") nounwind
  %t9 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t9, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t10 = load i32, ptr %v141, align 4
  %t11 = add nsw i32 %t10, 1
  %t12 = sext i32 %t11 to i64
  call void @"?note@@YAX_K@Z"(i64 %t12)
  call void @"?return_void@promise_type@S@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@S@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t13 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t13, label %L13, label %L12
L12:
  %t14 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?g@@YA?AUS@@HPEAD@Z.__await_suspend_wrapper__2") nounwind
  %t15 = call i8 @llvm.coro.suspend(token %t14, i1 true)
  switch i8 %t15, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t16 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L15, label %L16
L15:
  %t18 = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@S@@SAXPEAX@Z"(ptr %t16)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t19 = load i64, ptr %m0, align 8
  ret i64 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v147 = alloca ptr, align 8
  %t0 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %m0, i32 4)
  call void @"?f@@YA?AUR@@UNoisy@@H@Z"(ptr sret([16 x i8]) align 8 %m1, ptr %m0, i32 9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?kept_r@@3UR@@A", ptr align 8 %m1, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?kept_r@@3UR@@A", i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  call void @"?note@@YAX_K@Z"(i64 %t3)
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?kept_r@@3UR@@A")
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?kept_r@@3UR@@A")
  %t4 = load i32, ptr @"?frees@@3HA", align 4
  %t5 = sext i32 %t4 to i64
  call void @"?note@@YAX_K@Z"(i64 %t5)
  %t6 = call i64 @"?g@@YA?AUS@@HPEAD@Z"(i32 3, ptr @"?place@@3PADA")
  store i64 %t6, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?kept@@3US@@A", ptr align 8 %m2, i64 8, i1 false)
  store ptr @"?kept@@3US@@A", ptr %v147, align 8
  %t7 = load atomic volatile ptr, ptr %v147 acquire, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp eq ptr %t8, @"?place@@3PADA"
  %t10 = zext i1 %t9 to i64
  call void @"?note@@YAX_K@Z"(i64 %t10)
  %t11 = load atomic volatile ptr, ptr %v147 acquire, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ"(ptr %t11)
  %t12 = load atomic volatile ptr, ptr %v147 acquire, align 8
  %t13 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@S@@@std@@QEBA_NXZ"(ptr %t12)
  %t14 = zext i1 %t13 to i64
  call void @"?note@@YAX_K@Z"(i64 %t14)
  %t15 = load atomic volatile ptr, ptr %v147 acquire, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ"(ptr %t15)
  %t16 = load i32, ptr @"?frees@@3HA", align 4
  %t17 = sext i32 %t16 to i64
  call void @"?note@@YAX_K@Z"(i64 %t17)
  %t18 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??2promise_type@R@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v110 = alloca i64, align 8
  %v120 = alloca ptr, align 8
  store i64 %a0, ptr %v110, align 8
  %t0 = load i32, ptr @"?used@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 %t1
  store ptr %t2, ptr %v120, align 8
  %t3 = load i64, ptr %v110, align 8
  %t4 = sext i32 15 to i64
  %t5 = add i64 %t3, %t4
  %t6 = trunc i64 %t5 to i32
  %t7 = xor i32 15, -1
  %t8 = and i32 %t6, %t7
  %t9 = load i32, ptr @"?used@@3HA", align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr @"?used@@3HA", align 4
  %t11 = load ptr, ptr %v120, align 8
  ret ptr %t11
}

$"??2promise_type@R@@SAPEAX_K@Z" = comdat any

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

define linkonce_odr dso_local void @"?get_return_object@promise_type@R@@QEAA?AU2@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@R@@@std@@SA?AU12@AEAUpromise_type@R@@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  call void @"??B?$coroutine_handle@Upromise_type@R@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

$"?get_return_object@promise_type@R@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@R@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@R@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?return_void@promise_type@R@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@R@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@R@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@R@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"??3promise_type@R@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v112 = alloca ptr, align 8
  %v113 = alloca i64, align 8
  store ptr %a0, ptr %v112, align 8
  store i64 %a1, ptr %v113, align 8
  %t0 = load i32, ptr @"?frees@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?frees@@3HA", align 4
  %t2 = load ptr, ptr %v112, align 8
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = ptrtoint ptr @"?pool@@3PADA" to i64
  %t5 = sub i64 %t3, %t4
  %t6 = sext i32 0 to i64
  %t7 = icmp eq i64 %t5, %t6
  %t8 = zext i1 %t7 to i64
  call void @"?note@@YAX_K@Z"(i64 %t8)
  %t9 = load i64, ptr %v113, align 8
  %t10 = sext i32 4096 to i64
  %t11 = icmp ult i64 %t9, %t10
  %t12 = zext i1 %t11 to i64
  call void @"?note@@YAX_K@Z"(i64 %t12)
  ret void
}

$"??3promise_type@R@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2promise_type@S@@SAPEAX_KAEAHPEAD@Z"(i64 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v128 = alloca i64, align 8
  %v129 = alloca ptr, align 8
  %v130 = alloca ptr, align 8
  store i64 %a0, ptr %v128, align 8
  store ptr %a1, ptr %v129, align 8
  store ptr %a2, ptr %v130, align 8
  %t0 = load ptr, ptr %v129, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  call void @"?note@@YAX_K@Z"(i64 %t2)
  %t3 = load ptr, ptr %v130, align 8
  ret ptr %t3
}

$"??2promise_type@S@@SAPEAX_KAEAHPEAD@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@S@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@S@@@std@@SA?AU12@AEAUpromise_type@S@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@S@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@S@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@S@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@S@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@S@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@S@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@S@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??3promise_type@S@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v132 = alloca ptr, align 8
  store ptr %a0, ptr %v132, align 8
  %t0 = load i32, ptr @"?frees@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?frees@@3HA", align 4
  ret void
}

$"??3promise_type@S@@SAXPEAX@Z" = comdat any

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

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@S@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@S@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@S@@@std@@QEBAXXZ" = comdat any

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

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@R@@@std@@SA?AU12@AEAUpromise_type@R@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@R@@@std@@SA?AU12@AEAUpromise_type@R@@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@R@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t1)
  store i64 %t2, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@R@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@S@@@std@@SA?AU12@AEAUpromise_type@S@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 1, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@S@@@std@@SA?AU12@AEAUpromise_type@S@@@Z" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare void @llvm.coro.resume(ptr)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

