target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = internal global i32 0, align 4

@"?result@@3HA" = internal global i32 0, align 4

define dso_local i64 @"?pair@@YA?AU?$Task@UPair@@@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v93, align 4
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
  call void @"?get_return_object@promise_type@?$Task@UPair@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v93, align 4
  store i32 %t5, ptr %m5, align 4
  %t6 = getelementptr inbounds i8, ptr %m5, i64 4
  %t7 = load i32, ptr %v93, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %m5, i64 8, i1 false)
  %t9 = load i64, ptr %m6, align 4
  call void @"?return_value@promise_type@?$Task@UPair@@@@QEAAXUPair@@@Z"(ptr %m1, i64 %t9)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m7)
  %t10 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t10, label %L10, label %L9
L9:
  %t11 = call token @llvm.coro.save(ptr null)
  %t12 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t12, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t13 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t13)
  %t14 = call i8 @llvm.coro.suspend(token %t11, i1 true)
  switch i8 %t14, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  br label %L2
L2:
  %t15 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L12, label %L13
L12:
  %t17 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t15, i64 %t17)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t18 = load i64, ptr %m0, align 8
  ret i64 %t18
}

define dso_local i64 @"?nothing@@YA?AU?$Task@UPair@@@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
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
  call void @"?get_return_object@promise_type@?$Task@UPair@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %m5, i64 8, i1 false)
  %t5 = load i64, ptr %m6, align 4
  call void @"?return_value@promise_type@?$Task@UPair@@@@QEAAXUPair@@@Z"(ptr %m1, i64 %t5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m7)
  %t6 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t9 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  br label %L2
L2:
  %t11 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L12, label %L13
L12:
  %t13 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t11, i64 %t13)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t14 = load i64, ptr %m0, align 8
  ret i64 %t14
}

define dso_local i64 @"?held@@YA?AU?$Task@UHeld@@@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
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
  call void @"?get_return_object@promise_type@?$Task@UHeld@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  %t5 = load i32, ptr %v96, align 4
  %t6 = call ptr @"??0Held@@QEAA@H@Z"(ptr %m5, i32 %t5)
  %t7 = call ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %m6, ptr %m5)
  call void @"?return_value@promise_type@?$Task@UHeld@@@@QEAAXUHeld@@@Z"(ptr %m1, ptr %m6)
  call void @"??1Held@@QEAA@XZ"(ptr %m5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m7)
  %t8 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t11 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t11)
  %t12 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  br label %L2
L2:
  %t13 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L12, label %L13
L12:
  %t15 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t13, i64 %t15)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t16 = load i64, ptr %m0, align 8
  ret i64 %t16
}

define dso_local i64 @"?number@@YA?AU?$Task@_J@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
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
  call void @"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  %t5 = load i32, ptr %v98, align 4
  %t6 = sext i32 %t5 to i64
  store i64 %t6, ptr %m5, align 8
  %t7 = load i64, ptr %m5, align 8
  call void @"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z"(ptr %m1, i64 %t7)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t8 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t11 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t11)
  %t12 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L2
L2:
  %t13 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L12, label %L13
L12:
  %t15 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t13, i64 %t15)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t16 = load i64, ptr %m0, align 8
  ret i64 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %t0 = call i64 @"?pair@@YA?AU?$Task@UPair@@@@H@Z"(i32 2)
  store i64 %t0, ptr %m0, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@QEBAXXZ"(ptr %m0)
  %t1 = call i64 @"?nothing@@YA?AU?$Task@UPair@@@@XZ"()
  store i64 %t1, ptr %m1, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@QEBAXXZ"(ptr %m1)
  %t2 = call i64 @"?held@@YA?AU?$Task@UHeld@@@@H@Z"(i32 7)
  store i64 %t2, ptr %m2, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@QEBAXXZ"(ptr %m2)
  %t3 = call i64 @"?number@@YA?AU?$Task@_J@@H@Z"(i32 9)
  store i64 %t3, ptr %m3, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ"(ptr %m3)
  %t4 = load i32, ptr @"?result@@3HA", align 4
  %t5 = load i32, ptr @"?live@@3HA", align 4
  %t6 = mul nsw i32 %t5, 1000000000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@UPair@@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UPair@@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$Task@UPair@@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@UPair@@@@QEAAXUPair@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v89, align 4
  %t0 = load i32, ptr @"?result@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?value_of@@YAHAEBUPair@@@Z"(ptr %v89)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?result@@3HA", align 4
  ret void
}

$"?return_value@promise_type@?$Task@UPair@@@@QEAAXUPair@@@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@UPair@@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@UHeld@@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UHeld@@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$Task@UHeld@@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v68, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Held@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?live@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?live@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Held@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@UHeld@@@@QEAAXUHeld@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?result@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load ptr, ptr %v89, align 8
  %t3 = call i32 @"?value_of@@YAHAEBUHeld@@@Z"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?result@@3HA", align 4
  call void @"??1Held@@QEAA@XZ"(ptr %a0)
  ret void
}

$"?return_value@promise_type@?$Task@UHeld@@@@QEAAXUHeld@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Held@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Held@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@UHeld@@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v89, align 8
  %t0 = load i32, ptr @"?result@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i64, ptr %v89, align 8
  %t3 = call i32 @"?value_of@@YAH_J@Z"(i64 %t2)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?result@@3HA", align 4
  ret void
}

$"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UPair@@@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UPair@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UPair@@@@@Z" = comdat any

define internal i32 @"?value_of@@YAHAEBUPair@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v74, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UHeld@@@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UHeld@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UHeld@@@@@Z" = comdat any

define internal i32 @"?value_of@@YAHAEBUHeld@@@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z" = comdat any

define internal i32 @"?value_of@@YAH_J@Z"(i64 %a0) {
L0:
  %v78 = alloca i64, align 8
  store i64 %a0, ptr %v78, align 8
  %t0 = load i64, ptr %v78, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.resume(ptr)

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

