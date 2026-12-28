target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?refuse@@3HA" = internal global i32 0, align 4

@"?frames@@3PADA" = internal global [2048 x i8] zeroinitializer, align 16

@"?call@@3R6A?AUT@@HH@ZEA" = dso_local global <{ ptr }> <{ ptr @"?make@@YA?AUT@@HH@Z" }>, align 8

define private void @"?make@@YA?AUT@@HH@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?make@@YA?AUT@@HH@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local void @"?make@@YA?AUT@@HH@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v90 = alloca i32, align 4
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v90, align 4
  store i32 %a1, ptr %v91, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m0, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = call ptr @"??2promise_type@T@@SAPEAX_K@Z"(i64 %coro.size)
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L6, label %L7
L6:
  call void @"?get_return_object_on_allocation_failure@promise_type@T@@SA?AU2@XZ"(ptr sret([16 x i8]) align 8 %ret)
  ret void
L7:
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t0, %L7 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  %t2 = load i32, ptr %v90, align 4
  %t3 = load i32, ptr %v91, align 4
  %t4 = call ptr @"??0promise_type@T@@QEAA@HH@Z"(ptr %m0, i32 %t2, i32 %t3)
  call void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t5 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t5, label %L9, label %L8
L8:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m1, ptr %coro.frame, ptr @"?make@@YA?AUT@@HH@Z.__await_suspend_wrapper__0") nounwind
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L9
    i8 1, label %L10
  ]
L10:
  br label %L2
L9:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m1)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t8 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t8, label %L12, label %L11
L11:
  %t9 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?make@@YA?AUT@@HH@Z.__await_suspend_wrapper__1") nounwind
  %t10 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  br label %L2
L12:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  br label %L2
L2:
  %t11 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L14, label %L15
L14:
  %t13 = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@T@@SAXPEAX@Z"(ptr %t11)
  br label %L15
L15:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define private void @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?g@@YA?AUGen@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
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
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 10, ptr %m4, align 4
  call void @"??__LW@@QEAA?AUAw@@XZ"(ptr %m4, ptr sret([4 x i8]) align 4 %m5)
  %t3 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %m5)
  br i1 %t3, label %L10, label %L9
L9:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__1")
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  %t6 = call i32 @"?await_resume@Aw@@QEAAHXZ"(ptr %m5)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t6)
  %t7 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t7, label %L13, label %L12
L12:
  %t8 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__2") nounwind
  %t9 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t9, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t10 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t10, label %L16, label %L15
L15:
  %t11 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"?g@@YA?AUGen@@XZ.__await_suspend_wrapper__3") nounwind
  %t12 = call i8 @llvm.coro.suspend(token %t11, i1 true)
  switch i8 %t12, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L2
L2:
  %t13 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L18, label %L19
L18:
  %t15 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t13, i64 %t15)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t16 = load i64, ptr %m0, align 8
  ret i64 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v109 = alloca [16 x i8], align 8
  %v110 = alloca [16 x i8], align 8
  %v111 = alloca [8 x i8], align 8
  %v112 = alloca i32, align 4
  %t0 = load atomic volatile ptr, ptr @"?call@@3R6A?AUT@@HH@ZEA" acquire, align 8
  call void %t0(ptr sret([16 x i8]) align 8 %v109, i32 3, i32 4)
  %t1 = getelementptr inbounds i8, ptr %v109, i64 8
  call void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %t1)
  store i32 1, ptr @"?refuse@@3HA", align 4
  %t2 = load atomic volatile ptr, ptr @"?call@@3R6A?AUT@@HH@ZEA" acquire, align 8
  call void %t2(ptr sret([16 x i8]) align 8 %v110, i32 1, i32 2)
  %t3 = call i64 @"?g@@YA?AUGen@@XZ"()
  store i64 %t3, ptr %v111, align 8
  %t4 = call i32 @"?next@Gen@@QEAAHXZ"(ptr %v111)
  store i32 %t4, ptr %v112, align 4
  call void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v111)
  %t5 = load i32, ptr %v109, align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = load i32, ptr %v110, align 4
  %t8 = add nsw i32 %t7, 2
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v112, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??2promise_type@T@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v79 = alloca i64, align 8
  store i64 %a0, ptr %v79, align 8
  %t0 = load i32, ptr @"?refuse@@3HA", align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ null, %L1 ], [ @"?frames@@3PADA", %L2 ]
  ret ptr %t2
}

$"??2promise_type@T@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object_on_allocation_failure@promise_type@T@@SA?AU2@XZ"(ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = sub nsw i32 0, 1
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  ret void
}

$"?get_return_object_on_allocation_failure@promise_type@T@@SA?AU2@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0promise_type@T@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v75, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v76, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0promise_type@T@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z"(ptr sret([8 x i8]) align 8 %t2, ptr %t3)
  ret void
}

$"?get_return_object@promise_type@T@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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
  %v51 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v51, align 8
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

define linkonce_odr dso_local void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@T@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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
  %v45 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v45, align 8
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

define linkonce_odr dso_local void @"??3promise_type@T@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  ret void
}

$"??3promise_type@T@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %t0)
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

define linkonce_odr dso_local void @"??__LW@@QEAA?AUAw@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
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

$"??__LW@@QEAA?AUAw@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@Aw@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v100, align 8
  ret void
}

$"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@Aw@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?await_resume@Aw@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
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

define linkonce_odr dso_local i32 @"?next@Gen@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"?done@?$coroutine_handle@X@std@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sub nsw i32 0, 1
  br label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  br label %L3
L3:
  %t7 = phi i32 [ %t3, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

$"?next@Gen@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v41 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v41, align 8
  ret void
}

$"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z" = comdat any

define linkonce_odr dso_local void @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v41 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v41, align 8
  ret void
}

$"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z" = comdat any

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

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@X@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@X@std@@QEBA_NXZ" = comdat any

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

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.resume(ptr)

declare i1 @llvm.coro.done(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

