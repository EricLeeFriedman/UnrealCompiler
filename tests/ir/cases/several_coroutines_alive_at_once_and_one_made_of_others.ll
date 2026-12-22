target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local void @"?fib@@YA?AUGen@@HH@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v99 = alloca i32, align 4
  %v100 = alloca i32, align 4
  %v102 = alloca i32, align 4
  store i32 %a0, ptr %v99, align 4
  store i32 %a1, ptr %v100, align 4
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
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t3 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  br label %L9
L9:
  br label %L10
L10:
  %t5 = load i32, ptr %v99, align 4
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m4, i32 %t5)
  %t6 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t6, label %L14, label %L13
L13:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m5, i64 8, i1 false)
  %t9 = load i64, ptr %m6, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m4, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 false)
  switch i8 %t10, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  %t11 = load i32, ptr %v99, align 4
  %t12 = load i32, ptr %v100, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v102, align 4
  %t14 = load i32, ptr %v100, align 4
  store i32 %t14, ptr %v99, align 4
  %t15 = load i32, ptr %v102, align 4
  store i32 %t15, ptr %v100, align 4
  br label %L11
L11:
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m7)
  %t16 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t16, label %L17, label %L16
L16:
  %t17 = call token @llvm.coro.save(ptr null)
  %t18 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t18, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t19 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t19)
  %t20 = call i8 @llvm.coro.suspend(token %t17, i1 true)
  switch i8 %t20, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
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

define dso_local void @"?take@@YA?AUGen@@U1@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca i32, align 4
  store ptr %a0, ptr %v103, align 8
  store i32 %a1, ptr %v104, align 4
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
  %t0 = call ptr @"??0Gen@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v103, align 8
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t1 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t4 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  br label %L9
L9:
  %t6 = load i32, ptr %v104, align 4
  %t7 = add nsw i32 %t6, -1
  store i32 %t7, ptr %v104, align 4
  %t8 = icmp sgt i32 %t6, 0
  br i1 %t8, label %L12, label %L13
L12:
  %t9 = load ptr, ptr %v103, align 8
  %t10 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %t9)
  br label %L13
L13:
  %t11 = phi i1 [ false, %L9 ], [ %t10, %L12 ]
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load ptr, ptr %v103, align 8
  %t13 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %t12)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m5, i32 %t13)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t14, label %L15, label %L14
L14:
  %t15 = call token @llvm.coro.save(ptr null)
  %t16 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t16, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t17 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t17)
  %t18 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t18, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  br label %L2
L15:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L9
L11:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t19 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t19, label %L18, label %L17
L17:
  %t20 = call token @llvm.coro.save(ptr null)
  %t21 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t21, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t22 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t22)
  %t23 = call i8 @llvm.coro.suspend(token %t20, i1 true)
  switch i8 %t23, label %L3 [
    i8 0, label %L18
    i8 1, label %L19
  ]
L19:
  br label %L2
L18:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  call void @"??1Gen@@QEAA@XZ"(ptr %m1)
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L20, label %L21
L20:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L21
L21:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L23, label %L22
L22:
  call void @"??1Gen@@QEAA@XZ"(ptr %a0)
  br label %L23
L23:
  ret void
}

define dso_local void @"?inter@@YA?AUGen@@U1@0@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %v106 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v109 = alloca i8, align 1
  %v110 = alloca i8, align 1
  store ptr %a0, ptr %v106, align 8
  store ptr %a1, ptr %v107, align 8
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
  %t0 = call ptr @"??0Gen@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v106, align 8
  %t1 = call ptr @"??0Gen@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %a1)
  store ptr %m2, ptr %v107, align 8
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m3)
  %t2 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  %t4 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t4, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 8, i1 false)
  %t5 = load i64, ptr %m5, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m3, i64 %t5)
  %t6 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t6, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t7 = zext i1 true to i8
  store i8 %t7, ptr %v109, align 1
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %v110, align 1
  br label %L9
L9:
  %t9 = load i8, ptr %v109, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L13, label %L12
L12:
  %t11 = load i8, ptr %v110, align 1
  %t12 = trunc i8 %t11 to i1
  br label %L13
L13:
  %t13 = phi i1 [ true, %L9 ], [ %t12, %L12 ]
  br i1 %t13, label %L10, label %L11
L10:
  %t14 = load i8, ptr %v109, align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L14, label %L15
