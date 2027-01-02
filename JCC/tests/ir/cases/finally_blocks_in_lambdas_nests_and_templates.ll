target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?crash@@YAXXZ"() noinline {
L0:
  store atomic volatile i32 1, ptr null release, align 4
  ret void
}

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v14, align 4
  ret i32 %t4
}

define internal void @"?fin$0@0@lambda.0@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.0", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.0", ptr %seh.frame, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load i32, ptr %seh.v1, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %seh.v1, align 4
  %t3 = load i32, ptr %seh.v1, align 4
  %t4 = call i32 @"?g@@YAHH@Z"(i32 %t3)
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v33, ptr %v34)
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %v34, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v33, align 4
  %t2 = invoke i32 @"?g@@YAHH@Z"(i32 %t1) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t3 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.0@@"(i8 noundef 0, ptr noundef %t3)
  %t4 = load i32, ptr %v34, align 4
  ret i32 %t4
L2:
  %cl2 = cleanuppad within none []
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.0@@"(i8 noundef 1, ptr noundef %t5) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define dso_local i32 @"?lam@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v30, align 4
  %t1 = call i32 @"lambda.0"(ptr %v32, i32 %t0)
  ret i32 %t1
}

define internal noundef i32 @"?filt$0@0@lambda.1@@"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"lambda.1", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.1", ptr %seh.f0, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v38 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v38)
  store i32 %a0, ptr %v38, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@lambda.1@@"]
  catchret from %cp3 to label %L4
L4:
  %t0 = load i32, ptr %v38, align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr %v38, align 4
  br label %L2
L2:
  %t2 = load i32, ptr %v38, align 4
  ret i32 %t2
}

define dso_local i32 @"?lamc@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v37 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v35, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v35, align 4
  %t1 = call i32 @"lambda.1"(ptr %v37, i32 %t0)
  ret i32 %t1
}

define internal void @"?fin$1@0@nest@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.u1 = call ptr @llvm.localrecover(ptr @"?fin$0@0@nest@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.f1 = load ptr, ptr %seh.u1, align 8
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?nest@@YAHH@Z", ptr %seh.f1, i32 0)
  %t0 = call i32 @"?g@@YAHH@Z"(i32 5)
  %t1 = load i32, ptr %seh.v0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %seh.v0, align 4
  ret void
}

define internal void @"?fin$0@0@nest@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) personality ptr @__C_specific_handler {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?nest@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.up = alloca ptr, align 8
  store ptr %seh.frame, ptr %seh.up, align 8
  call void (...) @llvm.localescape(ptr %seh.up)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"?g@@YAHH@Z"(i32 4) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t1 = call ptr @llvm.localaddress()
  call void @"?fin$1@0@nest@@YAHH@Z"(i8 noundef 0, ptr noundef %t1)
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = call i32 @"?g@@YAHH@Z"(i32 %t2)
  ret void
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$1@0@nest@@YAHH@Z"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define dso_local i32 @"?nest@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v39 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v39)
  store i32 %a0, ptr %v39, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v39, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@nest@@YAHH@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v39, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@nest@@YAHH@Z"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$2@0@nest3@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.u1 = call ptr @llvm.localrecover(ptr @"?fin$1@0@nest3@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.f1 = load ptr, ptr %seh.u1, align 8
  %seh.u2 = call ptr @llvm.localrecover(ptr @"?fin$0@0@nest3@@YAHH@Z", ptr %seh.f1, i32 0)
  %seh.f2 = load ptr, ptr %seh.u2, align 8
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?nest3@@YAHH@Z", ptr %seh.f2, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr %seh.v0, align 4
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = call i32 @"?g@@YAHH@Z"(i32 %t2)
  ret void
}

define internal void @"?fin$1@0@nest3@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) personality ptr @__C_specific_handler {
L0:
  %seh.up = alloca ptr, align 8
  store ptr %seh.frame, ptr %seh.up, align 8
  call void (...) @llvm.localescape(ptr %seh.up)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"?g@@YAHH@Z"(i32 2) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t1 = call ptr @llvm.localaddress()
  call void @"?fin$2@0@nest3@@YAHH@Z"(i8 noundef 0, ptr noundef %t1)
  ret void
