target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?moves@@3HA" = dso_local global i32 0, align 4

@"?ends@@3HA" = dso_local global i32 0, align 4

@"?sum@@3HA" = dso_local global i32 0, align 4

define dso_local i8 @"?list@@YA?AU?$Task@UT@@@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [8 x i8], align 8
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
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
  call void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = load i32, ptr %v92, align 4
  %t6 = call ptr @"??0T@@QEAA@HH@Z"(ptr %m6, i32 %t5, i32 1)
  call void @"?yield_value@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@UT@@@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m5, ptr %m6)
  %t7 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m5)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t10 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 false)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m5)
  %t12 = load i32, ptr %v92, align 4
  %t13 = call ptr @"??0T@@QEAA@H@Z"(ptr %m10, i32 %t12)
  call void @"?yield_value@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@UT@@@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m9, ptr %m10)
  %t14 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m9)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  %t16 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t16, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m11, i64 8, i1 false)
  %t17 = load i64, ptr %m12, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t17)
  %t18 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t18, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m9)
  %t19 = load i32, ptr %v92, align 4
  %t20 = call ptr @"??0T@@QEAA@HH@Z"(ptr %m13, i32 %t19, i32 2)
  call void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %m1, ptr %m13)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m14)
  %t21 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m14)
  br i1 %t21, label %L16, label %L15
L15:
  %t22 = call token @llvm.coro.save(ptr null)
  %t23 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t23, ptr %m15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m15, i64 8, i1 false)
  %t24 = load i64, ptr %m16, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m14, i64 %t24)
  %t25 = call i8 @llvm.coro.suspend(token %t22, i1 true)
  switch i8 %t25, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m14)
  br label %L2
L2:
  %t26 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t27 = icmp ne ptr %t26, null
  br i1 %t27, label %L18, label %L19
L18:
  %t28 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t26, i64 %t28)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t29 = load i8, ptr %m0, align 1
  ret i8 %t29
}

define dso_local i8 @"?object@@YA?AU?$Task@UT@@@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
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
  call void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %m5, i32 3)
  call void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %m1, ptr %m5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m6)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t9 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m6)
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
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i8 @"?local@@YA?AU?$Task@UT@@@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v96 = alloca [4 x i8], align 4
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
  call void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v96, i32 4)
  %t6 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %m5, ptr %v96)
  call void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %m1, ptr %m5)
  call void @"??1T@@QEAA@XZ"(ptr %v96)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t7 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m6)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t10 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 true)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m6)
  br label %L2
L2:
  %t12 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L12, label %L13
L12:
  %t14 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t12, i64 %t14)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t15 = load i8, ptr %m0, align 1
  ret i8 %t15
}

define dso_local i8 @"?parameter@@YA?AU?$Task@UT@@@@UT@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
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
  %t0 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v97, align 8
  call void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 8, i1 false)
  %t4 = load i64, ptr %m5, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m3, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m3)
  %t6 = load ptr, ptr %v97, align 8
  %t7 = call ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %m6, ptr %t6)
  call void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %m1, ptr %m6)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m7)
  %t8 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m7)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t11 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t11)
  %t12 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m7)
  br label %L2
L2:
  call void @"??1T@@QEAA@XZ"(ptr %m2)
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
  br i1 %coro.end, label %L15, label %L14
L14:
  call void @"??1T@@QEAA@XZ"(ptr %a0)
  br label %L15
L15:
  %t16 = load i8, ptr %m0, align 1
  ret i8 %t16
}

define dso_local i8 @"?other@@YA?AU?$Task@UT@@@@AEAUT@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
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
  call void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = load ptr, ptr %v99, align 8
  %t6 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m5, ptr %t5)
  call void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %m1, ptr %m5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t7 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m6)
  br i1 %t7, label %L10, label %L9
L9:
  %t8 = call token @llvm.coro.save(ptr null)
  %t9 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t9, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t10 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t10)
  %t11 = call i8 @llvm.coro.suspend(token %t8, i1 true)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m6)
  br label %L2
L2:
  %t12 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L12, label %L13
L12:
  %t14 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t12, i64 %t14)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t15 = load i8, ptr %m0, align 1
  ret i8 %t15
}

