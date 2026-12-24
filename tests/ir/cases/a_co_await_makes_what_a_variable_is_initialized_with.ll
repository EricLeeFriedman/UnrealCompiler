target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?run1@@YAXAEAUTask@@@Z"(ptr %a0) {
L0:
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v94, align 8
  %t4 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %t3)
  %t5 = xor i1 %t4, true
  br label %L5
L5:
  %t6 = phi i1 [ false, %L1 ], [ %t5, %L4 ]
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %v94, align 8
  call void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %t7)
  br label %L1
L3:
  ret void
}

define dso_local i32 @"?two@@YAHAEBUG@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  store ptr %a1, ptr %v97, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v97, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local void @"?f@@YA?AUTask@@XZ"(ptr sret([8 x i8]) align 8 %ret) presplitcoroutine {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca [4 x i8], align 4
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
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
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %m0, i32 0)
  call void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  %t3 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t3, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t4 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t4)
  %t5 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m1)
  %t6 = call ptr @"??0G@@QEAA@H@Z"(ptr %v100, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 8, i1 false)
  %t7 = call ptr @"??0G@@QEAA@H@Z"(ptr %v101, i32 2)
  %t8 = getelementptr inbounds i8, ptr %v101, i64 4
  store i32 0, ptr %t8, align 4
  %t9 = call ptr @"??0G@@QEAA@H@Z"(ptr %v102, i32 3)
  %t10 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %v101)
  br i1 %t10, label %L10, label %L9
L9:
  %t11 = call token @llvm.coro.save(ptr null)
  %t12 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t12, ptr %m4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 8, i1 false)
  %t13 = load i64, ptr %m5, align 8
  call void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %v101, i64 %t13)
  %t14 = call i8 @llvm.coro.suspend(token %t11, i1 false)
  switch i8 %t14, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  call void @"??1G@@QEAA@XZ"(ptr %v101)
  call void @"??1G@@QEAA@XZ"(ptr %v100)
  br label %L2
L10:
  call void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %v101, ptr sret([4 x i8]) align 4 %m6)
  call void @"??1G@@QEAA@XZ"(ptr %m6)
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  %t16 = call ptr @"??0G@@QEAA@H@Z"(ptr %v103, i32 4)
  %t17 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t17, label %L13, label %L12
L12:
  %t18 = call token @llvm.coro.save(ptr null)
  %t19 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t19, ptr %m8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m8, i64 8, i1 false)
  %t20 = load i64, ptr %m9, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m7, i64 %t20)
  %t21 = call i8 @llvm.coro.suspend(token %t18, i1 false)
  switch i8 %t21, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  call void @"??1G@@QEAA@XZ"(ptr %v103)
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  call void @"??1G@@QEAA@XZ"(ptr %v101)
  call void @"??1G@@QEAA@XZ"(ptr %v100)
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  call void @"??1G@@QEAA@XZ"(ptr %v103)
  call void @"??1G@@QEAA@XZ"(ptr %v102)
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 8, i1 false)
  %t22 = call ptr @"??0G@@QEAA@H@Z"(ptr %m10, i32 5)
  %t23 = getelementptr inbounds i8, ptr %m10, i64 4
  store i32 0, ptr %t23, align 4
  %t24 = call zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %m10)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  %t26 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t26, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m11, i64 8, i1 false)
  %t27 = load i64, ptr %m12, align 8
  call void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %m10, i64 %t27)
  %t28 = call i8 @llvm.coro.suspend(token %t25, i1 false)
  switch i8 %t28, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  call void @"??1G@@QEAA@XZ"(ptr %m10)
  call void @"??1G@@QEAA@XZ"(ptr %v101)
  call void @"??1G@@QEAA@XZ"(ptr %v100)
  br label %L2
L16:
  call void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %m10, ptr sret([4 x i8]) align 4 %v104)
  call void @"??1G@@QEAA@XZ"(ptr %m10)
  %t29 = load i32, ptr %v104, align 4
  call void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %m0, i32 %t29)
  call void @"??1G@@QEAA@XZ"(ptr %v104)
  call void @"??1G@@QEAA@XZ"(ptr %v101)
  call void @"??1G@@QEAA@XZ"(ptr %v100)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m13)
  %t30 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m13)
  br i1 %t30, label %L19, label %L18
L18:
  %t31 = call token @llvm.coro.save(ptr null)
  %t32 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t32, ptr %m14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m14, i64 8, i1 false)
  %t33 = load i64, ptr %m15, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m13, i64 %t33)
  %t34 = call i8 @llvm.coro.suspend(token %t31, i1 true)
  switch i8 %t34, label %L3 [
    i8 0, label %L19
    i8 1, label %L20
  ]
L20:
  br label %L2
L19:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m13)
  br label %L2
L2:
  call void @"??1promise_type@Task@@QEAA@XZ"(ptr %m0)
  %t35 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L21, label %L22
L21:
  %t37 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t35, i64 %t37)
  br label %L22
L22:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v106 = alloca i32, align 4
  %v107 = alloca [8 x i8], align 8
  %v108 = alloca i32, align 4
  store i32 0, ptr %v106, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v106, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  call void @"?f@@YA?AUTask@@XZ"(ptr sret([8 x i8]) align 8 %v107)
  store i32 0, ptr %v108, align 4
  br label %L5
L5:
  %t2 = load i32, ptr %v108, align 4
  %t3 = load i32, ptr %v106, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L9, label %L10
L9:
  %t5 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %v107)
  %t6 = xor i1 %t5, true
  br label %L10
L10:
  %t7 = phi i1 [ false, %L5 ], [ %t6, %L9 ]
  br i1 %t7, label %L6, label %L8
L6:
  call void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %v107)
  br label %L7
L7:
  %t8 = load i32, ptr %v108, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v108, align 4
  br label %L5
L8:
  %t10 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  call void @"??1Task@@QEAA@XZ"(ptr %v107)
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.2)
  br label %L3
L3:
  %t12 = load i32, ptr %v106, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v106, align 4
  br label %L1
L4:
  ret i32 0
}

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@Task@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@Task@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v60, align 8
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

define linkonce_odr dso_local zeroext i1 @"?await_ready@Aw@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.4)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 4
  ret i1 %t4
}

$"?await_ready@Aw@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v76, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.5)
  ret void
}

$"?await_suspend@Aw@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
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

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Aw@@QEAA?AUG@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.7)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = call ptr @"??0G@@QEAA@H@Z"(ptr %ret, i32 %t3)
  ret void
}

$"?await_resume@Aw@@QEAA?AUG@@XZ" = comdat any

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
  %v54 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v54, align 8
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

define linkonce_odr dso_local void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t0)
  ret void
}

$"?return_value@promise_type@Task@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??1promise_type@Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.9)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1G@@QEAA@XZ"(ptr %t1)
  ret void
}

$"??1promise_type@Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAXXZ" = comdat any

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

@.str.0 = private unnamed_addr constant [4 x i8] c"in \00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"G%d \00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"ready \00", align 1

@.str.5 = private unnamed_addr constant [6 x i8] c"susp \00", align 1

@.str.6 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

@.str.7 = private unnamed_addr constant [8 x i8] c"resume \00", align 1

@.str.8 = private unnamed_addr constant [7 x i8] c"ret%d \00", align 1

@.str.9 = private unnamed_addr constant [4 x i8] c"~P \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

