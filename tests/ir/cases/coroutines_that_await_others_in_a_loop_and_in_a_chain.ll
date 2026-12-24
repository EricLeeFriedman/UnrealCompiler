target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local void @"?one@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v135 = alloca i32, align 4
  store i32 %a0, ptr %v135, align 4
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
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @"?get_return_object@promise_type@?$Task@H@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@?$Task@H@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t6 = load i32, ptr %v135, align 4
  %t7 = and i32 %t6, 3
  call void @"?return_value@promise_type@?$Task@H@@QEAAXH@Z"(ptr %m0, i32 %t7)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@H@@QEAA?AUFinal@12@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m4)
  %t8 = call zeroext i1 @"?await_ready@Final@promise_type@?$Task@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t11 = load i64, ptr %m7, align 8
  call void @"?await_suspend@Final@promise_type@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@H@@@5@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t11)
  %t12 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t12)
  %t13 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t13, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@Final@promise_type@?$Task@H@@QEAAXXZ"(ptr %m4)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L12, label %L13
L12:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local void @"?vec@@YA?AU?$Task@UVec@@@@N@Z"(ptr sret([8 x i8]) align 8 %ret, double %a0) presplitcoroutine {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [24 x i8], align 8
  %m9 = alloca [24 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [8 x i8], align 8
  %v137 = alloca double, align 8
  %v139 = alloca i32, align 4
  store double %a0, ptr %v137, align 8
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
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 24
  store ptr null, ptr %t0, align 8
  call void @"?get_return_object@promise_type@?$Task@UVec@@@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@?$Task@UVec@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t6 = load double, ptr %v137, align 8
  %t7 = fptosi double %t6 to i32
  call void @"?one@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m4, i32 %t7)
  %t8 = call zeroext i1 @"?await_ready@?$Task@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t11 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t11)
  %t12 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t12)
  %t13 = call i8 @llvm.coro.suspend(token %t9, i1 false)
  switch i8 %t13, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  br label %L2
L10:
  %t14 = call i32 @"?await_resume@?$Task@H@@QEAAHXZ"(ptr %m4)
  store i32 %t14, ptr %v139, align 4
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  call void @llvm.memset.p0.i64(ptr align 8 %m8, i8 0, i64 24, i1 false)
  %t15 = load double, ptr %v137, align 8
  store double %t15, ptr %m8, align 8
  %t16 = getelementptr inbounds i8, ptr %m8, i64 8
  %t17 = load double, ptr %v137, align 8
  %t18 = load i32, ptr %v139, align 4
  %t19 = sitofp i32 %t18 to double
  %t20 = fadd double %t17, %t19
  store double %t20, ptr %t16, align 8
  %t21 = getelementptr inbounds i8, ptr %m8, i64 16
  %t22 = load double, ptr %v137, align 8
  %t23 = sitofp i32 2 to double
  %t24 = fmul double %t22, %t23
  store double %t24, ptr %t21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 24, i1 false)
  call void @"?return_value@promise_type@?$Task@UVec@@@@QEAAXUVec@@@Z"(ptr %m0, ptr %m9)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UVec@@@@QEAA?AUFinal@12@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m10)
  %t25 = call zeroext i1 @"?await_ready@Final@promise_type@?$Task@UVec@@@@QEAA_NXZ"(ptr %m10)
  br i1 %t25, label %L13, label %L12
L12:
  %t26 = call token @llvm.coro.save(ptr null)
  %t27 = call i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t27, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m13, ptr align 8 %m11, i64 8, i1 false)
  %t28 = load i64, ptr %m13, align 8
  call void @"?await_suspend@Final@promise_type@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@5@@Z"(ptr %m10, ptr sret([8 x i8]) align 8 %m12, i64 %t28)
  %t29 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m12)
  call void @llvm.coro.resume(ptr %t29)
  %t30 = call i8 @llvm.coro.suspend(token %t26, i1 true)
  switch i8 %t30, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@Final@promise_type@?$Task@UVec@@@@QEAAXXZ"(ptr %m10)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L15, label %L16