L2:
  %cl2 = cleanuppad within none []
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$2@0@nest3@@YAHH@Z"(i8 noundef 1, ptr noundef %t2) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@nest3@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) personality ptr @__C_specific_handler {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?nest3@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.up = alloca ptr, align 8
  store ptr %seh.frame, ptr %seh.up, align 8
  call void (...) @llvm.localescape(ptr %seh.up)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$1@0@nest3@@YAHH@Z"(i8 noundef 0, ptr noundef %t2)
  ret void
L2:
  %cl2 = cleanuppad within none []
  %t3 = call ptr @llvm.localaddress()
  call void @"?fin$1@0@nest3@@YAHH@Z"(i8 noundef 1, ptr noundef %t3) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define dso_local i32 @"?nest3@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v41 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v41)
  store i32 %a0, ptr %v41, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L7 unwind label %L4
L7:
  br label %L3
L3:
  %t0 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@nest3@@YAHH@Z"(i8 noundef 0, ptr noundef %t0) noinline
          to label %L8 unwind label %L1
L8:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr null]
  catchret from %cp5 to label %L6
L6:
  %t1 = call i32 @"?g@@YAHH@Z"(i32 9)
  br label %L2
L2:
  %t2 = load i32, ptr %v41, align 4
  ret i32 %t2
L4:
  %cl4 = cleanuppad within none []
  %t3 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@nest3@@YAHH@Z"(i8 noundef 1, ptr noundef %t3) noinline [ "funclet"(token %cl4) ]
          to label %L9 unwind label %L1
L9:
  cleanupret from %cl4 unwind label %L1
}

define internal void @"?fin$0@0@gin@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?gin@@YAHH@Z", ptr %seh.frame, i32 0)
  %v45 = alloca i32, align 4
  store i32 0, ptr %v45, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v45, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v45, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = load i32, ptr %seh.v0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L2, label %L3
L2:
  br label %L1
L3:
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %seh.v0, align 4
  ret void
}

define dso_local i32 @"?gin@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v43 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v43)
  store i32 %a0, ptr %v43, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v43, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gin@@YAHH@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v43, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gin@@YAHH@Z"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@lambda.2@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.2", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.2", ptr %seh.frame, i32 1)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %seh.v1, align 4
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v58, ptr %v60)
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  store i32 %a0, ptr %v60, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v60, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.2@@"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v60, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.2@@"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define dso_local i32 @"?cap@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v56 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %v58, align 4
  store ptr %v58, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m0, i64 8, i1 false)
  %t2 = load i32, ptr %v56, align 4
  %t3 = call i32 @"lambda.2"(ptr %v59, i32 %t2)
  ret i32 %t3
}

define internal void @"?fin$0@0@lambda.3@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.3", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = call i32 @"?g@@YAHH@Z"(i32 %t1)
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v64 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v64)
  store i32 %a0, ptr %v64, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v64, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.3@@"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v64, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.3@@"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@lambda.4@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.4", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 2
  %t2 = call i32 @"?g@@YAHH@Z"(i32 %t1)
  ret void
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v66 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v66)
  store i32 %a0, ptr %v66, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v66, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.4@@"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v66, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.4@@"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@two@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?two@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v61 = alloca i32, align 4
  %v63 = alloca [1 x i8], align 1
  %v65 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v67)
  store i32 %a0, ptr %v61, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v65, ptr align 1 %m1, i64 1, i1 false)
  store i32 0, ptr %v67, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v61, align 4
  %t1 = invoke i32 @"lambda.3"(ptr %v63, i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  %t2 = load i32, ptr %v61, align 4
  %t3 = invoke i32 @"lambda.4"(ptr %v65, i32 %t2) noinline
          to label %L4 unwind label %L2
L4:
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v67, align 4
  br label %L1
L1:
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@two@@YAHH@Z"(i8 noundef 0, ptr noundef %t5)
  %t6 = load i32, ptr %v67, align 4
  ret i32 %t6
L2:
  %cl2 = cleanuppad within none []
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@two@@YAHH@Z"(i8 noundef 1, ptr noundef %t7) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@quit@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?quit@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp eq i32 %t0, 77
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = call i32 @"?g@@YAHH@Z"(i32 %t2)
  unreachable
L2:
  %t4 = load i32, ptr %seh.v0, align 4
  %t5 = icmp eq i32 %t4, 78
  br i1 %t5, label %L3, label %L4
L3:
  unreachable
L4:
  %t6 = call i32 @"?g@@YAHH@Z"(i32 2)
  ret void
}