define dso_local i8 @"?converted@@YA?AU?$Task@UWide@@@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v102 = alloca [4 x i8], align 4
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
  call void @"?get_return_object@promise_type@?$Task@UWide@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v102, i32 5)
  %t6 = call ptr @"??0Wide@@QEAA@$$QEAUT@@@Z"(ptr %m5, ptr %v102)
  %t7 = load i32, ptr %m5, align 4
  call void @"?return_value@promise_type@?$Task@UWide@@@@QEAAXUWide@@@Z"(ptr %m1, i32 %t7)
  call void @"??1T@@QEAA@XZ"(ptr %v102)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t8 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m6)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  %t10 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t10, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t11 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t11)
  %t12 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m6)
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
  %t16 = load i8, ptr %m0, align 1
  ret i8 %t16
}

define dso_local i8 @"?not_ending@@YA?AU?$Task@UWide@@@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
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
  call void @"?get_return_object@promise_type@?$Task@UWide@@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = load atomic i32, ptr @"static.104.0.guard" unordered, align 4
  %t6 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp sgt i32 %t5, %t7
  br i1 %t8, label %L9, label %L11
L9:
  call void @_Init_thread_header(ptr @"static.104.0.guard")
  %t9 = load atomic i32, ptr @"static.104.0.guard" unordered, align 4
  %t10 = icmp eq i32 %t9, -1
  br i1 %t10, label %L10, label %L11
L10:
  %v104 = getelementptr inbounds i8, ptr @"static.104.0", i64 0
  %t11 = call ptr @"??0T@@QEAA@H@Z"(ptr %v104, i32 6)
  %t12 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.104.0.guard")
  br label %L11
L11:
  %t13 = call ptr @"??0Wide@@QEAA@AEBUT@@@Z"(ptr %m5, ptr @"static.104.0")
  %t14 = load i32, ptr %m5, align 4
  call void @"?return_value@promise_type@?$Task@UWide@@@@QEAAXUWide@@@Z"(ptr %m1, i32 %t14)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t15 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m6)
  br i1 %t15, label %L13, label %L12
L12:
  %t16 = call token @llvm.coro.save(ptr null)
  %t17 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t17, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t18 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t18)
  %t19 = call i8 @llvm.coro.suspend(token %t16, i1 true)
  switch i8 %t19, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m6)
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
  %t23 = load i8, ptr %m0, align 1
  ret i8 %t23
}

