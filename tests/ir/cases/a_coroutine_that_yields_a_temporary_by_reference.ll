target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local i64 @"?refs@@YA?AURG@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [48 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v116 = alloca i32, align 4
  %v118 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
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
  call void @"?get_return_object@promise_type@RG@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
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
  store i32 0, ptr %v118, align 4
  br label %L9
L9:
  %t5 = load i32, ptr %v118, align 4
  %t6 = load i32, ptr %v116, align 4
  %t7 = icmp slt i32 %t5, %t6
  br i1 %t7, label %L10, label %L12
L10:
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 48, i1 false)
  %t8 = load i32, ptr %v118, align 4
  %t9 = sext i32 %t8 to i64
  store i64 %t9, ptr %m5, align 8
  %t10 = getelementptr inbounds i8, ptr %m5, i64 8
  %t11 = load i32, ptr %v118, align 4
  %t12 = add nsw i32 %t11, 1
  %t13 = sext i32 %t12 to i64
  store i64 %t13, ptr %t10, align 8
  %t14 = getelementptr inbounds i8, ptr %m5, i64 16
  %t15 = load i32, ptr %v118, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = sext i32 %t16 to i64
  store i64 %t17, ptr %t14, align 8
  %t18 = getelementptr inbounds i8, ptr %m5, i64 24
  %t19 = sext i32 4 to i64
  store i64 %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %m5, i64 32
  %t21 = sext i32 5 to i64
  store i64 %t21, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %m5, i64 40
  %t23 = load i32, ptr %v118, align 4
  %t24 = sext i32 %t23 to i64
  store i64 %t24, ptr %t22, align 8
  call void @"?yield_value@promise_type@RG@@QEAA?AUsuspend_always@std@@AEBUBig@@@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m6, ptr %m5)
  %t25 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t25, label %L14, label %L13
L13:
  %t26 = call token @llvm.coro.save(ptr null)
  %t27 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t27, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t28 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t28)
  %t29 = call i8 @llvm.coro.suspend(token %t26, i1 false)
  switch i8 %t29, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  call void @"??1Big@@QEAA@XZ"(ptr %m5)
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  call void @"??1Big@@QEAA@XZ"(ptr %m5)
  br label %L11
L11:
  %t30 = load i32, ptr %v118, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v118, align 4
  br label %L9
L12:
  call void @"?return_void@promise_type@RG@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t32 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t32, label %L17, label %L16
L16:
  %t33 = call token @llvm.coro.save(ptr null)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t34, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t35 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t35)
  %t36 = call i8 @llvm.coro.suspend(token %t33, i1 true)
  switch i8 %t36, label %L3 [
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
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t37 = load i64, ptr %m0, align 8
  ret i64 %t37
}

define dso_local i64 @"?prefs@@YA?AURP@@H@Z"(i32 %a0) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %v136 = alloca i32, align 4
  store i32 %a0, ptr %v136, align 4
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
  call void @"?get_return_object@promise_type@RP@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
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
  br label %L9
L9:
  %t5 = load i32, ptr %v136, align 4
  %t6 = add nsw i32 %t5, -1
  store i32 %t6, ptr %v136, align 4
  %t7 = icmp ne i32 %t5, 0
  br i1 %t7, label %L10, label %L11
L10:
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  %t8 = load i32, ptr %v136, align 4
  store i32 %t8, ptr %m5, align 4
  %t9 = getelementptr inbounds i8, ptr %m5, i64 4
  %t10 = load i32, ptr %v136, align 4
  %t11 = load i32, ptr %v136, align 4
  %t12 = mul nsw i32 %t10, %t11
  store i32 %t12, ptr %t9, align 4
  call void @"?yield_value@promise_type@RP@@QEAA?AUsuspend_always@std@@AEBUPodY@@@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m6, ptr %m5)
  %t13 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t13, label %L13, label %L12
L12:
  %t14 = call token @llvm.coro.save(ptr null)
  %t15 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t15, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 8, i1 false)
  %t16 = load i64, ptr %m8, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m6, i64 %t16)
  %t17 = call i8 @llvm.coro.suspend(token %t14, i1 false)
  switch i8 %t17, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L9
L11:
  call void @"?return_void@promise_type@RP@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m9)
  %t18 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m9)
  br i1 %t18, label %L16, label %L15