define dso_local i32 @"?quit@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v76 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v76)
  store i32 %a0, ptr %v76, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v76, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L4 unwind label %L2
L4:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@quit@@YAHH@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = call i32 @"?g@@YAHH@Z"(i32 3)
  br label %L3
L3:
  %t4 = load i32, ptr %v76, align 4
  ret i32 %t4
L2:
  %cl2 = cleanuppad within none []
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@quit@@YAHH@Z"(i8 noundef 1, ptr noundef %t5) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca i32, align 4
  store i32 4, ptr %v79, align 4
  %t0 = call i32 @"??$ft@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$ft@N@@YAHN@Z"(double 0x4004000000000000)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?go@?$S@H@@QEAAHH@Z"(ptr %v80, i32 3)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?go@?$S@D@@QEAAHH@Z"(ptr %v81, i32 5)
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?lam@@YAHH@Z"(i32 3)
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?lamc@@YAHH@Z"(i32 4)
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?nest@@YAHH@Z"(i32 1)
  %t17 = mul nsw i32 %t16, 17
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?nest3@@YAHH@Z"(i32 2)
  %t20 = mul nsw i32 %t19, 19
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?gin@@YAHH@Z"(i32 4)
  %t23 = mul nsw i32 %t22, 23
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr %v82, align 4
  %t25 = load i32, ptr %v82, align 4
  %t26 = call i32 @"?lam@M@@QEAAHH@Z"(ptr %v79, i32 2)
  %t27 = mul nsw i32 %t26, 29
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?flt@M@@QEAAHH@Z"(ptr %v79, i32 1)
  %t30 = mul nsw i32 %t29, 31
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?two@@YAHH@Z"(i32 2)
  %t33 = mul nsw i32 %t32, 37
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"??$tl@H@@YAHH@Z"(i32 3)
  %t36 = mul nsw i32 %t35, 41
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i8 @"??$tl@D@@YADD@Z"(i8 97)
  %t39 = sext i8 %t38 to i32
  %t40 = mul nsw i32 %t39, 43
  %t41 = add nsw i32 %t37, %t40
  %t42 = call i32 @"?cap@@YAHH@Z"(i32 2)
  %t43 = mul nsw i32 %t42, 47
  %t44 = add nsw i32 %t41, %t43
  %t45 = call i32 @"?quit@@YAHH@Z"(i32 2)
  %t46 = mul nsw i32 %t45, 53
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define internal void @"?fin$0@0@?$ft@H@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$ft@H@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"??$ft@H@@YAHH@Z", ptr %seh.frame, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load i32, ptr %seh.v1, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %seh.v1, align 4
  ret void
}

define internal noundef i32 @"?filt$0@0@?$ft@H@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"??$ft@H@@YAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$ft@H@@YAHH@Z", ptr %seh.f0, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v20, ptr %v21)
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v20, align 4
  %t2 = invoke i32 @"?g@@YAHH@Z"(i32 %t1) noinline
          to label %L7 unwind label %L2
L7:
  store i32 %t2, ptr %v21, align 4
  br label %L1
L1:
  %t3 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$ft@H@@YAHH@Z"(i8 noundef 0, ptr noundef %t3)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L8 unwind label %L3
