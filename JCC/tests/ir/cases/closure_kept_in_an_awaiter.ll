target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v126 = alloca ptr, align 8
  %v127 = alloca i32, align 4
  store ptr %a0, ptr %v126, align 8
  store i32 %a1, ptr %v127, align 4
  %t0 = load i32, ptr %v127, align 4
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?total@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v125 = alloca [8 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i64 @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z"(i8 %t0, i32 0, i32 42)
  store i64 %t1, ptr %v125, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEAAXXZ"(ptr %v125)
  %t2 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t2
}

define private void @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define private void @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local i64 @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z"(i8 %a0, i32 %a1, i32 %a2) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [32 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %m5 = alloca [24 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  %v118 = alloca i32, align 4
  %v129 = alloca i32, align 4
  store i8 %a0, ptr %v117, align 1
  store i32 %a1, ptr %v118, align 4
  store i32 %a2, ptr %v129, align 4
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
  store i32 0, ptr %m1, align 4
  call void @"?get_return_object@promise_type@Task@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@Task@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t0 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t0, label %L7, label %L6
L6:
  %t1 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__0") nounwind
  %t2 = call i8 @llvm.coro.suspend(token %t1, i1 false)
  switch i8 %t2, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  store ptr %v117, ptr %m5, align 8
  %t3 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %v118, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %m5, i64 16
  store ptr %v129, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 24, i1 false)
  call void @"??$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU1@V2?1??run@@YAHXZ@HH@Z@PEAX@Z"(ptr %m1, ptr sret([32 x i8]) align 8 %m3, ptr %m4, ptr null)
  %t5 = call zeroext i1 @"?await_ready@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBA_NXZ"(ptr %m3)
  br i1 %t5, label %L10, label %L9
L9:
  %t6 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__1") nounwind
  %t7 = call i8 @llvm.coro.suspend(token %t6, i1 false)
  switch i8 %t7, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  br label %L2
L10:
  call void @"?await_resume@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBAXXZ"(ptr %m3)
  call void @"?return_void@promise_type@Task@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m6)
  %t8 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m6)
  br i1 %t8, label %L13, label %L12
L12:
  %t9 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m6, ptr %coro.frame, ptr @"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z.__await_suspend_wrapper__2") nounwind
  %t10 = call i8 @llvm.coro.suspend(token %t9, i1 true)
  switch i8 %t10, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m6)
  br label %L2
L2:
  %t11 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L15, label %L16
L15:
  %t13 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t11, i64 %t13)
  br label %L16
L16:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t14 = load i64, ptr %m0, align 8
  ret i64 %t14
}

$"??$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V<lambda_1>@?1??run@@YAHXZ@HH@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@Task@@@std@@QEAAXXZ" = comdat any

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
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 8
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

define linkonce_odr dso_local void @"??$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU1@V2?1??run@@YAHXZ@HH@Z@PEAX@Z"(ptr %this, ptr sret([32 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v95, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 32, i1 false)
  %t0 = load ptr, ptr %v93, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 24, i1 false)
  %t1 = getelementptr inbounds i8, ptr %ret, i64 24
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %t1, align 8
  ret void
}

$"??$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU1@V2?1??run@@YAHXZ@HH@Z@PEAX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBA_NXZ" = comdat any

define internal ptr @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v117 = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  %v129 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v117, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v118, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v129, align 8
  store ptr %a0, ptr %v122, align 8
  %t0 = load ptr, ptr %v129, align 8
  %t1 = load ptr, ptr %v118, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v117, align 8
  %t4 = load ptr, ptr %v122, align 8
  %t5 = call ptr @"??$do_init@V<lambda_1>@?1??run@@YAHXZ@H@@YAPEAUThread@@PEAUFrame@@AEAV<lambda_1>@?1??run@@YAHXZ@HAEAH@Z"(ptr %t4, ptr %t3, i32 %t2, ptr %t0)
  ret ptr %t5
}

define linkonce_odr dso_local void @"?await_suspend@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v104, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr @"lambda.2"(ptr %t0, ptr %t3)
  ret void
}

$"?await_suspend@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@result@?1???$await_transform@V<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AUTask@@V1?1??run@@YAHXZ@HH@Z@@promise_type@Task@@QEAA?A_PV<lambda_1>@?1???$initiate@V<lambda_1>@?1??run@@YAHXZ@H@@YA?AU3@V4?1??run@@YAHXZ@HH@Z@PEAX@Z@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@Task@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@Task@@QEAAXXZ" = comdat any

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
  %v46 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v46, align 8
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

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@Task@@@std@@SA?AU12@AEAUpromise_type@Task@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$do_init@V<lambda_1>@?1??run@@YAHXZ@H@@YAPEAUThread@@PEAUFrame@@AEAV<lambda_1>@?1??run@@YAHXZ@HAEAH@Z"(ptr %a0, ptr %a1, i32 %a2, ptr %a3) comdat {
L0:
  %v109 = alloca ptr, align 8
  %v110 = alloca ptr, align 8
  %v111 = alloca i32, align 4
  %v129 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  store ptr %a1, ptr %v110, align 8
  store i32 %a2, ptr %v111, align 4
  store ptr %a3, ptr %v129, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = load ptr, ptr %v129, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v109, align 8
  call void @"lambda.0"(ptr %t0, ptr %t3, i32 %t2)
  ret ptr null
}

$"??$do_init@V<lambda_1>@?1??run@@YAHXZ@H@@YAPEAUThread@@PEAUFrame@@AEAV<lambda_1>@?1??run@@YAHXZ@HAEAH@Z" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare void @llvm.coro.destroy(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