L15:
  %t19 = call token @llvm.coro.save(ptr null)
  %t20 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t20, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m10, i64 8, i1 false)
  %t21 = load i64, ptr %m11, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m9, i64 %t21)
  %t22 = call i8 @llvm.coro.suspend(token %t19, i1 true)
  switch i8 %t22, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m9)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L18, label %L19
L18:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t23 = load i64, ptr %m0, align 8
  ret i64 %t23
}

define dso_local void @"?smash@@YAXXZ"() {
L0:
  %v139 = alloca [600 x i8], align 1
  %v140 = alloca i32, align 4
  store i32 0, ptr %v140, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v140, align 4
  %t1 = icmp slt i32 %t0, 600
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v140, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v139, i64 %t3
  %t5 = trunc i32 99 to i8
  store atomic volatile i8 %t5, ptr %t4 release, align 1
  br label %L3
L3:
  %t6 = load i32, ptr %v140, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v140, align 4
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v142 = alloca [8 x i8], align 8
  %v143 = alloca i64, align 8
  %v144 = alloca [8 x i8], align 8
  %t0 = call i64 @"?refs@@YA?AURG@@H@Z"(i32 6)
  store i64 %t0, ptr %v142, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ"(ptr %v142)
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@RG@@@std@@QEBA_NXZ"(ptr %v142)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L4
L2:
  call void @"?smash@@YAXXZ"()
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAAEAUpromise_type@RG@@XZ"(ptr %v142)
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 48
  store ptr %t5, ptr %m1, align 8
  br label %L5
L5:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L6, label %L8
L6:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load i64, ptr %t9, align 8
  store i64 %t10, ptr %v143, align 8
  %t11 = load i64, ptr %v143, align 8
  call void @"?note@@YAX_K@Z"(i64 %t11)
  br label %L7
L7:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr %t13, ptr %m0, align 8
  br label %L5
L8:
  br label %L3
L3:
  call void @"?resume@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ"(ptr %v142)
  br label %L1
L4:
  call void @"?destroy@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ"(ptr %v142)
  %t14 = call i64 @"?prefs@@YA?AURP@@H@Z"(i32 6)
  store i64 %t14, ptr %v144, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ"(ptr %v144)
  br label %L9
L9:
  %t15 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@RP@@@std@@QEBA_NXZ"(ptr %v144)
  %t16 = xor i1 %t15, true
  br i1 %t16, label %L10, label %L12
L10:
  call void @"?smash@@YAXXZ"()
  %t17 = call ptr @"?promise@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAAEAUpromise_type@RP@@XZ"(ptr %v144)
  %t18 = load ptr, ptr %t17, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  call void @"?note@@YAX_K@Z"(i64 %t20)
  %t21 = call ptr @"?promise@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAAEAUpromise_type@RP@@XZ"(ptr %v144)
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  call void @"?note@@YAX_K@Z"(i64 %t25)
  br label %L11
L11:
  call void @"?resume@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ"(ptr %v144)
  br label %L9
L12:
  call void @"?destroy@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ"(ptr %v144)
  %t26 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t26
}

define linkonce_odr dso_local void @"?get_return_object@promise_type@RG@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@RG@@@std@@SA?AU12@AEAUpromise_type@RG@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@RG@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?yield_value@promise_type@RG@@QEAA?AUsuspend_always@std@@AEBUBig@@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?yield_value@promise_type@RG@@QEAA?AUsuspend_always@std@@AEBUBig@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Big@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Big@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@RG@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@RG@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@RG@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@RP@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@RP@@@std@@SA?AU12@AEAUpromise_type@RP@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@RP@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@RP@@QEAA?AUsuspend_always@std@@AEBUPodY@@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v131, align 8
  %t0 = load ptr, ptr %v131, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?yield_value@promise_type@RP@@QEAA?AUsuspend_always@std@@AEBUPodY@@@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@RP@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@RP@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@RP@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@RG@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@RG@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAAEAUpromise_type@RG@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAAEAUpromise_type@RG@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@RG@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@RP@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@RP@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAAEAUpromise_type@RP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAAEAUpromise_type@RP@@XZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@RP@@@std@@QEBAXXZ" = comdat any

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

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@RG@@@std@@SA?AU12@AEAUpromise_type@RG@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@RG@@@std@@SA?AU12@AEAUpromise_type@RG@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@RP@@@std@@SA?AU12@AEAUpromise_type@RP@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@Upromise_type@RP@@@std@@SA?AU12@AEAUpromise_type@RP@@@Z" = comdat any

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

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