L8:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs3 [ptr @"?filt$0@0@?$ft@H@@YAHH@Z"]
  catchret from %cp5 to label %L6
L6:
  %t4 = call i32 @llvm.eh.exceptioncode(token %cp5)
  store i32 %t4, ptr %m0, align 4
  %t5 = load i32, ptr %v20, align 4
  %t6 = load i32, ptr %m0, align 4
  %t7 = icmp eq i32 %t6, 3221225477
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr %v21, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v21, align 4
  br label %L4
L4:
  %t12 = load i32, ptr %v21, align 4
  ret i32 %t12
L2:
  %cl2 = cleanuppad within none []
  %t13 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$ft@H@@YAHH@Z"(i8 noundef 1, ptr noundef %t13) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$ft@H@@YAHH@Z" = comdat any

define internal void @"?fin$0@0@?$ft@N@@YAHN@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$ft@N@@YAHN@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"??$ft@N@@YAHN@Z", ptr %seh.frame, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load i32, ptr %seh.v1, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %seh.v1, align 4
  ret void
}

define internal noundef i32 @"?filt$0@0@?$ft@N@@YAHN@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"??$ft@N@@YAHN@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$ft@N@@YAHN@Z", ptr %seh.f0, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp sgt i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$ft@N@@YAHN@Z"(double %a0) comdat personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca double, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v20, ptr %v21)
  store double %a0, ptr %v17, align 8
  %t0 = load double, ptr %v17, align 8
  %t1 = fptosi double %t0 to i32
  store i32 %t1, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t2 = load i32, ptr %v20, align 4
  %t3 = invoke i32 @"?g@@YAHH@Z"(i32 %t2) noinline
          to label %L7 unwind label %L2
L7:
  store i32 %t3, ptr %v21, align 4
  br label %L1
L1:
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$ft@N@@YAHN@Z"(i8 noundef 0, ptr noundef %t4)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L8 unwind label %L3
L8:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs3 [ptr @"?filt$0@0@?$ft@N@@YAHN@Z"]
  catchret from %cp5 to label %L6
L6:
  %t5 = call i32 @llvm.eh.exceptioncode(token %cp5)
  store i32 %t5, ptr %m0, align 4
  %t6 = load i32, ptr %v20, align 4
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp eq i32 %t7, 3221225477
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v21, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v21, align 4
  br label %L4
L4:
  %t13 = load i32, ptr %v21, align 4
  ret i32 %t13
L2:
  %cl2 = cleanuppad within none []
  %t14 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$ft@N@@YAHN@Z"(i8 noundef 1, ptr noundef %t14) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$ft@N@@YAHN@Z" = comdat any

define internal noundef i32 @"?filt$0@0@go@?$S@H@@QEAAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?go@?$S@H@@QEAAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?go@?$S@H@@QEAAHH@Z", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?go@?$S@H@@QEAAHH@Z", ptr %seh.f0, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load ptr, ptr %seh.v1, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = icmp sgt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define internal void @"?fin$0@0@go@?$S@H@@QEAAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?go@?$S@H@@QEAAHH@Z", ptr %seh.frame, i32 1)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?go@?$S@H@@QEAAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i32, ptr %seh.v1, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %seh.v0, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?go@?$S@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v29, ptr %this.addr)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %v29, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v27, align 4
  %t2 = invoke i32 @"?g@@YAHH@Z"(i32 %t1) noinline
          to label %L7 unwind label %L2
L7:
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L8 unwind label %L3
L8:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L2
L5:
  %cp5 = catchpad within %cs3 [ptr @"?filt$0@0@go@?$S@H@@QEAAHH@Z"]
  catchret from %cp5 to label %L6
L6:
  %t4 = load i32, ptr %v29, align 4
  %t5 = invoke i32 @"?g@@YAHH@Z"(i32 %t4) noinline
          to label %L9 unwind label %L2
L9:
  br label %L4
L4:
  br label %L1
