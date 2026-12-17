target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counted@@3HA" = dso_local global i32 0, align 4

@"?freed@@3HA" = dso_local global i32 0, align 4

@"?pool@@3PAEA" = dso_local global [8192 x i8] zeroinitializer, align 1

@"?pool_used@@3_KA" = dso_local global i64 0, align 8

@"?escaped@@3REAXEA" = dso_local global ptr null, align 8

define dso_local i64 @"?with_arena@@YA?AUGen@@UTag@@AEAUArena@@H@Z"(i8 %a0, ptr %a1, i32 %a2) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v110 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  %v112 = alloca i32, align 4
  %v114 = alloca i32, align 4
  store i8 %a0, ptr %v110, align 1
  store ptr %a1, ptr %v111, align 8
  store i32 %a2, ptr %v112, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load i8, ptr %m2, align 1
  %t2 = load i32, ptr %v112, align 4
  %t3 = call ptr @"??2promise_type@Gen@@SAPEAX_KUTag@@AEAUArena@@H@Z"(i64 %coro.size, i8 %t1, ptr %t0, i32 %t2)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t3, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t4 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t4, label %L7, label %L6
L6:
  %t5 = call token @llvm.coro.save(ptr null)
  %t6 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t6, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 8, i1 false)
  %t7 = load i64, ptr %m5, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m3, i64 %t7)
  %t8 = call i8 @llvm.coro.suspend(token %t5, i1 false)
  switch i8 %t8, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  store i32 0, ptr %v114, align 4
  br label %L9
L9:
  %t9 = load i32, ptr %v114, align 4
  %t10 = load i32, ptr %v112, align 4
  %t11 = icmp slt i32 %t9, %t10
  br i1 %t11, label %L10, label %L12
L10:
  %t12 = load i32, ptr %v114, align 4
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m6, i32 %t12)
  %t13 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t13, label %L14, label %L13
L13:
  %t14 = call token @llvm.coro.save(ptr null)
  %t15 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t15, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t16 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t16)
  %t17 = call i8 @llvm.coro.suspend(token %t14, i1 false)
  switch i8 %t17, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L11
L11:
  %t18 = load i32, ptr %v114, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v114, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t20 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t20, label %L17, label %L16
L16:
  %t21 = call token @llvm.coro.save(ptr null)
  %t22 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t22, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t23 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t23)
  %t24 = call i8 @llvm.coro.suspend(token %t21, i1 true)
  switch i8 %t24, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m9)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L19, label %L20
L19:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@Gen@@SAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t25 = load i64, ptr %m0, align 8
  ret i64 %t25
}

define dso_local i64 @"?plain@@YA?AUGen@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v115 = alloca i32, align 4
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = call ptr @"??2promise_type@Gen@@SAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t0, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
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
  store i32 0, ptr %v117, align 4
  br label %L9
L9:
  %t6 = load i32, ptr %v117, align 4
  %t7 = load i32, ptr %v115, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L10, label %L12
L10:
  %t9 = load i32, ptr %v117, align 4
  %t10 = mul nsw i32 %t9, 2
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m5, i32 %t10)
  %t11 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t11, label %L14, label %L13
L13:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t13, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t14 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t14)
  %t15 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L11
L11:
  %t16 = load i32, ptr %v117, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v117, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m8)
  %t18 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t18, label %L17, label %L16
L16:
  %t19 = call token @llvm.coro.save(ptr null)
  %t20 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t20, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t21 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t21)
  %t22 = call i8 @llvm.coro.suspend(token %t19, i1 true)
  switch i8 %t22, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L19, label %L20
L19:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@Gen@@SAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t23 = load i64, ptr %m0, align 8
  ret i64 %t23
}

define internal i64 @"lambda.0"(ptr %closure, i8 %a0, ptr %a1, i32 %a2) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v131 = alloca ptr, align 8
  %v132 = alloca [1 x i8], align 1
  %v133 = alloca ptr, align 8
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v131, align 8
  store i8 %a0, ptr %v132, align 1
  store ptr %a1, ptr %v133, align 8
  store i32 %a2, ptr %v134, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i8, ptr %m2, align 1
  %t2 = load i32, ptr %v134, align 4
  %t3 = call ptr @"??2promise_type@Gen@@SAPEAX_KUTag@@AEAUArena@@H@Z"(i64 %coro.size, i8 %t1, ptr %t0, i32 %t2)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t3, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t4 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t4, label %L7, label %L6
L6:
  %t5 = call token @llvm.coro.save(ptr null)
  %t6 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t6, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 8, i1 false)
  %t7 = load i64, ptr %m5, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m3, i64 %t7)
  %t8 = call i8 @llvm.coro.suspend(token %t5, i1 false)
  switch i8 %t8, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  store i32 0, ptr %v135, align 4
  br label %L9
L9:
  %t9 = load i32, ptr %v135, align 4
  %t10 = load i32, ptr %v134, align 4
  %t11 = icmp slt i32 %t9, %t10
  br i1 %t11, label %L10, label %L12
