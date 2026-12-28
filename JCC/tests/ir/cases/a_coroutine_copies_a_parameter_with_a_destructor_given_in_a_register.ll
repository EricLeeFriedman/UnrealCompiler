target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ev@@3PAHA" = dso_local global [64 x i32] zeroinitializer, align 16

@"?ne@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?L@@YAXH@Z"(i32 %a0) {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = load i32, ptr @"?ne@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ne@@3HA", align 4
  %t3 = sext i32 %t1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?ev@@3PAHA", i64 %t4
  store i32 %t0, ptr %t5, align 4
  ret void
}

define private void @"?f@@YA?AUTask@@UG@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?f@@YA?AUTask@@UG@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i64 @"?f@@YA?AUTask@@UG@@H@Z"(i32 %a0.in, i32 %a1) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %a0 = alloca [4 x i8], align 4
  store i32 %a0.in, ptr %a0, align 4
  %v90 = alloca ptr, align 8
  %v91 = alloca i32, align 4
  store ptr %a0, ptr %v90, align 8
  store i32 %a1, ptr %v91, align 4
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
  %t0 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v90, align 8
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"?f@@YA?AUTask@@UG@@H@Z.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  %t4 = load ptr, ptr %v90, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v91, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %m1, i32 %t8)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t9 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t9, label %L10, label %L9
L9:
  %t10 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?f@@YA?AUTask@@UG@@H@Z.__await_suspend_wrapper__1") nounwind
  %t11 = call i8 @llvm.coro.suspend(token %t10, i1 true)
  switch i8 %t11, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  call void @"??1G@@QEAA@XZ"(ptr %m2)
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
  br i1 %coro.end, label %L15, label %L14
L14:
  call void @"??1G@@QEAA@XZ"(ptr %a0)
  br label %L15
L15:
  %t15 = load i64, ptr %m0, align 8
  ret i64 %t15
}

define private void @"lambda.0.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"lambda.0.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define internal i64 @"lambda.0"(ptr %closure, i32 %a0.in) presplitcoroutine {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %a0 = alloca [4 x i8], align 4
  store i32 %a0.in, ptr %a0, align 4
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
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
  %t0 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v96, align 8
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m3)
  %t1 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t1, label %L7, label %L6
L6:
  %t2 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"lambda.0.__await_suspend_wrapper__0") nounwind
  %t3 = call i8 @llvm.coro.suspend(token %t2, i1 false)
  switch i8 %t3, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m3)
  %t4 = load ptr, ptr %v96, align 8
  %t5 = load i32, ptr %t4, align 4
  call void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %m1, i32 %t5)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t6 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t6, label %L10, label %L9
L9:
  %t7 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"lambda.0.__await_suspend_wrapper__1") nounwind
  %t8 = call i8 @llvm.coro.suspend(token %t7, i1 true)
  switch i8 %t8, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  %t9 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L12, label %L13
L12:
  %t11 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t9, i64 %t11)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L15, label %L14
L14:
  call void @"??1G@@QEAA@XZ"(ptr %a0)
  br label %L15
L15:
  %t12 = load i64, ptr %m0, align 8
  ret i64 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v94 = alloca [8 x i8], align 8
  %v95 = alloca [1 x i8], align 1
  %v97 = alloca [8 x i8], align 8
  %v98 = alloca i32, align 4
  %v99 = alloca i32, align 4
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %m0, i32 2)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i64 @"?f@@YA?AUTask@@UG@@H@Z"(i32 %t1, i32 3)
  store i64 %t2, ptr %v94, align 8
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAAEAUpromise_type@Task@@XZ"(ptr %v94)
  %t4 = load i32, ptr %t3, align 4
  call void @"?L@@YAXH@Z"(i32 %t4)
  call void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v94)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v95, ptr align 1 %m1, i64 1, i1 false)
  %t5 = call ptr @"??0G@@QEAA@H@Z"(ptr %m2, i32 5)
  %t6 = load i32, ptr %m2, align 4
  %t7 = call i64 @"lambda.0"(ptr %v95, i32 %t6)
  store i64 %t7, ptr %v97, align 8
  %t8 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAAEAUpromise_type@Task@@XZ"(ptr %v97)
  %t9 = load i32, ptr %t8, align 4
  call void @"?L@@YAXH@Z"(i32 %t9)
  call void @"?destroy@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %v97)
  store i32 0, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  br label %L1
L1:
  %t10 = load i32, ptr %v99, align 4
  %t11 = load i32, ptr @"?ne@@3HA", align 4
  %t12 = icmp slt i32 %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load i32, ptr %v98, align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = load i32, ptr %v99, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?ev@@3PAHA", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t14, %t19
  store i32 %t20, ptr %v98, align 4
  br label %L3
L3:
  %t21 = load i32, ptr %v99, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v99, align 4
  br label %L1
L4:
  %t23 = load i32, ptr %v98, align 4
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr %other, align 4
  store i32 %t0, ptr %this, align 4
  ret ptr %this
}

$"??0G@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %t0)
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

define linkonce_odr dso_local void @"?return_value@promise_type@Task@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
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

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 7
  call void @"?L@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v75, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?L@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAAEAUpromise_type@Task@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@Task@@@std@@QEBAAEAUpromise_type@Task@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v41 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v41, align 8
  ret void
}

$"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