L15:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local void @"?loop@@YA?AU?$Task@_J@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v140 = alloca i32, align 4
  %v142 = alloca i64, align 8
  %v143 = alloca i32, align 4
  store i32 %a0, ptr %v140, align 4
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
  store i64 0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t6 = sext i32 0 to i64
  store i64 %t6, ptr %v142, align 8
  store i32 0, ptr %v143, align 4
  br label %L9
L9:
  %t7 = load i32, ptr %v143, align 4
  %t8 = load i32, ptr %v140, align 4
  %t9 = icmp slt i32 %t7, %t8
  br i1 %t9, label %L10, label %L12
L10:
  %t10 = load i32, ptr %v143, align 4
  call void @"?one@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m4, i32 %t10)
  %t11 = call zeroext i1 @"?await_ready@?$Task@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t11, label %L14, label %L13
L13:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t13, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t14 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t14)
  %t15 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t15)
  %t16 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  br label %L2
L14:
  %t17 = call i32 @"?await_resume@?$Task@H@@QEAAHXZ"(ptr %m4)
  %t18 = load i64, ptr %v142, align 8
  %t19 = sext i32 %t17 to i64
  %t20 = add nsw i64 %t18, %t19
  store i64 %t20, ptr %v142, align 8
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  br label %L11
L11:
  %t21 = load i32, ptr %v143, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v143, align 4
  br label %L9
L12:
  %t23 = load i64, ptr %v142, align 8
  call void @"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z"(ptr %m0, i64 %t23)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@_J@@QEAA?AUFinal@12@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t24 = call zeroext i1 @"?await_ready@Final@promise_type@?$Task@_J@@QEAA_NXZ"(ptr %m8)
  br i1 %t24, label %L17, label %L16
L16:
  %t25 = call token @llvm.coro.save(ptr null)
  %t26 = call i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t26, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 8, i1 false)
  %t27 = load i64, ptr %m11, align 8
  call void @"?await_suspend@Final@promise_type@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@_J@@@5@@Z"(ptr %m8, ptr sret([8 x i8]) align 8 %m10, i64 %t27)
  %t28 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m10)
  call void @llvm.coro.resume(ptr %t28)
  %t29 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t29, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@Final@promise_type@?$Task@_J@@QEAAXXZ"(ptr %m8)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L19, label %L20
L19:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local void @"?deep@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v144 = alloca i32, align 4
  %v146 = alloca [16 x i8], align 8
  %v147 = alloca i32, align 4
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
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @"?get_return_object@promise_type@?$Task@H@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@?$Task@H@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t6 = load i32, ptr %v144, align 4
  %t7 = icmp ne i32 %t6, 0
  %t8 = xor i1 %t7, true
  br i1 %t8, label %L9, label %L10
L9:
  call void @"?return_value@promise_type@?$Task@H@@QEAAXH@Z"(ptr %m0, i32 1)
  br label %L1
L10:
  %t9 = load i32, ptr %v144, align 4
  %t10 = and i32 %t9, 7
  %t11 = call ptr @"??0Noisy@@QEAA@H@Z"(ptr %v146, i32 %t10)
  %t12 = load i32, ptr %v144, align 4
  %t13 = sub nsw i32 %t12, 1
  call void @"?deep@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m4, i32 %t13)
  %t14 = call zeroext i1 @"?await_ready@?$Task@H@@QEAA_NXZ"(ptr %m4)
  br i1 %t14, label %L12, label %L11
L11:
  %t15 = call token @llvm.coro.save(ptr null)
  %t16 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t16, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t17 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t17)
  %t18 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t18)
  %t19 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t19, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v146)
  br label %L2
L12:
  %t20 = call i32 @"?await_resume@?$Task@H@@QEAAHXZ"(ptr %m4)
  store i32 %t20, ptr %v147, align 4
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m4)
  %t21 = load i32, ptr %v147, align 4
  %t22 = load i32, ptr %v146, align 4
  %t23 = add nsw i32 %t21, %t22
  call void @"?return_value@promise_type@?$Task@H@@QEAAXH@Z"(ptr %m0, i32 %t23)
  call void @"??1Noisy@@QEAA@XZ"(ptr %v146)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@H@@QEAA?AUFinal@12@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t24 = call zeroext i1 @"?await_ready@Final@promise_type@?$Task@H@@QEAA_NXZ"(ptr %m8)
  br i1 %t24, label %L15, label %L14