L10:
  %t12 = load ptr, ptr %v131, align 8
  %t13 = load i32, ptr %t12, align 4
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m6, i32 %t13)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t14, label %L14, label %L13
L13:
  %t15 = call token @llvm.coro.save(ptr null)
  %t16 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t16, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t17 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t17)
  %t18 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t18, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L11
L11:
  %t19 = load i32, ptr %v135, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v135, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t21 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t21, label %L17, label %L16
L16:
  %t22 = call token @llvm.coro.save(ptr null)
  %t23 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t23, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t24 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t24)
  %t25 = call i8 @llvm.coro.suspend(token %t22, i1 true)
  switch i8 %t25, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m9)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L19, label %L20
L19:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@Gen@@SAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t26 = load i64, ptr %m0, align 8
  ret i64 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %v127 = alloca [4112 x i8], align 8
  %v128 = alloca i32, align 4
  %v129 = alloca [4 x i8], align 4
  %v130 = alloca [4 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v127, i64 4096
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %v127, i64 4104
  store i32 0, ptr %t2, align 4
  %t3 = load i8, ptr %m0, align 1
  %t4 = call i64 @"?with_arena@@YA?AUGen@@UTag@@AEAUArena@@H@Z"(i8 %t3, ptr %v127, i32 4)
  store i64 %t4, ptr %m1, align 8
  %t5 = call i32 @"?sum@Gen@@QEAAHXZ"(ptr %m1)
  store i32 %t5, ptr %v128, align 4
  %t6 = call i64 @"?plain@@YA?AUGen@@H@Z"(i32 3)
  store i64 %t6, ptr %m2, align 8
  %t7 = call i32 @"?sum@Gen@@QEAAHXZ"(ptr %m2)
  %t8 = load i32, ptr %v128, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v128, align 4
  store i32 100, ptr %v129, align 4
  %t10 = load i8, ptr %m3, align 1
  call void @"?go@Holder@@QEAA?AUGen@@UTag@@AEAUArena@@H@Z"(ptr %v129, ptr sret([8 x i8]) align 8 %m4, i8 %t10, ptr %v127, i32 2)
  %t11 = call i32 @"?sum@Gen@@QEAAHXZ"(ptr %m4)
  %t12 = load i32, ptr %v128, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v128, align 4
  store i32 5, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v130, ptr align 4 %m5, i64 4, i1 false)
  %t14 = load i8, ptr %m6, align 1
  %t15 = call i64 @"lambda.0"(ptr %v130, i8 %t14, ptr %v127, i32 3)
  store i64 %t15, ptr %m7, align 8
  %t16 = call i32 @"?sum@Gen@@QEAAHXZ"(ptr %m7)
  %t17 = load i32, ptr %v128, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v128, align 4
  %t19 = load i32, ptr %v128, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = getelementptr inbounds i8, ptr %v127, i64 4104
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i32, ptr @"?counted@@3HA", align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = load i32, ptr @"?freed@@3HA", align 4
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??2promise_type@Gen@@SAPEAX_KUTag@@AEAUArena@@H@Z"(i64 %a0, i8 %a1, ptr %a2, i32 %a3) comdat {
L0:
  %v79 = alloca i64, align 8
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %v106 = alloca ptr, align 8
  store i64 %a0, ptr %v79, align 8
  store i8 %a1, ptr %v80, align 1
  store ptr %a2, ptr %v81, align 8
  store i32 %a3, ptr %v82, align 4
  %t0 = load ptr, ptr %v81, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4104
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v81, align 8
  %t5 = load ptr, ptr %v81, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4096
  %t7 = load i64, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store ptr %t8, ptr %v106, align 8
  %t9 = load i64, ptr %v79, align 8
  %t10 = sext i32 15 to i64
  %t11 = add i64 %t9, %t10
  %t12 = xor i64 15, -1
  %t13 = and i64 %t11, %t12
  %t14 = load ptr, ptr %v81, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4096
  %t16 = load i64, ptr %t15, align 8
  %t17 = add i64 %t16, %t13
  store i64 %t17, ptr %t15, align 8
  %t18 = load ptr, ptr %v106, align 8
  ret ptr %t18
}

$"??2promise_type@Gen@@SAPEAX_KUTag@@AEAUArena@@H@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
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
  %v50 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v50, align 8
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
  %v100 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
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

define linkonce_odr dso_local void @"??3promise_type@Gen@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca i64, align 8
  store ptr %a0, ptr %v94, align 8
  store i64 %a1, ptr %v95, align 8
  %t0 = load i64, ptr %v95, align 8
  %t1 = sext i32 0 to i64
  %t2 = icmp ne i64 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = load i32, ptr @"?freed@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?freed@@3HA", align 4
  ret void
}

