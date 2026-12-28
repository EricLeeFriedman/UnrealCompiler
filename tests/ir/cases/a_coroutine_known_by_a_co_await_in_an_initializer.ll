target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?go@@YAXUT@@@Z"(i64 %a0) {
L0:
  %v102 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v102, align 8
  br label %L1
L1:
  %t0 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@T@@@std@@QEBA_NXZ"(ptr %v102)
  %t1 = xor i1 %t0, true
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  call void @"?resume@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ"(ptr %v102)
  br label %L1
L3:
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  call void @"?destroy@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ"(ptr %v102)
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.2)
  ret void
}

define private void @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__3"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?a@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v105 = alloca i32, align 4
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
  call void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t3 = getelementptr inbounds i8, ptr %m3, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m3)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__1")
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m3)
  br label %L2
L10:
  %t8 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 2, ptr %m4, align 4
  %t9 = getelementptr inbounds i8, ptr %m4, i64 4
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t11, label %L13, label %L12
L12:
  %t12 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__2")
  %t13 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t13, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m4)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m3)
  br label %L2
L13:
  %t14 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m4)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t8, %t15
  store i32 %t16, ptr %v105, align 4
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m4)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m3)
  %t17 = load i32, ptr %v105, align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t17)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t19 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t19, label %L16, label %L15
L15:
  %t20 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?a@@YA?AUT@@XZ.__await_suspend_wrapper__3") nounwind
  %t21 = call i8 @llvm.coro.suspend(token %t20, i1 true)
  switch i8 %t21, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  %t22 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t23 = icmp ne ptr %t22, null
  br i1 %t23, label %L18, label %L19
L18:
  %t24 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t22, i64 %t24)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t25 = load i64, ptr %m0, align 8
  ret i64 %t25
}

define private void @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v108 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define private void @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?b@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v107 = alloca [4 x i8], align 4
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
  call void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 3, ptr %m4, align 4
  %t3 = getelementptr inbounds i8, ptr %m4, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__1")
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m4)
  br label %L2
L10:
  %t8 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m4)
  store i32 %t8, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v107, ptr align 4 %m3, i64 4, i1 false)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m4)
  %t9 = call i32 @"lambda.0"(ptr %v107)
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t9)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t11 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t11, label %L13, label %L12
L12:
  %t12 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?b@@YA?AUT@@XZ.__await_suspend_wrapper__2") nounwind
  %t13 = call i8 @llvm.coro.suspend(token %t12, i1 true)
  switch i8 %t13, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  %t14 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t15 = icmp ne ptr %t14, null
  br i1 %t15, label %L15, label %L16
L15:
  %t16 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t14, i64 %t16)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t17 = load i64, ptr %m0, align 8
  ret i64 %t17
}

define private void @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?c@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %v110 = alloca i32, align 4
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
  call void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 4, ptr %m3, align 4
  %t3 = getelementptr inbounds i8, ptr %m3, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m3)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__1")
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m3)
  br label %L2
L10:
  %t8 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m3)
  store i32 %t8, ptr %v110, align 4
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m3)
  %t9 = load i32, ptr %v110, align 4
  %t10 = icmp sgt i32 %t9, 1
  br i1 %t10, label %L12, label %L13
L12:
  %t11 = load i32, ptr %v110, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t11)
  br label %L13
L13:
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t13 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t13, label %L15, label %L14
L14:
  %t14 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?c@@YA?AUT@@XZ.__await_suspend_wrapper__2") nounwind
  %t15 = call i8 @llvm.coro.suspend(token %t14, i1 true)
  switch i8 %t15, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  br label %L2
L15:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t16 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L17, label %L18
L17:
  %t18 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t16, i64 %t18)
  br label %L18
L18:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t19 = load i64, ptr %m0, align 8
  ret i64 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %t0 = call i64 @"?a@@YA?AUT@@XZ"()
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  call void @"?go@@YAXUT@@@Z"(i64 %t1)
  %t2 = call i64 @"?b@@YA?AUT@@XZ"()
  store i64 %t2, ptr %m1, align 8
  %t3 = load i64, ptr %m1, align 8
  call void @"?go@@YAXUT@@@Z"(i64 %t3)
  %t4 = call i64 @"?c@@YA?AUT@@XZ"()
  store i64 %t4, ptr %m2, align 8
  %t5 = load i64, ptr %m2, align 8
  call void @"?go@@YAXUT@@@Z"(i64 %t5)
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@T@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@T@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@T@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@T@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v31, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v55, align 8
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

define linkonce_odr dso_local zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

$"?await_ready@?$Aw@H@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v81, align 8
  ret void
}

$"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Aw@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Aw@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?await_resume@?$Aw@H@@QEAAHXZ" = comdat any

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

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 1, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@T@@@std@@SA?AU12@AEAUpromise_type@T@@@Z" = comdat any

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

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"D \00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.6 = private unnamed_addr constant [6 x i8] c"~A%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