L14:
  %t16 = load ptr, ptr %v106, align 8
  %t17 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %t16)
  %t18 = zext i1 %t17 to i8
  store i8 %t18, ptr %v109, align 1
  %t19 = load i8, ptr %v109, align 1
  %t20 = trunc i8 %t19 to i1
  br label %L15
L15:
  %t21 = phi i1 [ false, %L10 ], [ %t20, %L14 ]
  br i1 %t21, label %L16, label %L17
L16:
  %t22 = load ptr, ptr %v106, align 8
  %t23 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %t22)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m6, i32 %t23)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t24, label %L19, label %L18
L18:
  %t25 = call token @llvm.coro.save(ptr null)
  %t26 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t26, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t27 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t27)
  %t28 = call i8 @llvm.coro.suspend(token %t25, i1 false)
  switch i8 %t28, label %L3 [
    i8 0, label %L19
    i8 1, label %L20
  ]
L20:
  br label %L2
L19:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L17
L17:
  %t29 = load i8, ptr %v110, align 1
  %t30 = trunc i8 %t29 to i1
  br i1 %t30, label %L21, label %L22
L21:
  %t31 = load ptr, ptr %v107, align 8
  %t32 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %t31)
  %t33 = zext i1 %t32 to i8
  store i8 %t33, ptr %v110, align 1
  %t34 = load i8, ptr %v110, align 1
  %t35 = trunc i8 %t34 to i1
  br label %L22
L22:
  %t36 = phi i1 [ false, %L17 ], [ %t35, %L21 ]
  br i1 %t36, label %L23, label %L24
L23:
  %t37 = load ptr, ptr %v107, align 8
  %t38 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %t37)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m9, i32 %t38)
  %t39 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t39, label %L26, label %L25
L25:
  %t40 = call token @llvm.coro.save(ptr null)
  %t41 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t41, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t42 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t42)
  %t43 = call i8 @llvm.coro.suspend(token %t40, i1 false)
  switch i8 %t43, label %L3 [
    i8 0, label %L26
    i8 1, label %L27
  ]
L27:
  br label %L2
L26:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m9)
  br label %L24
L24:
  br label %L9
L11:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m12)
  %t44 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m12)
  br i1 %t44, label %L29, label %L28
L28:
  %t45 = call token @llvm.coro.save(ptr null)
  %t46 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t46, ptr %m13, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m13, i64 8, i1 false)
  %t47 = load i64, ptr %m14, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m12, i64 %t47)
  %t48 = call i8 @llvm.coro.suspend(token %t45, i1 true)
  switch i8 %t48, label %L3 [
    i8 0, label %L29
    i8 1, label %L30
  ]
L30:
  br label %L2
L29:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m12)
  br label %L2
L2:
  call void @"??1Gen@@QEAA@XZ"(ptr %m1)
  call void @"??1Gen@@QEAA@XZ"(ptr %m2)
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L31, label %L32
L31:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L32
L32:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L34, label %L33
L33:
  call void @"??1Gen@@QEAA@XZ"(ptr %a1)
  call void @"??1Gen@@QEAA@XZ"(ptr %a0)
  br label %L34
L34:
  ret void
}

define dso_local void @"?tree@@YA?AUGen@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %v111 = alloca i32, align 4
  %v113 = alloca [8 x i8], align 8
  %v114 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v111, align 4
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
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t3 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t5 = load i32, ptr %v111, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L9, label %L10
L9:
  %t7 = load i32, ptr %v111, align 4
  %t8 = sub nsw i32 %t7, 1
  call void @"?tree@@YA?AUGen@@H@Z"(ptr sret([8 x i8]) align 8 %v113, i32 %t8)
  br label %L11
L11:
  %t9 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v113)
  br i1 %t9, label %L12, label %L13
L12:
  %t10 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v113)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m4, i32 %t10)
  %t11 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t11, label %L15, label %L14
L14:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t13, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m5, i64 8, i1 false)
  %t14 = load i64, ptr %m6, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m4, i64 %t14)
  %t15 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  call void @"??1Gen@@QEAA@XZ"(ptr %v113)
  br label %L2
L15:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L11
L13:
  %t16 = load i32, ptr %v111, align 4
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m7, i32 %t16)
  %t17 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t17, label %L18, label %L17
L17:
  %t18 = call token @llvm.coro.save(ptr null)
  %t19 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t19, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t20 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t20)
  %t21 = call i8 @llvm.coro.suspend(token %t18, i1 false)
  switch i8 %t21, label %L3 [
    i8 0, label %L18
    i8 1, label %L19
  ]