L14:
  %t25 = call token @llvm.coro.save(ptr null)
  %t26 = call i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t26, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 8, i1 false)
  %t27 = load i64, ptr %m11, align 8
  call void @"?await_suspend@Final@promise_type@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@H@@@5@@Z"(ptr %m8, ptr sret([8 x i8]) align 8 %m10, i64 %t27)
  %t28 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m10)
  call void @llvm.coro.resume(ptr %t28)
  %t29 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t29, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  br label %L2
L15:
  call void @"?await_resume@Final@promise_type@?$Task@H@@QEAAXXZ"(ptr %m8)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L17, label %L18
L17:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L18
L18:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local void @"?both@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [24 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [8 x i8], align 8
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  %v150 = alloca [24 x i8], align 8
  %v151 = alloca i64, align 8
  store i32 %a0, ptr %v148, align 4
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
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @"?get_return_object@promise_type@?$Task@H@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@?$Task@H@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t6 = load i32, ptr %v148, align 4
  %t7 = sitofp i32 %t6 to double
  call void @"?vec@@YA?AU?$Task@UVec@@@@N@Z"(ptr sret([8 x i8]) align 8 %m4, double %t7)
  %t8 = call zeroext i1 @"?await_ready@?$Task@UVec@@@@QEAA_NXZ"(ptr %m4)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t11 = load i64, ptr %m7, align 8
  call void @"?await_suspend@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t11)
  %t12 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t12)
  %t13 = call i8 @llvm.coro.suspend(token %t9, i1 false)
  switch i8 %t13, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1?$Task@UVec@@@@QEAA@XZ"(ptr %m4)
  br label %L2
L10:
  call void @"?await_resume@?$Task@UVec@@@@QEAA?AUVec@@XZ"(ptr %m4, ptr sret([24 x i8]) align 8 %m8)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v150, ptr align 8 %m8, i64 24, i1 false)
  call void @"??1?$Task@UVec@@@@QEAA@XZ"(ptr %m4)
  call void @"?loop@@YA?AU?$Task@_J@@H@Z"(ptr sret([8 x i8]) align 8 %m9, i32 100)
  %t14 = call zeroext i1 @"?await_ready@?$Task@_J@@QEAA_NXZ"(ptr %m9)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  %t16 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t16, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m10, i64 8, i1 false)
  %t17 = load i64, ptr %m12, align 8
  call void @"?await_suspend@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m9, ptr sret([8 x i8]) align 8 %m11, i64 %t17)
  %t18 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m11)
  call void @llvm.coro.resume(ptr %t18)
  %t19 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t19, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  call void @"??1?$Task@_J@@QEAA@XZ"(ptr %m9)
  br label %L2
L13:
  %t20 = call i64 @"?await_resume@?$Task@_J@@QEAA_JXZ"(ptr %m9)
  call void @"?deep@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m13, i32 20)
  %t21 = call zeroext i1 @"?await_ready@?$Task@H@@QEAA_NXZ"(ptr %m13)
  br i1 %t21, label %L16, label %L15
L15:
  %t22 = call token @llvm.coro.save(ptr null)
  %t23 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t23, ptr %m14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m14, i64 8, i1 false)
  %t24 = load i64, ptr %m16, align 8
  call void @"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %m13, ptr sret([8 x i8]) align 8 %m15, i64 %t24)
  %t25 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m15)
  call void @llvm.coro.resume(ptr %t25)
  %t26 = call i8 @llvm.coro.suspend(token %t22, i1 false)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m13)
  call void @"??1?$Task@_J@@QEAA@XZ"(ptr %m9)
  br label %L2
