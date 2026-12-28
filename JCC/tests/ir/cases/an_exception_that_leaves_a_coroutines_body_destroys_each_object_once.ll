target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?landed@@3HA" = dso_local global i32 0, align 4

@"?current@@3U?$coroutine_handle@X@std@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %a0, i32 %a1, ptr %a2) {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  store ptr %a2, ptr %v70, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v69, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v70, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$go@U?$T@$0A@$0A@@@@@YAXP6A?AU?$T@$0A@$0A@@@UL@@H@Z@Z"(ptr @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z")
  call void @"??$go@U?$T@$00$0A@@@@@YAXP6A?AU?$T@$00$0A@@@UL@@H@Z@Z"(ptr @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z")
  call void @"??$go@U?$T@$00$00@@@@YAXP6A?AU?$T@$00$00@@UL@@H@Z@Z"(ptr @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z")
  call void @"??$go@U?$T@$0A@$0A@@@@@YAXP6A?AU?$T@$0A@$0A@@@UL@@H@Z@Z"(ptr @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z")
  call void @"??$go@U?$T@$00$0A@@@@@YAXP6A?AU?$T@$00$0A@@@UL@@H@Z@Z"(ptr @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z")
  call void @"??$go@U?$T@$00$00@@@@YAXP6A?AU?$T@$00$00@@UL@@H@Z@Z"(ptr @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z")
  call void @"??$go@U?$T@$00$0A@@@@@YAXP6A?AU?$T@$00$0A@@@UL@@H@Z@Z"(ptr @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z")
  call void @"??$go@U?$T@$0A@$00@@@@YAXP6A?AU?$T@$0A@$00@@UL@@H@Z@Z"(ptr @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z")
  ret i32 0
}

define private void @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$0A@$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v120 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v124 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v120, align 8
  store i32 %a1, ptr %v121, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v120, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$0A@$0A@@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$0A@$0A@@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$0A@$0A@@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v124, i32 3)
  %t7 = load i32, ptr %v121, align 4
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %m4, i32 %t7)
  %t9 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m4)
  br i1 %t9, label %L10, label %L9
L9:
  %t10 = call token @llvm.coro.save(ptr null)
  %t11 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t11, label %L12, label %L10
L12:
  %t12 = call i8 @llvm.coro.suspend(token %t10, i1 false)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  %t13 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t13)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L2
L10:
  %t14 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m4)
  call void @"?return_value@promise_type@?$T@$0A@$0A@@@QEAAXH@Z"(ptr %m0, i32 %t14)
  %t15 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t15)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m5)
  %t16 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t16, label %L14, label %L13
L13:
  %t17 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t18 = call i8 @llvm.coro.suspend(token %t17, i1 true)
  switch i8 %t18, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t19 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L16, label %L17
L16:
  %t21 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 %t21)
  br label %L17
L17:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L19, label %L18
L18:
  call void @"??BMid@promise_type@?$T@$0A@$0A@@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L19
L19:
  ret void
}

$"??$once@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$go@U?$T@$0A@$0A@@@@@YAXP6A?AU?$T@$0A@$0A@@@UL@@H@Z@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v143 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  %v147 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  store ptr %a0, ptr %v143, align 8
  store i32 5, ptr %v146, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v146, align 4
  %t1 = icmp sle i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?landed@@3HA", align 4
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load i32, ptr %v146, align 4
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 1)
          to label %L11 unwind label %L5
L11:
  invoke void %t2(ptr sret([8 x i8]) align 8 %v147, ptr %m0, i32 %t3)
          to label %L12 unwind label %L5
L12:
  invoke void @"??B?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %v147, ptr sret([8 x i8]) align 8 %m1)
          to label %L13 unwind label %L5
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?current@@3U?$coroutine_handle@X@std@@A", ptr align 8 %m1, i64 8, i1 false)
  br label %L7
L7:
  %t5 = invoke zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA_NXZ"(ptr %v147)
          to label %L14 unwind label %L5
L14:
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L8, label %L9
L8:
  invoke void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?current@@3U?$coroutine_handle@X@std@@A")
          to label %L15 unwind label %L5
L15:
  br label %L7
L9:
  %t7 = invoke ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAAEAUpromise_type@?$T@$0A@$0A@@@XZ"(ptr %v147)
          to label %L16 unwind label %L5
L16:
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = invoke i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t9)
          to label %L17 unwind label %L5
L17:
  call void @"??1?$T@$0A@$0A@@@QEAA@XZ"(ptr %v147)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v148]
  %t11 = load i32, ptr %v148, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L6
L6:
  %t13 = load i32, ptr @"?landed@@3HA", align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t13)
  br label %L3
L3:
  %t15 = load i32, ptr %v146, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v146, align 4
  br label %L1
L4:
  ret void
}

