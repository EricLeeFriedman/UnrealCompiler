target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?bad@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?boom@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr @"?bad@@3HA", align 4
  %t1 = load i32, ptr %v65, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v65, align 4
  %t4 = add nsw i32 10, %t3
  store i32 %t4, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define private void @"?f@@YA?AUT@@UG@@0@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"?f@@YA?AUT@@UG@@0@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i8 @"?f@@YA?AUT@@UG@@0@Z"(ptr %a0, ptr %a1) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v91 = alloca ptr, align 8
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  store ptr %a1, ptr %v92, align 8
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %t0 = call ptr @"??2promise_type@T@@SAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %t0, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  %t1 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %m2, ptr %a0)
  store ptr %m2, ptr %v91, align 8
  %t2 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %m3, ptr %a1)
  store ptr %m3, ptr %v92, align 8
  %t3 = call ptr @"??0promise_type@T@@QEAA@XZ"(ptr %m1)
  call void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t4 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t4, label %L7, label %L6
L6:
  %t5 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"?f@@YA?AUT@@UG@@0@Z.__await_suspend_wrapper__0") nounwind
  %t6 = call i8 @llvm.coro.suspend(token %t5, i1 false)
  switch i8 %t6, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m4)
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  call void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t8 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t8, label %L10, label %L9
L9:
  %t9 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?f@@YA?AUT@@UG@@0@Z.__await_suspend_wrapper__1") nounwind
  %t10 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  call void @"??1promise_type@T@@QEAA@XZ"(ptr %m1)
  call void @"??1G@@QEAA@XZ"(ptr %m3)
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  %t11 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L12, label %L13
L12:
  %t13 = call i64 @llvm.coro.size.i64()
  call void @"??3promise_type@T@@SAXPEAX_K@Z"(ptr %t11, i64 %t13)
  br label %L13
L13:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L15, label %L14
L14:
  call void @"??1G@@QEAA@XZ"(ptr %a0)
  call void @"??1G@@QEAA@XZ"(ptr %a1)
  br label %L15
L15:
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define private i1 @"?g@@YA?AUU@@UG@@0@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@S@promise_type@U@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"?g@@YA?AUU@@UG@@0@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define dso_local i8 @"?g@@YA?AUU@@UG@@0@Z"(ptr %a0, ptr %a1) presplitcoroutine {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v110 = alloca ptr, align 8
  %v111 = alloca ptr, align 8
  %v113 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v110, align 8
  store ptr %a1, ptr %v111, align 8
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
  store ptr %m2, ptr %v110, align 8
  %t1 = call ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %m3, ptr %a1)
  store ptr %m3, ptr %v111, align 8
  call void @"?get_return_object@promise_type@U@@QEAA?AU2@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m0)
  call void @"?initial_suspend@promise_type@U@@QEAA?AUS@12@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t2 = call zeroext i1 @"?await_ready@S@promise_type@U@@QEAA_NXZ"(ptr %m4)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  %t4 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"?g@@YA?AUU@@UG@@0@Z.__await_suspend_wrapper__0")
  br i1 %t4, label %L9, label %L7
L9:
  %t5 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@S@promise_type@U@@QEAAXXZ"(ptr %m4)
  %t6 = call ptr @"??0G@@QEAA@H@Z"(ptr %v113, i32 3)
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  call void @"?return_void@promise_type@U@@QEAAXXZ"(ptr %m1)
  call void @"??1G@@QEAA@XZ"(ptr %v113)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@U@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m5)
  %t8 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t8, label %L11, label %L10
L10:
  %t9 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"?g@@YA?AUU@@UG@@0@Z.__await_suspend_wrapper__1") nounwind
  %t10 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L11
    i8 1, label %L12
  ]
L12:
  br label %L2
L11:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  call void @"??1promise_type@U@@QEAA@XZ"(ptr %m1)
  call void @"??1G@@QEAA@XZ"(ptr %m3)
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  %t11 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L13, label %L14
L13:
  %t13 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t11, i64 %t13)
  br label %L14
L14:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L16, label %L15
L15:
  call void @"??1G@@QEAA@XZ"(ptr %a0)
  call void @"??1G@@QEAA@XZ"(ptr %a1)
  br label %L16
L16:
  %t14 = load i8, ptr %m0, align 1
  ret i8 %t14
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v116 = alloca i32, align 4
  store i32 0, ptr @"?bad@@3HA", align 4
  br label %L1
L1:
  %t0 = load i32, ptr @"?bad@@3HA", align 4
  %t1 = icmp sle i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = invoke ptr @"??0G@@QEAA@H@Z"(ptr %m0, i32 2)
          to label %L15 unwind label %L5
L15:
  %t3 = invoke ptr @"??0G@@QEAA@H@Z"(ptr %m1, i32 1)
          to label %L16 unwind label %L5