L16:
  %t27 = call i32 @"?await_resume@?$Task@H@@QEAAHXZ"(ptr %m13)
  %t28 = sext i32 %t27 to i64
  %t29 = add nsw i64 %t20, %t28
  store i64 %t29, ptr %v151, align 8
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m13)
  call void @"??1?$Task@_J@@QEAA@XZ"(ptr %m9)
  %t30 = load double, ptr %v150, align 8
  %t31 = getelementptr inbounds i8, ptr %v150, i64 8
  %t32 = load double, ptr %t31, align 8
  %t33 = getelementptr inbounds i8, ptr %v150, i64 16
  %t34 = load double, ptr %t33, align 8
  %t35 = fmul double %t32, %t34
  %t36 = fadd double %t30, %t35
  %t37 = fptosi double %t36 to i32
  %t38 = load i64, ptr %v151, align 8
  %t39 = trunc i64 %t38 to i32
  %t40 = add nsw i32 %t37, %t39
  call void @"?return_value@promise_type@?$Task@H@@QEAAXH@Z"(ptr %m0, i32 %t40)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@H@@QEAA?AUFinal@12@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m17)
  %t41 = call zeroext i1 @"?await_ready@Final@promise_type@?$Task@H@@QEAA_NXZ"(ptr %m17)
  br i1 %t41, label %L19, label %L18
L18:
  %t42 = call token @llvm.coro.save(ptr null)
  %t43 = call i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t43, ptr %m18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m20, ptr align 8 %m18, i64 8, i1 false)
  %t44 = load i64, ptr %m20, align 8
  call void @"?await_suspend@Final@promise_type@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@H@@@5@@Z"(ptr %m17, ptr sret([8 x i8]) align 8 %m19, i64 %t44)
  %t45 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m19)
  call void @llvm.coro.resume(ptr %t45)
  %t46 = call i8 @llvm.coro.suspend(token %t42, i1 true)
  switch i8 %t46, label %L3 [
    i8 0, label %L19
    i8 1, label %L20
  ]
L20:
  br label %L2
L19:
  call void @"?await_resume@Final@promise_type@?$Task@H@@QEAAXXZ"(ptr %m17)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L21, label %L22
L21:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L22
L22:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  call void @"?loop@@YA?AU?$Task@_J@@H@Z"(ptr sret([8 x i8]) align 8 %m0, i32 2000)
  %t0 = call i64 @"?start@?$Task@_J@@QEAA_JXZ"(ptr %m0)
  call void @"?note@@YAX_K@Z"(i64 %t0)
  call void @"??1?$Task@_J@@QEAA@XZ"(ptr %m0)
  call void @"?deep@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m1, i32 500)
  %t1 = call i32 @"?start@?$Task@H@@QEAAHXZ"(ptr %m1)
  %t2 = sext i32 %t1 to i64
  call void @"?note@@YAX_K@Z"(i64 %t2)
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m1)
  call void @"?both@@YA?AU?$Task@H@@H@Z"(ptr sret([8 x i8]) align 8 %m2, i32 5)
  %t3 = call i32 @"?start@?$Task@H@@QEAAHXZ"(ptr %m2)
  %t4 = sext i32 %t3 to i64
  call void @"?note@@YAX_K@Z"(i64 %t4)
  call void @"??1?$Task@H@@QEAA@XZ"(ptr %m2)
  %t5 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t5
}

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@H@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@AEAUpromise_type@?$Task@H@@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0?$Task@H@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@H@@@std@@@Z"(ptr %ret, i64 %t2)
  ret void
}

$"?get_return_object@promise_type@?$Task@H@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@H@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@H@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v116, align 4
  %t0 = load i32, ptr %v116, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?return_value@promise_type@?$Task@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@H@@QEAA?AUFinal@12@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@H@@QEAA?AUFinal@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Final@promise_type@?$Task@H@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Final@promise_type@?$Task@H@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  store ptr null, ptr %v47, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v47, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Final@promise_type@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@H@@@5@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %v113)
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"?await_suspend@Final@promise_type@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@H@@@5@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Final@promise_type@?$Task@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Final@promise_type@?$Task@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@UVec@@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UVec@@@@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0?$Task@UVec@@@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@@Z"(ptr %ret, i64 %t2)
  ret void
}

$"?get_return_object@promise_type@?$Task@UVec@@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@UVec@@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@UVec@@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@?$Task@H@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@?$Task@H@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v126 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %v126, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??B?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %t3, ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"?await_suspend@?$Task@H@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Task@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Task@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@?$Task@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?await_resume@?$Task@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@UVec@@@@QEAAXUVec@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %v116, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t0, i64 24, i1 false)
  ret void
}