$"??$go@U?$T@$0A@$0A@@@@@YAXP6A?AU?$T@$0A@$0A@@@UL@@H@Z@Z" = comdat any

define private void @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$00$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v120 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v124 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v120, align 8
  store i32 %a1, ptr %v121, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v120, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$00$0A@@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$00$0A@@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$0A@@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$00$0A@@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v124, i32 3)
  %t7 = load i32, ptr %v121, align 4
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %m4, i32 %t7)
  %t9 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m4)
  br i1 %t9, label %L10, label %L9
L9:
  %t10 = call token @llvm.coro.save(ptr null)
  %t11 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t11, label %L12, label %L10
L12:
  %t12 = call i8 @llvm.coro.suspend(token %t10, i1 false)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  %t13 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t13)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L2
L10:
  %t14 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m4)
  call void @"?return_value@promise_type@?$T@$00$0A@@@QEAAXH@Z"(ptr %m0, i32 %t14)
  %t15 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t15)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$00$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m5)
  %t16 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t16, label %L14, label %L13
L13:
  %t17 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t18 = call i8 @llvm.coro.suspend(token %t17, i1 true)
  switch i8 %t18, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t19 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L16, label %L17
L16:
  %t21 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 %t21)
  br label %L17
L17:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L19, label %L18
L18:
  call void @"??BMid@promise_type@?$T@$00$0A@@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L19
L19:
  ret void
}

$"??$once@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$go@U?$T@$00$0A@@@@@YAXP6A?AU?$T@$00$0A@@@UL@@H@Z@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v143 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  %v147 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  store ptr %a0, ptr %v143, align 8
  store i32 5, ptr %v146, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v146, align 4
  %t1 = icmp sle i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?landed@@3HA", align 4
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load i32, ptr %v146, align 4
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 1)
          to label %L11 unwind label %L5
L11:
  invoke void %t2(ptr sret([8 x i8]) align 8 %v147, ptr %m0, i32 %t3)
          to label %L12 unwind label %L5
L12:
  invoke void @"??B?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %v147, ptr sret([8 x i8]) align 8 %m1)
          to label %L13 unwind label %L5
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?current@@3U?$coroutine_handle@X@std@@A", ptr align 8 %m1, i64 8, i1 false)
  br label %L7
L7:
  %t5 = invoke zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA_NXZ"(ptr %v147)
          to label %L14 unwind label %L5
L14:
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L8, label %L9
L8:
  invoke void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?current@@3U?$coroutine_handle@X@std@@A")
          to label %L15 unwind label %L5
L15:
  br label %L7
L9:
  %t7 = invoke ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAAEAUpromise_type@?$T@$00$0A@@@XZ"(ptr %v147)
          to label %L16 unwind label %L5
L16:
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = invoke i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t9)
          to label %L17 unwind label %L5
L17:
  call void @"??1?$T@$00$0A@@@QEAA@XZ"(ptr %v147)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v148]
  %t11 = load i32, ptr %v148, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L6
L6:
  %t13 = load i32, ptr @"?landed@@3HA", align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t13)
  br label %L3
L3:
  %t15 = load i32, ptr %v146, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v146, align 4
  br label %L1
L4:
  ret void
}

$"??$go@U?$T@$00$0A@@@@@YAXP6A?AU?$T@$00$0A@@@UL@@H@Z@Z" = comdat any

define private void @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$00$00@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %v120 = alloca ptr, align 8
  %v121 = alloca i32, align 4
  %v124 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v120, align 8
  store i32 %a1, ptr %v121, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v120, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$00$00@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$00$00@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$00@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$00$00@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v124, i32 3)
  %t7 = load i32, ptr %v121, align 4
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %m4, i32 %t7)
  %t9 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m4)
  br i1 %t9, label %L10, label %L9
L9:
  %t10 = call token @llvm.coro.save(ptr null)
  %t11 = call i1 @llvm.coro.await.suspend.bool(ptr %m4, ptr %coro.frame, ptr @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t11, label %L12, label %L10
L12:
  %t12 = call i8 @llvm.coro.suspend(token %t10, i1 false)
  switch i8 %t12, label %L3 [
    i8 0, label %L10
    i8 1, label %L11
  ]
L11:
  %t13 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t13)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L2
L10:
  %t14 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m4)
  call void @"?return_value@promise_type@?$T@$00$00@@QEAAXH@Z"(ptr %m0, i32 %t14)
  %t15 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t15)
  call void @"??1L@@QEAA@XZ"(ptr %v124)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$00$00@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m5)
  %t16 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m5)
  br i1 %t16, label %L14, label %L13
L13:
  %t17 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m5, ptr %coro.frame, ptr @"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t18 = call i8 @llvm.coro.suspend(token %t17, i1 true)
  switch i8 %t18, label %L3 [
    i8 0, label %L14
    i8 1, label %L15
  ]