L1:
  %t6 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@?$S@H@@QEAAHH@Z"(i8 noundef 0, ptr noundef %t6)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
L2:
  %cl2 = cleanuppad within none []
  %t9 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@?$S@H@@QEAAHH@Z"(i8 noundef 1, ptr noundef %t9) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"?go@?$S@H@@QEAAHH@Z" = comdat any

define internal noundef i32 @"?filt$0@0@go@?$S@D@@QEAAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?go@?$S@D@@QEAAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?go@?$S@D@@QEAAHH@Z", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?go@?$S@D@@QEAAHH@Z", ptr %seh.f0, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load ptr, ptr %seh.v1, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t0, %t3
  %t5 = icmp sgt i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define internal void @"?fin$0@0@go@?$S@D@@QEAAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?go@?$S@D@@QEAAHH@Z", ptr %seh.frame, i32 1)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?go@?$S@D@@QEAAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = load i32, ptr %seh.v1, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i32 %t5 to i8
  %t7 = load ptr, ptr %seh.v0, align 8
  store i8 %t6, ptr %t7, align 1
  ret void
}

define linkonce_odr dso_local i32 @"?go@?$S@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v29, ptr %this.addr)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  store i32 %t0, ptr %v29, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v27, align 4
  %t2 = invoke i32 @"?g@@YAHH@Z"(i32 %t1) noinline
          to label %L7 unwind label %L2
L7:
  %t3 = trunc i32 %t2 to i8
  %t4 = load ptr, ptr %this.addr, align 8
  store i8 %t3, ptr %t4, align 1
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L8 unwind label %L3
L8:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L2
L5:
  %cp5 = catchpad within %cs3 [ptr @"?filt$0@0@go@?$S@D@@QEAAHH@Z"]
  catchret from %cp5 to label %L6
L6:
  %t5 = load i32, ptr %v29, align 4
  %t6 = invoke i32 @"?g@@YAHH@Z"(i32 %t5) noinline
          to label %L9 unwind label %L2
L9:
  br label %L4
L4:
  br label %L1
L1:
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@?$S@D@@QEAAHH@Z"(i8 noundef 0, ptr noundef %t7)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  ret i32 %t10
L2:
  %cl2 = cleanuppad within none []
  %t11 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@?$S@D@@QEAAHH@Z"(i8 noundef 1, ptr noundef %t11) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"?go@?$S@D@@QEAAHH@Z" = comdat any

define internal noundef i32 @"?filt$0@0@lambda.5@@"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"lambda.5", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.5", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.5", ptr %seh.f0, i32 1)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = icmp sgt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define internal void @"?fin$0@0@lambda.5@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.5", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.5", ptr %seh.frame, i32 1)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %seh.v1, align 4
  %t4 = load i32, ptr %seh.v1, align 4
  %t5 = call i32 @"?g@@YAHH@Z"(i32 %t4)
  ret void
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %this.addr, ptr %v55)
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  store i32 %t0, ptr %v55, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L7 unwind label %L3
L7:
  br label %L4
L3:
  %cs3 = catchswitch within none [label %L5] unwind label %L2
L5:
  %cp5 = catchpad within %cs3 [ptr @"?filt$0@0@lambda.5@@"]
  catchret from %cp5 to label %L6
L6:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v55, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v55, align 4
  br label %L4
L4:
  br label %L1
L1:
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.5@@"(i8 noundef 0, ptr noundef %t5)
  %t6 = load i32, ptr %v55, align 4
  ret i32 %t6
L2:
  %cl2 = cleanuppad within none []
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.5@@"(i8 noundef 1, ptr noundef %t7) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define linkonce_odr dso_local i32 @"?lam@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v53 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v49, align 4
  %t2 = call i32 @"lambda.5"(ptr %v53, i32 %t1)
  ret i32 %t2
}

$"?lam@M@@QEAAHH@Z" = comdat any