$"??3promise_type@Gen@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2promise_type@Gen@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v92 = alloca i64, align 8
  %v108 = alloca ptr, align 8
  store i64 %a0, ptr %v92, align 8
  %t0 = load i32, ptr @"?counted@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counted@@3HA", align 4
  %t2 = load i64, ptr @"?pool_used@@3_KA", align 8
  %t3 = getelementptr inbounds i8, ptr @"?pool@@3PAEA", i64 %t2
  store ptr %t3, ptr %v108, align 8
  %t4 = load i64, ptr %v92, align 8
  %t5 = sext i32 15 to i64
  %t6 = add i64 %t4, %t5
  %t7 = xor i64 15, -1
  %t8 = and i64 %t6, %t7
  %t9 = load i64, ptr @"?pool_used@@3_KA", align 8
  %t10 = add i64 %t9, %t8
  store i64 %t10, ptr @"?pool_used@@3_KA", align 8
  %t11 = load ptr, ptr %v108, align 8
  ret ptr %t11
}

$"??2promise_type@Gen@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Gen@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store atomic volatile ptr %t0, ptr @"?escaped@@3REAXEA" release, align 8
  store i32 0, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %t2)
  %t4 = xor i1 %t3, true
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %t5)
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v109, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v109, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %this.addr, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %t10)
  br label %L1
L4:
  %t11 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %t11)
  %t12 = load i32, ptr %v109, align 4
  ret i32 %t12
}

$"?sum@Gen@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?go@Holder@@QEAA?AUGen@@UTag@@AEAUArena@@H@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i8 %a0, ptr %a1, i32 %a2) presplitcoroutine comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v121 = alloca [1 x i8], align 1
  %v122 = alloca ptr, align 8
  %v123 = alloca i32, align 4
  %v125 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v121, align 1
  store ptr %a1, ptr %v122, align 8
  store i32 %a2, ptr %v123, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m0, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v122, align 8
  %t2 = load i8, ptr %m1, align 1
  %t3 = load i32, ptr %v123, align 4
  %t4 = call ptr @"??$?2UHolder@@@promise_type@Gen@@SAPEAX_KAEBUHolder@@UTag@@AEAUArena@@H@Z"(i64 %coro.size, ptr %t0, i8 %t2, ptr %t1, i32 %t3)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t4, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  store i32 0, ptr %m0, align 4
  call void @"?get_return_object@promise_type@Gen@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m2)
  %t5 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t5, label %L7, label %L6
L6:
  %t6 = call token @llvm.coro.save(ptr null)
  %t7 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t7, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t8 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t8)
  %t9 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t9, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m2)
  store i32 0, ptr %v125, align 4
  br label %L9
L9:
  %t10 = load i32, ptr %v125, align 4
  %t11 = load i32, ptr %v123, align 4
  %t12 = icmp slt i32 %t10, %t11
  br i1 %t12, label %L10, label %L12
L10:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v125, align 4
  %t16 = add nsw i32 %t14, %t15
  call void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m0, ptr sret([1 x i8]) align 1 %m5, i32 %t16)
  %t17 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t17, label %L14, label %L13
L13:
  %t18 = call token @llvm.coro.save(ptr null)
  %t19 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t19, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t20 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t20)
  %t21 = call i8 @llvm.coro.suspend(token %t18, i1 false)
  switch i8 %t21, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L11
L11:
  %t22 = load i32, ptr %v125, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v125, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m0)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t24, label %L17, label %L16
L16:
  %t25 = call token @llvm.coro.save(ptr null)
  %t26 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t26, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t27 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t27)
  %t28 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t28, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L19, label %L20
L19:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@Gen@@SAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

$"?go@Holder@@QEAA?AUGen@@UTag@@AEAUArena@@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v45 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v45, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v45, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@Gen@@@std@@SA?AU12@AEAUpromise_type@Gen@@@Z" = comdat any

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

define linkonce_odr dso_local ptr @"??$?2UHolder@@@promise_type@Gen@@SAPEAX_KAEBUHolder@@UTag@@AEAUArena@@H@Z"(i64 %a0, ptr %a1, i8 %a2, ptr %a3, i32 %a4) comdat {
L0:
  %v85 = alloca i64, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca [1 x i8], align 1
  %v88 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  %v107 = alloca ptr, align 8
  store i64 %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  store i8 %a2, ptr %v87, align 1
  store ptr %a3, ptr %v88, align 8
  store i32 %a4, ptr %v89, align 4
  %t0 = load ptr, ptr %v88, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4104
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v88, align 8
  %t5 = load ptr, ptr %v88, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4096
  %t7 = load i64, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store ptr %t8, ptr %v107, align 8
  %t9 = load i64, ptr %v85, align 8
  %t10 = sext i32 15 to i64
  %t11 = add i64 %t9, %t10
  %t12 = xor i64 15, -1
  %t13 = and i64 %t11, %t12
  %t14 = load ptr, ptr %v88, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4096
  %t16 = load i64, ptr %t15, align 8
  %t17 = add i64 %t16, %t13
  store i64 %t17, ptr %t15, align 8
  %t18 = load ptr, ptr %v107, align 8
  ret ptr %t18
}

$"??$?2UHolder@@@promise_type@Gen@@SAPEAX_KAEBUHolder@@UTag@@AEAUArena@@H@Z" = comdat any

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