L15:
  br label %L2
L14:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m5)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t19 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L16, label %L17
L16:
  %t21 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 %t21)
  br label %L17
L17:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L19, label %L18
L18:
  call void @"??BMid@promise_type@?$T@$00$00@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L19
L19:
  ret void
}

$"??$once@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$go@U?$T@$00$00@@@@YAXP6A?AU?$T@$00$00@@UL@@H@Z@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v143 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  %v147 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  store ptr %a0, ptr %v143, align 8
  store i32 5, ptr %v146, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v146, align 4
  %t1 = icmp sle i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?landed@@3HA", align 4
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load i32, ptr %v146, align 4
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 1)
          to label %L11 unwind label %L5
L11:
  invoke void %t2(ptr sret([8 x i8]) align 8 %v147, ptr %m0, i32 %t3)
          to label %L12 unwind label %L5
L12:
  invoke void @"??B?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %v147, ptr sret([8 x i8]) align 8 %m1)
          to label %L13 unwind label %L5
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?current@@3U?$coroutine_handle@X@std@@A", ptr align 8 %m1, i64 8, i1 false)
  br label %L7
L7:
  %t5 = invoke zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA_NXZ"(ptr %v147)
          to label %L14 unwind label %L5
L14:
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L8, label %L9
L8:
  invoke void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?current@@3U?$coroutine_handle@X@std@@A")
          to label %L15 unwind label %L5
L15:
  br label %L7
L9:
  %t7 = invoke ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAAEAUpromise_type@?$T@$00$00@@XZ"(ptr %v147)
          to label %L16 unwind label %L5
L16:
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = invoke i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t9)
          to label %L17 unwind label %L5
L17:
  call void @"??1?$T@$00$00@@QEAA@XZ"(ptr %v147)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v148]
  %t11 = load i32, ptr %v148, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L6
L6:
  %t13 = load i32, ptr @"?landed@@3HA", align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t13)
  br label %L3
L3:
  %t15 = load i32, ptr %v146, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v146, align 4
  br label %L1
L4:
  ret void
}

$"??$go@U?$T@$00$00@@@@YAXP6A?AU?$T@$00$00@@UL@@H@Z@Z" = comdat any

define private void @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$0A@$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %v126 = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v130 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v126, align 8
  store i32 %a1, ptr %v127, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v126, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$0A@$0A@@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$0A@$0A@@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$0A@$0A@@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v130, i32 3)
  %t7 = call ptr @"??0L@@QEAA@H@Z"(ptr %m4, i32 21)
  %t8 = load i32, ptr %v127, align 4
  %t9 = icmp sgt i32 %t8, 1
  br i1 %t9, label %L9, label %L10
L9:
  %t10 = load i32, ptr %v127, align 4
  %t11 = call ptr @"??0A@@QEAA@H@Z"(ptr %m5, i32 %t10)
  store i8 1, ptr %m6, align 1
  %t12 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m5)
  br i1 %t12, label %L13, label %L12
L12:
  %t13 = call token @llvm.coro.save(ptr null)
  %t14 = call i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t14, label %L15, label %L13
L15:
  %t15 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  %t16 = load i8, ptr %m6, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L16, label %L17
L16:
  %t18 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t18)
  store i8 0, ptr %m6, align 1
  br label %L17
L17:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L2
L13:
  %t19 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m5)
  br label %L11
L10:
  br label %L11
L11:
  %t20 = phi i32 [ %t19, %L13 ], [ 4, %L10 ]
  %t21 = call ptr @"??0L@@QEAA@H@Z"(ptr %m7, i32 20)
  %t22 = call i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %m7, i32 %t20, ptr %m4)
  call void @"?return_value@promise_type@?$T@$0A@$0A@@@QEAAXH@Z"(ptr %m0, i32 %t22)
  call void @"??1L@@QEAA@XZ"(ptr %m7)
  %t23 = load i8, ptr %m6, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L18, label %L19
L18:
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t25)
  store i8 0, ptr %m6, align 1
  br label %L19
L19:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t26 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t26, label %L21, label %L20
L20:
  %t27 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m8, ptr %coro.frame, ptr @"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t28 = call i8 @llvm.coro.suspend(token %t27, i1 true)
  switch i8 %t28, label %L3 [
    i8 0, label %L21
    i8 1, label %L22
  ]
L22:
  br label %L2
L21:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t29 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L23, label %L24
L23:
  %t31 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t29, i64 %t31)
  br label %L24
L24:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L26, label %L25
L25:
  call void @"??BMid@promise_type@?$T@$0A@$0A@@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L26
L26:
  ret void
}

$"??$among@U?$T@$0A@$0A@@@@@YA?AU?$T@$0A@$0A@@@UL@@H@Z" = comdat any

