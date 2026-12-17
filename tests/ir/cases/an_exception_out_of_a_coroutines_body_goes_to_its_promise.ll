target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?fail_at@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = icmp eq i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  ret void
}

define dso_local i64 @"?count@@YA?AUGen@@H@Z"(i32 %a0) presplitcoroutine personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v79 = alloca i32, align 4
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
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
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 0, ptr %t0, align 4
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
  store i32 0, ptr %v82, align 4
  br label %L11
L11:
  %t6 = load i32, ptr %v82, align 4
  %t7 = load i32, ptr %v79, align 4
  %t8 = icmp slt i32 %t6, %t7
  br i1 %t8, label %L12, label %L14
L12:
  %t9 = load i32, ptr %v82, align 4
  invoke void @"?fail_at@@YAXH@Z"(i32 %t9)
          to label %L24 unwind label %L10
L24:
  %t10 = load i32, ptr %v82, align 4
  invoke void @"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m5, i32 %t10)
          to label %L25 unwind label %L10
L25:
  %t11 = invoke zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
          to label %L26 unwind label %L10
L26:
  br i1 %t11, label %L16, label %L15
L15:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = invoke i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
          to label %L27 unwind label %L10
L27:
  store i64 %t13, ptr %m6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 8, i1 false)
  %t14 = load i64, ptr %m7, align 8
  invoke void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m5, i64 %t14)
          to label %L28 unwind label %L10
L28:
  %t15 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  call void @"??1D@@QEAA@XZ"(ptr %v81)
  br label %L2
L16:
  invoke void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
          to label %L29 unwind label %L10
L29:
  br label %L13
L13:
  %t16 = load i32, ptr %v82, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v82, align 4
  br label %L11
L14:
  call void @"??1D@@QEAA@XZ"(ptr %v81)
  invoke void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %m1)
          to label %L30 unwind label %L9
L30:
  br label %L1
L9:
  %cs9 = catchswitch within none [label %L18] unwind to caller
L18:
  %cp18 = catchpad within %cs9 [ptr null, i32 64, ptr null]
  call void @"?unhandled_exception@promise_type@Gen@@QEAAXXZ"(ptr %m1) [ "funclet"(token %cp18) ]
  catchret from %cp18 to label %L1
L1:
  call void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m8)
  %t18 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t18, label %L20, label %L19
L19:
  %t19 = call token @llvm.coro.save(ptr null)
  %t20 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t20, ptr %m9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 8, i1 false)
  %t21 = load i64, ptr %m10, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %m8, i64 %t21)
  %t22 = call i8 @llvm.coro.suspend(token %t19, i1 true)
  switch i8 %t22, label %L3 [
    i8 0, label %L20
    i8 1, label %L21
  ]
L21:
  br label %L2
L20:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  %coro.free = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %coro.allocated = icmp ne ptr %coro.free, null
  br i1 %coro.allocated, label %L22, label %L23
L22:
  %coro.freed.size = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %coro.free, i64 %coro.freed.size)
  br label %L23
L23:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t23 = load i64, ptr %m0, align 8
  ret i64 %t23
L10:
  %cl10 = cleanuppad within none []
  call void @"??1D@@QEAA@XZ"(ptr %v81) [ "funclet"(token %cl10) ]
  cleanupret from %cl10 unwind label %L9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca [8 x i8], align 8
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  %t0 = call i64 @"?count@@YA?AUGen@@H@Z"(i32 5)
  store i64 %t0, ptr %v84, align 8
  store i32 0, ptr %v85, align 4
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %v84)
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBA_NXZ"(ptr %v84)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %v84)
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v85, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v85, align 4
  br label %L3
L3:
  call void @"?resume@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %v84)
  br label %L1
L4:
  %t7 = load i32, ptr %v85, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = call ptr @"?promise@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAAEAUpromise_type@Gen@@XZ"(ptr %v84)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t8, %t12
  %t14 = load i32, ptr @"?ended@@3HA", align 4
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v86, align 4
  call void @"?destroy@?$coroutine_handle@Upromise_type@Gen@@@std@@QEBAXXZ"(ptr %v84)
  %t16 = load i32, ptr %v86, align 4
  ret i32 %t16
}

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
  %v72 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?yield_value@promise_type@Gen@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@Gen@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?return_void@promise_type@Gen@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?unhandled_exception@promise_type@Gen@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 1, ptr %t1, align 4
  ret void
}

$"?unhandled_exception@promise_type@Gen@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@Gen@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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

declare void @_CxxThrowException(ptr, ptr)

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.resume(ptr)

declare i32 @__CxxFrameHandler3(...)

declare i1 @llvm.coro.done(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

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