define internal noundef i32 @"?filt$0@0@flt@M@@QEAAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?flt@M@@QEAAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?flt@M@@QEAAHH@Z", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?flt@M@@QEAAHH@Z", ptr %seh.f0, i32 1)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 4
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %seh.v1, align 4
  %t4 = icmp ne i32 %t3, 0
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t6 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?flt@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %this.addr, ptr %v51)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  invoke void @"?crash@@YAXXZ"() noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@flt@M@@QEAAHH@Z"]
  catchret from %cp3 to label %L4
L4:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v51, align 4
  br label %L2
L2:
  %t4 = load i32, ptr %v51, align 4
  ret i32 %t4
}

$"?flt@M@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"?fin$0@0@lambda.7@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.7", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v75 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v75)
  store i32 %a0, ptr %v75, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v75, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.7@@"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v75, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.7@@"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@?$tl@H@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$tl@H@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$tl@H@@YAHH@Z"(i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v69 = alloca i32, align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca i32, align 4
  %v74 = alloca [1 x i8], align 1
  call void (...) @llvm.localescape(ptr %v73)
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v72, ptr align 4 %m0, i64 4, i1 false)
  %t1 = load i32, ptr %v69, align 4
  store i32 %t1, ptr %v73, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i32, ptr %v73, align 4
  %t3 = invoke i32 @"lambda.7"(ptr %v74, i32 %t2) noinline
          to label %L3 unwind label %L2
L3:
  store i32 %t3, ptr %v73, align 4
  br label %L1
L1:
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tl@H@@YAHH@Z"(i8 noundef 0, ptr noundef %t4)
  %t5 = load i32, ptr %v73, align 4
  %t6 = call i32 @"lambda.6"(ptr %v72)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
L2:
  %cl2 = cleanuppad within none []
  %t8 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tl@H@@YAHH@Z"(i8 noundef 1, ptr noundef %t8) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$tl@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define internal void @"?fin$0@0@lambda.9@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.9", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v75 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v75)
  store i32 %a0, ptr %v75, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v75, align 4
  %t1 = invoke i32 @"?g@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.9@@"(i8 noundef 0, ptr noundef %t2)
  %t3 = load i32, ptr %v75, align 4
  ret i32 %t3
L2:
  %cl2 = cleanuppad within none []
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.9@@"(i8 noundef 1, ptr noundef %t4) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal void @"?fin$0@0@?$tl@D@@YADD@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$tl@D@@YADD@Z", ptr %seh.frame, i32 0)
  %t0 = load i8, ptr %seh.v0, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr %seh.v0, align 1
  ret void
}

define linkonce_odr dso_local i8 @"??$tl@D@@YADD@Z"(i8 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v69 = alloca i8, align 1
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca i8, align 1
  %v74 = alloca [1 x i8], align 1
  call void (...) @llvm.localescape(ptr %v73)
  store i8 %a0, ptr %v69, align 1
  %t0 = load i8, ptr %v69, align 1
  store i8 %t0, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i8, ptr %v69, align 1
  store i8 %t1, ptr %v73, align 1
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %v73, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = invoke i32 @"lambda.9"(ptr %v74, i32 %t3) noinline
          to label %L3 unwind label %L2
L3:
  %t5 = trunc i32 %t4 to i8
  store i8 %t5, ptr %v73, align 1
  br label %L1
L1:
  %t6 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tl@D@@YADD@Z"(i8 noundef 0, ptr noundef %t6)
  %t7 = load i8, ptr %v73, align 1
  %t8 = call i32 @"lambda.8"(ptr %v72)
  %t9 = sext i8 %t7 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = trunc i32 %t10 to i8
  ret i8 %t11
L2:
  %cl2 = cleanuppad within none []
  %t12 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tl@D@@YADD@Z"(i8 noundef 1, ptr noundef %t12) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$tl@D@@YADD@Z" = comdat any

declare i32 @__C_specific_handler(...)

declare ptr @llvm.localaddress()

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare void @llvm.localescape(...)

declare ptr @llvm.eh.recoverfp(ptr, ptr)

declare i32 @llvm.eh.exceptioncode(token)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