define private void @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$00$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %v126 = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v130 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v126, align 8
  store i32 %a1, ptr %v127, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v126, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$00$0A@@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$00$0A@@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$0A@@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$00$0A@@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v130, i32 3)
  %t7 = call ptr @"??0L@@QEAA@H@Z"(ptr %m4, i32 21)
  %t8 = load i32, ptr %v127, align 4
  %t9 = icmp sgt i32 %t8, 1
  br i1 %t9, label %L9, label %L10
L9:
  %t10 = load i32, ptr %v127, align 4
  %t11 = call ptr @"??0A@@QEAA@H@Z"(ptr %m5, i32 %t10)
  store i8 1, ptr %m6, align 1
  %t12 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m5)
  br i1 %t12, label %L13, label %L12
L12:
  %t13 = call token @llvm.coro.save(ptr null)
  %t14 = call i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t14, label %L15, label %L13
L15:
  %t15 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  %t16 = load i8, ptr %m6, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L16, label %L17
L16:
  %t18 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t18)
  store i8 0, ptr %m6, align 1
  br label %L17
L17:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L2
L13:
  %t19 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m5)
  br label %L11
L10:
  br label %L11
L11:
  %t20 = phi i32 [ %t19, %L13 ], [ 4, %L10 ]
  %t21 = call ptr @"??0L@@QEAA@H@Z"(ptr %m7, i32 20)
  %t22 = call i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %m7, i32 %t20, ptr %m4)
  call void @"?return_value@promise_type@?$T@$00$0A@@@QEAAXH@Z"(ptr %m0, i32 %t22)
  call void @"??1L@@QEAA@XZ"(ptr %m7)
  %t23 = load i8, ptr %m6, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L18, label %L19
L18:
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t25)
  store i8 0, ptr %m6, align 1
  br label %L19
L19:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$00$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t26 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t26, label %L21, label %L20
L20:
  %t27 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m8, ptr %coro.frame, ptr @"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t28 = call i8 @llvm.coro.suspend(token %t27, i1 true)
  switch i8 %t28, label %L3 [
    i8 0, label %L21
    i8 1, label %L22
  ]
L22:
  br label %L2
L21:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t29 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L23, label %L24
L23:
  %t31 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t29, i64 %t31)
  br label %L24
L24:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L26, label %L25
L25:
  call void @"??BMid@promise_type@?$T@$00$0A@@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L26
L26:
  ret void
}

$"??$among@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z" = comdat any

define private void @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$00$00@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %v126 = alloca ptr, align 8
  %v127 = alloca i32, align 4
  %v130 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v126, align 8
  store i32 %a1, ptr %v127, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v126, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$00$00@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$00$00@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$00@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$00$00@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v130, i32 3)
  %t7 = call ptr @"??0L@@QEAA@H@Z"(ptr %m4, i32 21)
  %t8 = load i32, ptr %v127, align 4
  %t9 = icmp sgt i32 %t8, 1
  br i1 %t9, label %L9, label %L10
L9:
  %t10 = load i32, ptr %v127, align 4
  %t11 = call ptr @"??0A@@QEAA@H@Z"(ptr %m5, i32 %t10)
  store i8 1, ptr %m6, align 1
  %t12 = call zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m5)
  br i1 %t12, label %L13, label %L12
L12:
  %t13 = call token @llvm.coro.save(ptr null)
  %t14 = call i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__1")
  br i1 %t14, label %L15, label %L13
L15:
  %t15 = call i8 @llvm.coro.suspend(token %t13, i1 false)
  switch i8 %t15, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  %t16 = load i8, ptr %m6, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L16, label %L17
L16:
  %t18 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t18)
  store i8 0, ptr %m6, align 1
  br label %L17
L17:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L2
L13:
  %t19 = call i32 @"?await_resume@A@@QEAAHXZ"(ptr %m5)
  br label %L11
L10:
  br label %L11
L11:
  %t20 = phi i32 [ %t19, %L13 ], [ 4, %L10 ]
  %t21 = call ptr @"??0L@@QEAA@H@Z"(ptr %m7, i32 20)
  %t22 = call i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %m7, i32 %t20, ptr %m4)
  call void @"?return_value@promise_type@?$T@$00$00@@QEAAXH@Z"(ptr %m0, i32 %t22)
  call void @"??1L@@QEAA@XZ"(ptr %m7)
  %t23 = load i8, ptr %m6, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L18, label %L19
L18:
  %t25 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t25)
  store i8 0, ptr %m6, align 1
  br label %L19
L19:
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v130)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$00$00@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m8)
  %t26 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m8)
  br i1 %t26, label %L21, label %L20
L20:
  %t27 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m8, ptr %coro.frame, ptr @"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t28 = call i8 @llvm.coro.suspend(token %t27, i1 true)
  switch i8 %t28, label %L3 [
    i8 0, label %L21
    i8 1, label %L22
  ]