define dso_local i8 @"?local_kind@@YA?AUKind@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v106 = alloca [4 x i8], align 4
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
  call void @"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v106, i32 7)
  call void @"?return_value@promise_type@Kind@@QEAAX$$QEAUT@@@Z"(ptr %m1, ptr %v106)
  call void @"??1T@@QEAA@XZ"(ptr %v106)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m5)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t9 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m5)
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
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i8 @"?reference_kind@@YA?AUKind@@AEAUT@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v107, align 8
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
  call void @"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = load ptr, ptr %v107, align 8
  call void @"?return_value@promise_type@Kind@@QEAAXAEBUT@@@Z"(ptr %m1, ptr %t5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m5)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t9 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m5)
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
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i8 @"?rvalue_kind@@YA?AUKind@@$$QEAUT@@@Z"(ptr %a0) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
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
  call void @"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = load ptr, ptr %v109, align 8
  call void @"?return_value@promise_type@Kind@@QEAAX$$QEAUT@@@Z"(ptr %m1, ptr %t5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m5)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t9 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m5)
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
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i8 @"?const_kind@@YA?AUKind@@XZ"() presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v112 = alloca [4 x i8], align 4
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
  call void @"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  %t2 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t2, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m2, i64 %t3)
  %t4 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m2)
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v112, i32 8)
  call void @"?return_value@promise_type@Kind@@QEAAXAEBUT@@@Z"(ptr %m1, ptr %v112)
  call void @"??1T@@QEAA@XZ"(ptr %v112)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t6 = call zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %m5)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  %t8 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t8, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t9 = load i64, ptr %m7, align 8
  call void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t9)
  %t10 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %m5)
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
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %v114 = alloca i32, align 4
  %t0 = load i32, ptr @"?copies@@3HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"?moves@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?ends@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v114, align 4
  store i32 0, ptr @"?ends@@3HA", align 4
  %t7 = load i32, ptr @"?ends@@3HA", align 4
  store i32 %t7, ptr @"?moves@@3HA", align 4
  %t8 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t8, ptr @"?copies@@3HA", align 4
  %t9 = load i32, ptr %v114, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca i32, align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v116, i32 9)
  store i32 0, ptr %v117, align 4
  %t1 = call i8 @"?list@@YA?AU?$Task@UT@@@@H@Z"(i32 1)
  store i8 %t1, ptr %m0, align 1
  %t2 = load i32, ptr %v117, align 4
  %t3 = mul nsw i32 %t2, 7
  %t4 = call i32 @"?counted@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v117, align 4
  %t6 = call i8 @"?object@@YA?AU?$Task@UT@@@@XZ"()
  store i8 %t6, ptr %m1, align 1
  %t7 = load i32, ptr %v117, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = call i32 @"?counted@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v117, align 4
  %t11 = call i8 @"?local@@YA?AU?$Task@UT@@@@XZ"()
  store i8 %t11, ptr %m2, align 1
  %t12 = load i32, ptr %v117, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = call i32 @"?counted@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v117, align 4
  %t16 = call ptr @"??0T@@QEAA@H@Z"(ptr %m3, i32 2)
  %t17 = call i8 @"?parameter@@YA?AU?$Task@UT@@@@UT@@@Z"(ptr %m3)
  store i8 %t17, ptr %m4, align 1
  %t18 = load i32, ptr %v117, align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = call i32 @"?counted@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v117, align 4
  %t22 = call i8 @"?other@@YA?AU?$Task@UT@@@@AEAUT@@@Z"(ptr %v116)
  store i8 %t22, ptr %m5, align 1
  %t23 = load i32, ptr %v117, align 4
  %t24 = mul nsw i32 %t23, 7
  %t25 = call i32 @"?counted@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v117, align 4
  %t27 = call i8 @"?converted@@YA?AU?$Task@UWide@@@@XZ"()
  store i8 %t27, ptr %m6, align 1
  %t28 = call i8 @"?not_ending@@YA?AU?$Task@UWide@@@@XZ"()
  store i8 %t28, ptr %m7, align 1
  %t29 = load i32, ptr %v117, align 4
  %t30 = mul nsw i32 %t29, 7
  %t31 = call i32 @"?counted@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v117, align 4
  %t33 = call i8 @"?local_kind@@YA?AUKind@@XZ"()
  store i8 %t33, ptr %m8, align 1
  %t34 = call i8 @"?reference_kind@@YA?AUKind@@AEAUT@@@Z"(ptr %v116)
  store i8 %t34, ptr %m9, align 1
  %t35 = call i8 @"?rvalue_kind@@YA?AUKind@@$$QEAUT@@@Z"(ptr %v116)
  store i8 %t35, ptr %m10, align 1
  %t36 = call i8 @"?const_kind@@YA?AUKind@@XZ"()
  store i8 %t36, ptr %m11, align 1
  %t37 = load i32, ptr %v117, align 4
  %t38 = srem i32 %t37, 100003
  %t39 = load i32, ptr @"?sum@@3HA", align 4
  %t40 = srem i32 %t39, 100019
  %t41 = add nsw i32 %t38, %t40
  call void @"??1T@@QEAA@XZ"(ptr %v116)
  ret i32 %t41
}

define internal void @"static.end.0"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.104.0")
  ret void
}

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?get_return_object@promise_type@?$Task@UT@@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_never@std@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@suspend_never@std@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v25, align 8
  store ptr null, ptr %v28, align 8
  %t0 = load ptr, ptr %v25, align 8
  store ptr %t0, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v28, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v39, align 8
  ret void
}

$"?await_suspend@suspend_never@std@@QEAAXU?$coroutine_handle@X@2@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@suspend_never@std@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@suspend_never@std@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v52, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0T@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@UT@@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v76, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?sum@@3HA", align 4
  call void @"??1T@@QEAA@XZ"(ptr %a0)
  ret void
}

$"?yield_value@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@UT@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?sum@@3HA", align 4
  call void @"??1T@@QEAA@XZ"(ptr %a0)
  ret void
}

$"?return_value@promise_type@?$Task@UT@@@@QEAAXUT@@@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@UT@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v56, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load i32, ptr @"?moves@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?moves@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ends@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ends@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$Task@UWide@@@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?get_return_object@promise_type@?$Task@UWide@@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@$$QEAUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Wide@@QEAA@$$QEAUT@@@Z" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$Task@UWide@@@@QEAAXUWide@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v78, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?sum@@3HA", align 4
  ret void
}

$"?return_value@promise_type@?$Task@UWide@@@@QEAAXUWide@@@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$Task@UWide@@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@AEBUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1000
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Wide@@QEAA@AEBUT@@@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?get_return_object@promise_type@Kind@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@Kind@@QEAAX$$QEAUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?sum@@3HA", align 4
  ret void
}

$"?return_value@promise_type@Kind@@QEAAX$$QEAUT@@@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Kind@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@Kind@@QEAAXAEBUT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load i32, ptr @"?sum@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?sum@@3HA", align 4
  ret void
}

$"?return_value@promise_type@Kind@@QEAAXAEBUT@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.resume(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@"static.104.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.104.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