L19:
  call void @"??1Gen@@QEAA@XZ"(ptr %v113)
  br label %L2
L18:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  %t22 = load i32, ptr %v111, align 4
  %t23 = sub nsw i32 %t22, 1
  call void @"?tree@@YA?AUGen@@H@Z"(ptr sret([8 x i8]) align 8 %v114, i32 %t23)
  br label %L20
L20:
  %t24 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v114)
  br i1 %t24, label %L21, label %L22
L21:
  %t25 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v114)
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m10, i32 %t25)
  %t26 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m10)
  br i1 %t26, label %L24, label %L23
L23:
  %t27 = call token @llvm.coro.save(ptr null)
  %t28 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t28, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m11, i64 8, i1 false)
  %t29 = load i64, ptr %m12, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m10, i64 %t29)
  %t30 = call i8 @llvm.coro.suspend(token %t27, i1 false)
  switch i8 %t30, label %L3 [
    i8 0, label %L24
    i8 1, label %L25
  ]
L25:
  call void @"??1Gen@@QEAA@XZ"(ptr %v114)
  call void @"??1Gen@@QEAA@XZ"(ptr %v113)
  br label %L2
L24:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m10)
  br label %L20
L22:
  call void @"??1Gen@@QEAA@XZ"(ptr %v114)
  call void @"??1Gen@@QEAA@XZ"(ptr %v113)
  br label %L10
L10:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m13)
  %t31 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m13)
  br i1 %t31, label %L27, label %L26
L26:
  %t32 = call token @llvm.coro.save(ptr null)
  %t33 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t33, ptr %m14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m14, i64 8, i1 false)
  %t34 = load i64, ptr %m15, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m13, i64 %t34)
  %t35 = call i8 @llvm.coro.suspend(token %t32, i1 true)
  switch i8 %t35, label %L3 [
    i8 0, label %L27
    i8 1, label %L28
  ]
L28:
  br label %L2
L27:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m13)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L29, label %L30
L29:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L30
L30:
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
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v116 = alloca [8 x i8], align 8
  %v117 = alloca [8 x i8], align 8
  call void @"?fib@@YA?AUGen@@HH@Z"(ptr sret([8 x i8]) align 8 %m1, i32 0, i32 1)
  call void @"?take@@YA?AUGen@@U1@H@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %m1, i32 10)
  call void @"?fib@@YA?AUGen@@HH@Z"(ptr sret([8 x i8]) align 8 %m4, i32 3, i32 5)
  call void @"?take@@YA?AUGen@@U1@H@Z"(ptr sret([8 x i8]) align 8 %m3, ptr %m4, i32 4)
  call void @"?tree@@YA?AUGen@@H@Z"(ptr sret([8 x i8]) align 8 %m5, i32 4)
  call void @"?inter@@YA?AUGen@@U1@0@Z"(ptr sret([8 x i8]) align 8 %m2, ptr %m3, ptr %m5)
  call void @"?inter@@YA?AUGen@@U1@0@Z"(ptr sret([8 x i8]) align 8 %v116, ptr %m0, ptr %m2)
  call void @"?tree@@YA?AUGen@@H@Z"(ptr sret([8 x i8]) align 8 %v117, i32 5)
  br label %L1
L1:
  %t0 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v116)
  br i1 %t0, label %L2, label %L3
L2:
  %t1 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v116)
  %t2 = sext i32 %t1 to i64
  call void @"?note@@YAX_K@Z"(i64 %t2)
  %t3 = call zeroext i1 @"?next@Gen@@QEAA_NXZ"(ptr %v117)
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = call i32 @"?get@Gen@@QEAAHXZ"(ptr %v117)
  %t5 = sext i32 %t4 to i64
  call void @"?note@@YAX_K@Z"(i64 %t5)
  br label %L5
L5:
  br label %L1
L3:
  %t6 = call i32 @"?finish@@YAHXZ"()
  call void @"??1Gen@@QEAA@XZ"(ptr %v117)
  call void @"??1Gen@@QEAA@XZ"(ptr %v116)
  ret i32 %t6
}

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

define linkonce_odr dso_local ptr @"??0Gen@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v91, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 8, i1 false)
  %t3 = load ptr, ptr %v91, align 8
  store ptr null, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Gen@@QEAA@$$QEAU0@@Z" = comdat any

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

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