L22:
  br label %L2
L21:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m8)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t29 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L23, label %L24
L23:
  %t31 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t29, i64 %t31)
  br label %L24
L24:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L26, label %L25
L25:
  call void @"??BMid@promise_type@?$T@$00$00@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L26
L26:
  ret void
}

$"??$among@U?$T@$00$00@@@@YA?AU?$T@$00$00@@UL@@H@Z" = comdat any

define private void @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$00$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %v132 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v136 = alloca [4 x i8], align 4
  %v137 = alloca i32, align 4
  %v138 = alloca [4 x i8], align 4
  %v139 = alloca i32, align 4
  store ptr %a0, ptr %v132, align 8
  store i32 %a1, ptr %v133, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v132, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$00$0A@@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$00$0A@@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$0A@@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$00$0A@@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v136, i32 3)
  store i32 0, ptr %v137, align 4
  %t7 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v138, i32 4)
          to label %L23 unwind label %L9
L23:
  %t8 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m4, i32 21)
          to label %L24 unwind label %L9
L24:
  %t9 = load i32, ptr %v133, align 4
  %t10 = invoke ptr @"??0A@@QEAA@H@Z"(ptr %m5, i32 %t9)
          to label %L25 unwind label %L9
L25:
  %t11 = invoke zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m5)
          to label %L26 unwind label %L9
L26:
  br i1 %t11, label %L12, label %L11
L11:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = invoke i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__1")
          to label %L27 unwind label %L9
L27:
  br i1 %t13, label %L14, label %L12
L14:
  %t14 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t14, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  %t15 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t15)
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v138)
  call void @"??1L@@QEAA@XZ"(ptr %v136)
  br label %L2
L12:
  %t16 = invoke i32 @"?await_resume@A@@QEAAHXZ"(ptr %m5)
          to label %L28 unwind label %L9
L28:
  %t17 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m6, i32 20)
          to label %L29 unwind label %L9
L29:
  %t18 = invoke i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %m6, i32 %t16, ptr %m4)
          to label %L30 unwind label %L9
L30:
  store i32 %t18, ptr %v137, align 4
  call void @"??1L@@QEAA@XZ"(ptr %m6)
  %t19 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t19)
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v138)
  br label %L10
L9:
  %cs9 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs9 [ptr @"??_R0H@8", i32 0, ptr %v139]
  %t20 = load i32, ptr %v139, align 4
  store i32 %t20, ptr %v137, align 4
  catchret from %cp15 to label %L10
L10:
  %t21 = load i32, ptr %v137, align 4
  call void @"?return_value@promise_type@?$T@$00$0A@@@QEAAXH@Z"(ptr %m0, i32 %t21)
  call void @"??1L@@QEAA@XZ"(ptr %v136)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$00$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m7)
  %t22 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t22, label %L17, label %L16
L16:
  %t23 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m7, ptr %coro.frame, ptr @"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t24 = call i8 @llvm.coro.suspend(token %t23, i1 true)
  switch i8 %t24, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t25 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L19, label %L20
L19:
  %t27 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t25, i64 %t27)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L22, label %L21
L21:
  call void @"??BMid@promise_type@?$T@$00$0A@@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L22
L22:
  ret void
}

$"??$handled@U?$T@$00$0A@@@@@YA?AU?$T@$00$0A@@@UL@@H@Z" = comdat any

define private void @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@Start@promise_type@?$T@$0A@$00@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private i1 @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %coro.awaiter, i64 %t1)
  ret i1 %t2
}

define private void @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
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

define linkonce_odr dso_local void @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, i32 %a1) presplitcoroutine comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %v132 = alloca ptr, align 8
  %v133 = alloca i32, align 4
  %v136 = alloca [4 x i8], align 4
  %v137 = alloca i32, align 4
  %v138 = alloca [4 x i8], align 4
  %v139 = alloca i32, align 4
  store ptr %a0, ptr %v132, align 8
  store i32 %a1, ptr %v133, align 4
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
  %t0 = call ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %a0)
  store ptr %m1, ptr %v132, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 60)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?get_return_object@promise_type@?$T@$0A@$00@@QEAA?AUMid@12@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m2)
  call void @"?initial_suspend@promise_type@?$T@$0A@$00@@QEAA?AUStart@12@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %m3)
  %t3 = call zeroext i1 @"?await_ready@Start@promise_type@?$T@$0A@$00@@QEAA_NXZ"(ptr %m3)
  br i1 %t3, label %L7, label %L6
L6:
  %t4 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__0") nounwind
  %t5 = call i8 @llvm.coro.suspend(token %t4, i1 false)
  switch i8 %t5, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  br label %L2
