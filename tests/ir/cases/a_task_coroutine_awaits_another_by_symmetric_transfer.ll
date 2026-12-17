target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?destroyed@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?triangular_number@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) presplitcoroutine {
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
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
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
  %t0 = sub nsw i32 0, 1000
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t1, align 8
  call void @"?get_return_object@Promise@Task@@QEAA?AU2@XZ"(ptr %m0, ptr sret([8 x i8]) align 8 %ret)
  call void @"?initial_suspend@Promise@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t2 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m1)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  %t4 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t4, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 8, i1 false)
  %t5 = load i64, ptr %m3, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m1, i64 %t5)
  %t6 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t6, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m1)
  %t7 = load i32, ptr %v94, align 4
  %t8 = icmp eq i32 %t7, 0
  br i1 %t8, label %L9, label %L10
L9:
  call void @"?return_value@Promise@Task@@QEAAXH@Z"(ptr %m0, i32 0)
  br label %L1
L10:
  %t9 = load i32, ptr %v94, align 4
  %t10 = load i32, ptr %v94, align 4
  %t11 = sub nsw i32 %t10, 1
  call void @"?triangular_number@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %m4, i32 %t11)
  %t12 = call zeroext i1 @"?await_ready@Task@@QEBA_NXZ"(ptr %m4)
  br i1 %t12, label %L12, label %L11
L11:
  %t13 = call token @llvm.coro.save(ptr null)
  %t14 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t14, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 8, i1 false)
  %t15 = load i64, ptr %m7, align 8
  call void @"?await_suspend@Task@@QEAA@U?$coroutine_handle@X@std@@@Z"(ptr %m4, ptr sret([8 x i8]) align 8 %m6, i64 %t15)
  %t16 = call ptr @"?address@?$coroutine_handle@UPromise@Task@@@std@@QEBAPEAXXZ"(ptr %m6)
  call void @llvm.coro.resume(ptr %t16)
  %t17 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t17, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  call void @"??1Task@@QEAA@XZ"(ptr %m4)
  br label %L2
L12:
  %t18 = call i32 @"?await_resume@Task@@QEAAHXZ"(ptr %m4)
  %t19 = add nsw i32 %t9, %t18
  call void @"?return_value@Promise@Task@@QEAAXH@Z"(ptr %m0, i32 %t19)
  call void @"??1Task@@QEAA@XZ"(ptr %m4)
  br label %L1
L1:
  call void @"?final_suspend@Promise@Task@@QEAA@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t20 = call zeroext i1 @"?await_ready@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA_NXZ"(ptr %m8)
  br i1 %t20, label %L15, label %L14
L14:
  %t21 = call token @llvm.coro.save(ptr null)
  %t22 = call i64 @"?from_address@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t22, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 8, i1 false)
  %t23 = load i64, ptr %m11, align 8
  call void @"?await_suspend@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@UPromise@Task@@@6@@Z"(ptr %m8, ptr sret([8 x i8]) align 8 %m10, i64 %t23)
  %t24 = call ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %m10)
  call void @llvm.coro.resume(ptr %t24)
  %t25 = call i8 @llvm.coro.suspend(token %t21, i1 true)
  switch i8 %t25, label %L3 [
    i8 0, label %L15
    i8 1, label %L16
  ]
L16:
  br label %L2
L15:
  call void @"?await_resume@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAAXXZ"(ptr %m8)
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

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v97 = alloca i32, align 4
  %v98 = alloca [8 x i8], align 8
  call void @"?triangular_number@@YA?AUTask@@H@Z"(ptr sret([8 x i8]) align 8 %v98, i32 4)
  call void @"?resume@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ"(ptr %v98)
  %t0 = call ptr @"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ"(ptr %v98)
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v97, align 4
  call void @"??1Task@@QEAA@XZ"(ptr %v98)
  %t2 = load i32, ptr %v97, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr @"?destroyed@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"?get_return_object@Promise@Task@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Task@@QEAA@AEAUPromise@0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?get_return_object@Promise@Task@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@Promise@Task@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@Promise@Task@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

define linkonce_odr dso_local void @"?return_value@Promise@Task@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?return_value@Promise@Task@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Task@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Task@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Task@@QEAA@U?$coroutine_handle@X@std@@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %v79, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t3, i64 8, i1 false)
  ret void
}

$"?await_suspend@Task@@QEAA@U?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@UPromise@Task@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@UPromise@Task@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"??1Task@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?destroyed@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?destroyed@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ"(ptr %t5)
  br label %L3
L3:
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@Task@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?await_resume@Task@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@Promise@Task@@QEAA@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@Promise@Task@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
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

$"?from_address@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@UPromise@Task@@@6@@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca [8 x i8], align 8
  %v93 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v91, align 8
  %t0 = call ptr @"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ"(ptr %v91)
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr %t1, ptr %v93, align 8
  %t2 = load ptr, ptr %v93, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v93, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t5, i64 8, i1 false)
  ret void
L2:
  %t6 = call ptr @llvm.coro.noop()
  %t7 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t6)
  store i64 %t7, ptr %ret, align 8
  ret void
}

$"?await_suspend@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAA?AU?$coroutine_handle@X@std@@U?$coroutine_handle@UPromise@Task@@@6@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@X@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Awaiter@?1??final_suspend@Promise@Task@@QEAA@XZ@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@UPromise@Task@@@std@@QEBAAEAUPromise@Task@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Task@@QEAA@AEAUPromise@0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v83, align 8
  %t3 = call i64 @"?from_promise@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@AEAUPromise@Task@@@Z"(ptr %t2)
  store i64 %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Task@@QEAA@AEAUPromise@0@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@UPromise@Task@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@AEAUPromise@Task@@@Z"(ptr %a0) comdat {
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

$"?from_promise@?$coroutine_handle@UPromise@Task@@@std@@SA?AU12@AEAUPromise@Task@@@Z" = comdat any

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