$"?return_value@promise_type@?$Task@UVec@@@@QEAAXUVec@@@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@UVec@@@@QEAA?AUFinal@12@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@UVec@@@@QEAA?AUFinal@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Final@promise_type@?$Task@UVec@@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Final@promise_type@?$Task@UVec@@@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  store ptr null, ptr %v47, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v47, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Final@promise_type@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@5@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAAEAUpromise_type@?$Task@UVec@@@@XZ"(ptr %v113)
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"?await_suspend@Final@promise_type@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@5@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@Final@promise_type@?$Task@UVec@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Final@promise_type@?$Task@UVec@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0?$Task@_J@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@@Z"(ptr %ret, i64 %t2)
  ret void
}

$"?get_return_object@promise_type@?$Task@_J@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@_J@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v116, align 8
  %t0 = load i64, ptr %v116, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i64 %t0, ptr %t1, align 8
  ret void
}

$"?return_value@promise_type@?$Task@_J@@QEAAX_J@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@_J@@QEAA?AUFinal@12@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@_J@@QEAA?AUFinal@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Final@promise_type@?$Task@_J@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Final@promise_type@?$Task@_J@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v38, align 8
  store ptr null, ptr %v47, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %v47, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v47, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Final@promise_type@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@_J@@@5@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %v113)
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 8, i1 false)
  ret void
}

$"?await_suspend@Final@promise_type@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@Upromise_type@?$Task@_J@@@5@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@Final@promise_type@?$Task@_J@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Final@promise_type@?$Task@_J@@QEAAXXZ" = comdat any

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

define linkonce_odr dso_local zeroext i1 @"?await_ready@?$Task@UVec@@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@?$Task@UVec@@@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v126 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAAEAUpromise_type@?$Task@UVec@@@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %v126, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??B?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %t3, ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"?await_suspend@?$Task@UVec@@@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Task@UVec@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Task@UVec@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@?$Task@UVec@@@@QEAA?AUVec@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAAEAUpromise_type@?$Task@UVec@@@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t1, i64 24, i1 false)
  ret void
}

$"?await_resume@?$Task@UVec@@@@QEAA?AUVec@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@?$Task@_J@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@?$Task@_J@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v126 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %v126, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??B?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %t3, ptr sret([8 x i8]) align 8 %ret)
  ret void
}

$"?await_suspend@?$Task@_J@@QEAA?AU?$coroutine_handle@X@std@@U23@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Task@_J@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Task@_J@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?await_resume@?$Task@_J@@QEAA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %t0)
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?await_resume@?$Task@_J@@QEAA_JXZ" = comdat any

define linkonce_odr dso_local i64 @"?start@?$Task@_J@@QEAA_JXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @llvm.coro.noop()
  %t1 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t4, ptr align 8 %m0, i64 8, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ"(ptr %t5)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %t6)
  %t8 = load i64, ptr %t7, align 8
  ret i64 %t8
}

$"?start@?$Task@_J@@QEAA_JXZ" = comdat any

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

define linkonce_odr dso_local i32 @"?start@?$Task@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @llvm.coro.noop()
  %t1 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t0)
  store i64 %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t4, ptr align 8 %m0, i64 8, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ"(ptr %t5)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

$"?start@?$Task@H@@QEAAHXZ" = comdat any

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

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@AEAUpromise_type@?$Task@H@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 8, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@SA?AU12@AEAUpromise_type@?$Task@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Task@H@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@H@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v120, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Task@H@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@H@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAAEAUpromise_type@?$Task@H@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UVec@@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 8, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@SA?AU12@AEAUpromise_type@?$Task@UVec@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Task@UVec@@@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v120, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Task@UVec@@@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t1)
  store i64 %t2, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAAEAUpromise_type@?$Task@UVec@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAAEAUpromise_type@?$Task@UVec@@@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 8, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@SA?AU12@AEAUpromise_type@?$Task@_J@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Task@_J@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v120, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v120, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Task@_J@@QEAA@U?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAAEAUpromise_type@?$Task@_J@@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t1)
  store i64 %t2, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$Task@UVec@@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t1)
  store i64 %t2, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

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

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@?$Task@_J@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@?$Task@H@@@std@@QEBAXXZ" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.noop()

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