L7:
  call void @"?await_resume@Start@promise_type@?$T@$0A@$00@@QEAAXXZ"(ptr %m3)
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %v136, i32 3)
  store i32 0, ptr %v137, align 4
  %t7 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %v138, i32 4)
          to label %L23 unwind label %L9
L23:
  %t8 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m4, i32 21)
          to label %L24 unwind label %L9
L24:
  %t9 = load i32, ptr %v133, align 4
  %t10 = invoke ptr @"??0A@@QEAA@H@Z"(ptr %m5, i32 %t9)
          to label %L25 unwind label %L9
L25:
  %t11 = invoke zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %m5)
          to label %L26 unwind label %L9
L26:
  br i1 %t11, label %L12, label %L11
L11:
  %t12 = call token @llvm.coro.save(ptr null)
  %t13 = invoke i1 @llvm.coro.await.suspend.bool(ptr %m5, ptr %coro.frame, ptr @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__1")
          to label %L27 unwind label %L9
L27:
  br i1 %t13, label %L14, label %L12
L14:
  %t14 = call i8 @llvm.coro.suspend(token %t12, i1 false)
  switch i8 %t14, label %L3 [
    i8 0, label %L12
    i8 1, label %L13
  ]
L13:
  %t15 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t15)
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v138)
  call void @"??1L@@QEAA@XZ"(ptr %v136)
  br label %L2
L12:
  %t16 = invoke i32 @"?await_resume@A@@QEAAHXZ"(ptr %m5)
          to label %L28 unwind label %L9
L28:
  %t17 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m6, i32 20)
          to label %L29 unwind label %L9
L29:
  %t18 = invoke i32 @"?take@@YAHAEBUL@@H0@Z"(ptr %m6, i32 %t16, ptr %m4)
          to label %L30 unwind label %L9
L30:
  store i32 %t18, ptr %v137, align 4
  call void @"??1L@@QEAA@XZ"(ptr %m6)
  %t19 = getelementptr inbounds i8, ptr %m5, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t19)
  call void @"??1L@@QEAA@XZ"(ptr %m4)
  call void @"??1L@@QEAA@XZ"(ptr %v138)
  br label %L10
L9:
  %cs9 = catchswitch within none [label %L15] unwind to caller
L15:
  %cp15 = catchpad within %cs9 [ptr @"??_R0H@8", i32 0, ptr %v139]
  %t20 = load i32, ptr %v139, align 4
  store i32 %t20, ptr %v137, align 4
  catchret from %cp15 to label %L10
L10:
  %t21 = load i32, ptr %v137, align 4
  call void @"?return_value@promise_type@?$T@$0A@$00@@QEAAXH@Z"(ptr %m0, i32 %t21)
  call void @"??1L@@QEAA@XZ"(ptr %v136)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$T@$0A@$00@@QEAA?AUsuspend_always@std@@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m7)
  %t22 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m7)
  br i1 %t22, label %L17, label %L16
L16:
  %t23 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m7, ptr %coro.frame, ptr @"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z.__await_suspend_wrapper__2") nounwind
  %t24 = call i8 @llvm.coro.suspend(token %t23, i1 true)
  switch i8 %t24, label %L3 [
    i8 0, label %L17
    i8 1, label %L18
  ]
L18:
  br label %L2
L17:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m7)
  br label %L2
L2:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  %t25 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L19, label %L20
L19:
  %t27 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t25, i64 %t27)
  br label %L20
L20:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  br i1 %coro.end, label %L22, label %L21
L21:
  call void @"??BMid@promise_type@?$T@$0A@$00@@QEAA?AU2@XZ"(ptr %m2, ptr sret([8 x i8]) align 8 %ret)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @"??1L@@QEAA@XZ"(ptr %a0)
  br label %L22
L22:
  ret void
}

$"??$handled@U?$T@$0A@$00@@@@YA?AU?$T@$0A@$00@@UL@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$go@U?$T@$0A@$00@@@@YAXP6A?AU?$T@$0A@$00@@UL@@H@Z@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v143 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  %v147 = alloca [8 x i8], align 8
  %v148 = alloca i32, align 4
  store ptr %a0, ptr %v143, align 8
  store i32 5, ptr %v146, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v146, align 4
  %t1 = icmp sle i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  store i32 0, ptr @"?landed@@3HA", align 4
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load i32, ptr %v146, align 4
  %t4 = invoke ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 1)
          to label %L11 unwind label %L5
L11:
  invoke void %t2(ptr sret([8 x i8]) align 8 %v147, ptr %m0, i32 %t3)
          to label %L12 unwind label %L5
L12:
  invoke void @"??B?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %v147, ptr sret([8 x i8]) align 8 %m1)
          to label %L13 unwind label %L5
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?current@@3U?$coroutine_handle@X@std@@A", ptr align 8 %m1, i64 8, i1 false)
  br label %L7
L7:
  %t5 = invoke zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA_NXZ"(ptr %v147)
          to label %L14 unwind label %L5
