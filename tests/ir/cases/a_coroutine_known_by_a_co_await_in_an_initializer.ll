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

define dso_local i64 @"?a@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [8 x i8], align 8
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
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  store i32 1, ptr %m5, align 4
  %t5 = getelementptr inbounds i8, ptr %m5, i64 4
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m5)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t10 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %m5, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m5)
  br label %L2
L10:
  %t12 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m5)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  store i32 2, ptr %m8, align 4
  %t13 = getelementptr inbounds i8, ptr %m8, i64 4
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m8)
  br i1 %t15, label %L13, label %L12
L12:
  %t16 = call token @llvm.coro.save(ptr null)
  %t17 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t17, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t18 = load i64, ptr %m10, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %m8, i64 %t18)
  %t19 = call i8 @llvm.coro.suspend(token %t16, i1 false)
  switch i8 %t19, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m8)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m5)
  br label %L2
L13:
  %t20 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m8)
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t12, %t21
  store i32 %t22, ptr %v105, align 4
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m8)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m5)
  %t23 = load i32, ptr %v105, align 4
  %t24 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t23)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m11)
  %t25 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m11)
  br i1 %t25, label %L16, label %L15
L15:
  %t26 = call token @llvm.coro.save(ptr null)
  %t27 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t27, ptr %m12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m13, ptr align 8 %m12, i64 8, i1 false)
  %t28 = load i64, ptr %m13, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m11, i64 %t28)
  %t29 = call i8 @llvm.coro.suspend(token %t26, i1 true)
  switch i8 %t29, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m11)
  br label %L2
L2:
  %t30 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t31 = icmp ne ptr %t30, null
  br i1 %t31, label %L18, label %L19
L18:
  %t32 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t30, i64 %t32)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t33 = load i64, ptr %m0, align 8
  ret i64 %t33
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

define dso_local i64 @"?b@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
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
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  store i32 3, ptr %m6, align 4
  %t5 = getelementptr inbounds i8, ptr %m6, i64 4
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m6)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t10 = load i64, ptr %m8, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %m6, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m6)
  br label %L2
L10:
  %t12 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m6)
  store i32 %t12, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v107, ptr align 4 %m5, i64 4, i1 false)
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m6)
  %t13 = call i32 @"lambda.0"(ptr %v107)
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t13)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t15 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t15, label %L13, label %L12
L12:
  %t16 = call token @llvm.coro.save(ptr null)
  %t17 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t17, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t18 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t18)
  %t19 = call i8 @llvm.coro.suspend(token %t16, i1 true)
  switch i8 %t19, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m9)
  br label %L2
L2:
  %t20 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L15, label %L16
L15:
  %t22 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t20, i64 %t22)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t23 = load i64, ptr %m0, align 8
  ret i64 %t23
}

define dso_local i64 @"?c@@YA?AUT@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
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
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  store i32 4, ptr %m5, align 4
  %t5 = getelementptr inbounds i8, ptr %m5, i64 4
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = call zeroext i1 @"?await_ready@?$Aw@H@@QEAA_NXZ"(ptr %m5)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t10 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Aw@H@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %m5, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m5)
  br label %L2
L10:
  %t12 = call i32 @"?await_resume@?$Aw@H@@QEAAHXZ"(ptr %m5)
  store i32 %t12, ptr %v110, align 4
  call void @"??1?$Aw@H@@QEAA@XZ"(ptr %m5)
  %t13 = load i32, ptr %v110, align 4
  %t14 = icmp sgt i32 %t13, 1
  br i1 %t14, label %L12, label %L13
L12:
  %t15 = load i32, ptr %v110, align 4
  %t16 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t15)
  br label %L13
L13:
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m8)
  %t17 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t17, label %L15, label %L14
L14:
  %t18 = call token @llvm.coro.save(ptr null)
  %t19 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t19, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t20 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t20)
  %t21 = call i8 @llvm.coro.suspend(token %t18, i1 true)
  switch i8 %t21, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  br label %L2
L15:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  %t22 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t23 = icmp ne ptr %t22, null
  br i1 %t23, label %L17, label %L18
L17:
  %t24 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t22, i64 %t24)
  br label %L18
L18:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t25 = load i64, ptr %m0, align 8
  ret i64 %t25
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

declare void @llvm.coro.resume(ptr)

declare i1 @llvm.coro.done(ptr)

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