L16:
  %t4 = invoke i8 @"?f@@YA?AUT@@UG@@0@Z"(ptr %m1, ptr %m0)
          to label %L17 unwind label %L5
L17:
  store i8 %t4, ptr %m2, align 1
  %t5 = invoke i32 (ptr, ...) @"printf"(ptr @.str.2)
          to label %L18 unwind label %L5
L18:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v115]
  %t6 = load i32, ptr %v115, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t6) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L6
L6:
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.4)
  br label %L3
L3:
  %t9 = load i32, ptr @"?bad@@3HA", align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @"?bad@@3HA", align 4
  br label %L1
L4:
  store i32 6, ptr @"?bad@@3HA", align 4
  br label %L8
L8:
  %t11 = load i32, ptr @"?bad@@3HA", align 4
  %t12 = icmp sle i32 %t11, 8
  br i1 %t12, label %L9, label %L11
L9:
  %t13 = invoke ptr @"??0G@@QEAA@H@Z"(ptr %m3, i32 2)
          to label %L19 unwind label %L12
L19:
  %t14 = invoke ptr @"??0G@@QEAA@H@Z"(ptr %m4, i32 1)
          to label %L20 unwind label %L12
L20:
  %t15 = invoke i8 @"?g@@YA?AUU@@UG@@0@Z"(ptr %m4, ptr %m3)
          to label %L21 unwind label %L12
L21:
  store i8 %t15, ptr %m5, align 1
  %t16 = invoke i32 (ptr, ...) @"printf"(ptr @.str.5)
          to label %L22 unwind label %L12
L22:
  br label %L13
L12:
  %cs12 = catchswitch within none [label %L14] unwind to caller
L14:
  %cp14 = catchpad within %cs12 [ptr @"??_R0H@8", i32 0, ptr %v116]
  %t17 = load i32, ptr %v116, align 4
  %t18 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t17) [ "funclet"(token %cp14) ]
  catchret from %cp14 to label %L13
L13:
  %t19 = call i32 (ptr, ...) @"printf"(ptr @.str.7)
  br label %L10
L10:
  %t20 = load i32, ptr @"?bad@@3HA", align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr @"?bad@@3HA", align 4
  br label %L8
L11:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??2promise_type@T@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v79 = alloca i64, align 8
  store i64 %a0, ptr %v79, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.8)
  %t1 = load i64, ptr %v79, align 8
  %t2 = call ptr @"malloc"(i64 %t1)
  ret ptr %t2
}

$"??2promise_type@T@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v72, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?boom@@YAXH@Z"(i32 4)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0G@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0promise_type@T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?boom@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0promise_type@T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@T@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?boom@@YAXH@Z"(i32 2)
  ret void
}

$"?get_return_object@promise_type@T@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?boom@@YAXH@Z"(i32 3)
  ret void
}

$"?initial_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ" = comdat any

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
  store ptr %a0, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v54, align 8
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

define linkonce_odr dso_local void @"?return_void@promise_type@T@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@T@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@T@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??1promise_type@T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.9)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1promise_type@T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3promise_type@T@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca i64, align 8
  store ptr %a0, ptr %v81, align 8
  store i64 %a1, ptr %v82, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.11)
  %t1 = load ptr, ptr %v81, align 8
  call void @"free"(ptr %t1)
  ret void
}

$"??3promise_type@T@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@U@@QEAA?AU2@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?get_return_object@promise_type@U@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@U@@QEAA?AUS@12@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@U@@QEAA?AUS@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@S@promise_type@U@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?boom@@YAXH@Z"(i32 6)
  ret i1 false
}

$"?await_ready@S@promise_type@U@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_suspend@S@promise_type@U@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v101, align 8
  call void @"?boom@@YAXH@Z"(i32 7)
  ret i1 false
}

$"?await_suspend@S@promise_type@U@@QEAA_NU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@S@promise_type@U@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?boom@@YAXH@Z"(i32 8)
  ret void
}

$"?await_resume@S@promise_type@U@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v70, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@U@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@U@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@U@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@U@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??1promise_type@U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.12)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1promise_type@U@@QEAA@XZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare i1 @llvm.coro.await.suspend.bool(ptr, ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [6 x i8] c"body \00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"body \00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"ok \00", align 1

@.str.3 = private unnamed_addr constant [10 x i8] c"caught%d \00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"ok \00", align 1

@.str.6 = private unnamed_addr constant [10 x i8] c"caught%d \00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.8 = private unnamed_addr constant [5 x i8] c"new \00", align 1

@.str.9 = private unnamed_addr constant [4 x i8] c"~P \00", align 1

@.str.10 = private unnamed_addr constant [6 x i8] c"~G%d \00", align 1

@.str.11 = private unnamed_addr constant [8 x i8] c"delete \00", align 1

@.str.12 = private unnamed_addr constant [4 x i8] c"~P \00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

declare dso_local ptr @"malloc"(i64)

declare dso_local void @"free"(ptr)