L14:
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L8, label %L9
L8:
  invoke void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr @"?current@@3U?$coroutine_handle@X@std@@A")
          to label %L15 unwind label %L5
L15:
  br label %L7
L9:
  %t7 = invoke ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAAEAUpromise_type@?$T@$0A@$00@@XZ"(ptr %v147)
          to label %L16 unwind label %L5
L16:
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = invoke i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t9)
          to label %L17 unwind label %L5
L17:
  call void @"??1?$T@$0A@$00@@QEAA@XZ"(ptr %v147)
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L10] unwind to caller
L10:
  %cp10 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr %v148]
  %t11 = load i32, ptr %v148, align 4
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11) [ "funclet"(token %cp10) ]
  catchret from %cp10 to label %L6
L6:
  %t13 = load i32, ptr @"?landed@@3HA", align 4
  %t14 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t13)
  br label %L3
L3:
  %t15 = load i32, ptr %v146, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v146, align 4
  br label %L1
L4:
  ret void
}

$"??$go@U?$T@$0A@$00@@@@YAXP6A?AU?$T@$0A@$00@@UL@@H@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v65, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v65, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$T@$0A@$0A@@@QEAA?AUMid@12@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mid@promise_type@?$T@$0A@$0A@@@QEAA@PEAU12@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?get_return_object@promise_type@?$T@$0A@$0A@@@QEAA?AUMid@12@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUStart@12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 61)
  ret void
}

$"?initial_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUStart@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Start@promise_type@?$T@$0A@$0A@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Start@promise_type@?$T@$0A@$0A@@@QEAA_NXZ" = comdat any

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

define linkonce_odr dso_local void @"?await_suspend@Start@promise_type@?$T@$0A@$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v104, align 8
  ret void
}

$"?await_suspend@Start@promise_type@?$T@$0A@$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sge i32 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?landed@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?landed@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t6)
  br label %L3
L3:
  br label %L1
L1:
  %t8 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?await_resume@Start@promise_type@?$T@$0A@$0A@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Start@promise_type@?$T@$0A@$0A@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v77, align 4
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %t3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@A@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 6
  ret i1 %t2
}

$"?await_ready@A@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v80 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 7
  br i1 %t2, label %L1, label %L2
L1:
  store i32 7, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 @"?current@@3U?$coroutine_handle@X@std@@A", ptr align 8 %v80, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 8
  ret i1 %t5
}

$"?await_suspend@A@@QEAA_NU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?await_resume@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 5
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

$"?await_resume@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$T@$0A@$0A@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = sub nsw i32 0, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?return_value@promise_type@?$T@$0A@$0A@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$T@$0A@$0A@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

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
  %v48 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v48, align 8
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

define linkonce_odr dso_local void @"??BMid@promise_type@?$T@$0A@$0A@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 0, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$0A@@@@Z"(ptr %t7)
  store i64 %t8, ptr %m1, align 8
  %t9 = load i64, ptr %m1, align 8
  %t10 = call ptr @"??0?$T@$0A@$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@@Z"(ptr %ret, i64 %t9)
  ret void
}

$"??BMid@promise_type@?$T@$0A@$0A@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@X@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAAEAUpromise_type@?$T@$0A@$0A@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAAEAUpromise_type@?$T@$0A@$0A@@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$T@$0A@$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$T@$0A@$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$T@$00$0A@@@QEAA?AUMid@12@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mid@promise_type@?$T@$00$0A@@@QEAA@PEAU12@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?get_return_object@promise_type@?$T@$00$0A@@@QEAA?AUMid@12@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$T@$00$0A@@@QEAA?AUStart@12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 61)
  ret void
}

$"?initial_suspend@promise_type@?$T@$00$0A@@@QEAA?AUStart@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$0A@@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@Start@promise_type@?$T@$00$0A@@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Start@promise_type@?$T@$00$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v104, align 8
  ret void
}

$"?await_suspend@Start@promise_type@?$T@$00$0A@@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@Start@promise_type@?$T@$00$0A@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Start@promise_type@?$T@$00$0A@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$T@$00$0A@@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = sub nsw i32 0, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?return_value@promise_type@?$T@$00$0A@@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$T@$00$0A@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$T@$00$0A@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??BMid@promise_type@?$T@$00$0A@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 0, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$0A@@@@Z"(ptr %t7)
  store i64 %t8, ptr %m1, align 8
  %t9 = load i64, ptr %m1, align 8
  %t10 = call ptr @"??0?$T@$00$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@@Z"(ptr %ret, i64 %t9)
  ret void
}

$"??BMid@promise_type@?$T@$00$0A@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAAEAUpromise_type@?$T@$00$0A@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAAEAUpromise_type@?$T@$00$0A@@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$T@$00$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$T@$00$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$T@$00$00@@QEAA?AUMid@12@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mid@promise_type@?$T@$00$00@@QEAA@PEAU12@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?get_return_object@promise_type@?$T@$00$00@@QEAA?AUMid@12@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$T@$00$00@@QEAA?AUStart@12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 61)
  ret void
}

$"?initial_suspend@promise_type@?$T@$00$00@@QEAA?AUStart@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Start@promise_type@?$T@$00$00@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@Start@promise_type@?$T@$00$00@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Start@promise_type@?$T@$00$00@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v104, align 8
  ret void
}

$"?await_suspend@Start@promise_type@?$T@$00$00@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@Start@promise_type@?$T@$00$00@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Start@promise_type@?$T@$00$00@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$T@$00$00@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = sub nsw i32 0, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?return_value@promise_type@?$T@$00$00@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$T@$00$00@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$T@$00$00@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??BMid@promise_type@?$T@$00$00@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 0, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$00@@@Z"(ptr %t7)
  store i64 %t8, ptr %m1, align 8
  %t9 = load i64, ptr %m1, align 8
  %t10 = call ptr @"??0?$T@$00$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@@Z"(ptr %ret, i64 %t9)
  ret void
}

$"??BMid@promise_type@?$T@$00$00@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAAEAUpromise_type@?$T@$00$00@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAAEAUpromise_type@?$T@$00$00@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$T@$00$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$T@$00$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$T@$0A@$00@@QEAA?AUMid@12@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Mid@promise_type@?$T@$0A@$00@@QEAA@PEAU12@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"?get_return_object@promise_type@?$T@$0A@$00@@QEAA?AUMid@12@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$T@$0A@$00@@QEAA?AUStart@12@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 61)
  ret void
}

$"?initial_suspend@promise_type@?$T@$0A@$00@@QEAA?AUStart@12@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@Start@promise_type@?$T@$0A@$00@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@Start@promise_type@?$T@$0A@$00@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@Start@promise_type@?$T@$0A@$00@@QEAAXU?$coroutine_handle@X@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v104, align 8
  ret void
}

$"?await_suspend@Start@promise_type@?$T@$0A@$00@@QEAAXU?$coroutine_handle@X@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@Start@promise_type@?$T@$0A@$00@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@Start@promise_type@?$T@$0A@$00@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_value@promise_type@?$T@$0A@$00@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = sub nsw i32 0, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?return_value@promise_type@?$T@$0A@$00@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$T@$0A@$00@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$T@$0A@$00@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"??BMid@promise_type@?$T@$0A@$00@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 0, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$00@@@Z"(ptr %t7)
  store i64 %t8, ptr %m1, align 8
  %t9 = load i64, ptr %m1, align 8
  %t10 = call ptr @"??0?$T@$0A@$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@@Z"(ptr %ret, i64 %t9)
  ret void
}

$"??BMid@promise_type@?$T@$0A@$00@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"??B?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"??B?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA?AU?$coroutine_handle@X@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAAEAUpromise_type@?$T@$0A@$00@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAAEAUpromise_type@?$T@$0A@$00@@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$T@$0A@$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAXXZ"(ptr %t3)
  br label %L3
L3:
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$T@$0A@$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@promise_type@?$T@$0A@$0A@@@QEAA@PEAU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %t1, i32 50)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v96, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mid@promise_type@?$T@$0A@$0A@@@QEAA@PEAU12@@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$0A@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$0A@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$T@$0A@$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v113, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$T@$0A@$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$0A@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@promise_type@?$T@$00$0A@@@QEAA@PEAU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %t1, i32 50)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v96, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mid@promise_type@?$T@$00$0A@@@QEAA@PEAU12@@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$0A@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$0A@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$T@$00$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v113, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$T@$00$0A@@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$0A@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@promise_type@?$T@$00$00@@QEAA@PEAU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %t1, i32 50)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v96, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mid@promise_type@?$T@$00$00@@QEAA@PEAU12@@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$00@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$00$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$T@$00$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v113, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$T@$00$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$T@$00$00@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Mid@promise_type@?$T@$0A@$00@@QEAA@PEAU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@@QEAA@H@Z"(ptr %t1, i32 50)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v96, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Mid@promise_type@?$T@$0A@$00@@QEAA@PEAU12@@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$00@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@SA?AU12@AEAUpromise_type@?$T@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$T@$0A@$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %v113, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$T@$0A@$00@@QEAA@U?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$T@$0A@$00@@@std@@QEBAXXZ" = comdat any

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

declare void @_CxxThrowException(ptr, ptr)

declare i1 @llvm.coro.done(ptr)

declare void @llvm.coro.resume(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [9 x i8] c"done %d \00", align 1

@.str.1 = private unnamed_addr constant [11 x i8] c"caught %d \00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"(%d)\0A\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"d%d \00", align 1

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

