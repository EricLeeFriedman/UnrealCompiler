target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) noinline {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?seen@@3HA", align 4
  ret void
}

define dso_local i32 @"?raise_it@@YAHH@Z"(i32 %a0) noinline {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = and i32 %t0, 1
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v21, align 4
  %t4 = add i32 3758096384, %t3
  call void @"RaiseException"(i32 %t4, i32 0, i32 0, ptr null)
  br label %L2
L2:
  %t5 = load i32, ptr %v21, align 4
  ret i32 %t5
}

define internal void @"?fin$0@0@two@@YAHHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?two@@YAHHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?two@@YAHHH@Z", ptr %seh.frame, i32 1)
  %t0 = zext i8 %seh.abnormal to i32
  %t1 = add nsw i32 10, %t0
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %seh.v0, align 4
  %t4 = load i32, ptr %seh.v1, align 4
  %t5 = call i32 @"?raise_it@@YAHH@Z"(i32 %t4)
  %t6 = load i32, ptr %seh.v0, align 4
  %t7 = add nsw i32 %t6, 20
  store i32 %t7, ptr %seh.v0, align 4
  ret void
}

define internal noundef i32 @"?filt$0@0@two@@YAHHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %t0 = load ptr, ptr %seh.info, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = and i32 %t1, 15
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret i32 1
}

define dso_local i32 @"?two@@YAHHH@Z"(i32 %a0, i32 %a1) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  call void (...) @llvm.localescape(ptr %v32, ptr %v30)
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  store i32 0, ptr %v32, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v33, i32 3) noinline
          to label %L7 unwind label %L1
L7:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v34, i32 1) noinline
          to label %L8 unwind label %L4
L8:
  %t2 = load i32, ptr %v29, align 4
  %t3 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t2) noinline
          to label %L9 unwind label %L4
L9:
  %t4 = load i32, ptr %v32, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v32, align 4
  invoke void @"??1D@@QEAA@XZ"(ptr %v34) noinline
          to label %L10 unwind label %L4
L10:
  br label %L3
L3:
  %t6 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@two@@YAHHH@Z"(i8 noundef 0, ptr noundef %t6) noinline
          to label %L11 unwind label %L1
L11:
  %t7 = load i32, ptr %v32, align 4
  %t8 = add nsw i32 %t7, 100
  store i32 %t8, ptr %v32, align 4
  invoke void @"??1D@@QEAA@XZ"(ptr %v33) noinline
          to label %L12 unwind label %L1
L12:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"?filt$0@0@two@@YAHHH@Z"]
  catchret from %cp5 to label %L6
L6:
  %t9 = call i32 @llvm.eh.exceptioncode(token %cp5)
  store i32 %t9, ptr %m0, align 4
  %t10 = load i32, ptr %m0, align 4
  %t11 = and i32 %t10, 15
  %t12 = add nsw i32 1000, %t11
  %t13 = load i32, ptr %v32, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v32, align 4
  br label %L2
L2:
  %t15 = load i32, ptr %v32, align 4
  ret i32 %t15
L4:
  %cl4 = cleanuppad within none []
  %t16 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@two@@YAHHH@Z"(i8 noundef 1, ptr noundef %t16) noinline [ "funclet"(token %cl4) ]
          to label %L13 unwind label %L1
L13:
  cleanupret from %cl4 unwind label %L1
}

define internal void @"?fin$1@0@three@@YAHHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?three@@YAHHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?three@@YAHHH@Z", ptr %seh.frame, i32 1)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %seh.v0, align 4
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = call i32 @"?raise_it@@YAHH@Z"(i32 %t2)
  %t4 = load i32, ptr %seh.v0, align 4
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %seh.v0, align 4
  ret void
}

define internal void @"?fin$0@0@three@@YAHHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?three@@YAHHH@Z", ptr %seh.frame, i32 0)
  %t0 = zext i8 %seh.abnormal to i32
  %t1 = add nsw i32 10, %t0
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %seh.v0, align 4
  ret void
}

define dso_local i32 @"?three@@YAHHH@Z"(i32 %a0, i32 %a1) personality ptr @__C_specific_handler {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v38 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v38, ptr %v36)
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  store i32 0, ptr %v38, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v35, align 4
  %t1 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t0) noinline
          to label %L9 unwind label %L6
L9:
  br label %L5
L5:
  %t2 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@three@@YAHHH@Z"(i8 noundef 0, ptr noundef %t2) noinline
          to label %L10 unwind label %L4
L10:
  br label %L3
L3:
  %t3 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@three@@YAHHH@Z"(i8 noundef 0, ptr noundef %t3) noinline
          to label %L11 unwind label %L1
L11:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr null]
  catchret from %cp7 to label %L8
L8:
  %t4 = load i32, ptr %v38, align 4
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %v38, align 4
  br label %L2
L2:
  %t6 = load i32, ptr %v38, align 4
  ret i32 %t6
L4:
  %cl4 = cleanuppad within none []
  %t7 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@three@@YAHHH@Z"(i8 noundef 1, ptr noundef %t7) noinline [ "funclet"(token %cl4) ]
          to label %L12 unwind label %L1
L12:
  cleanupret from %cl4 unwind label %L1
L6:
  %cl6 = cleanuppad within none []
  %t8 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@three@@YAHHH@Z"(i8 noundef 1, ptr noundef %t8) noinline [ "funclet"(token %cl6) ]
          to label %L13 unwind label %L4
L13:
  cleanupret from %cl6 unwind label %L4
}

define internal noundef i32 @"?filt$0@0@four@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?four@@YAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?four@@YAHH@Z", ptr %seh.f0, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp eq i32 %t0, 1
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal void @"?fin$0@0@four@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?four@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 5
  call void @"?note@@YAXH@Z"(i32 %t1)
  ret void
}

define dso_local i32 @"?four@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v39 = alloca i32, align 4
  %v41 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v41)
  store i32 %a0, ptr %v39, align 4
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t2 = load i32, ptr %v41, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L9, label %L10
L9:
  %t4 = load i32, ptr %v41, align 4
  %t5 = load i32, ptr %v39, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@four@@YAHH@Z"(i8 noundef 1, ptr noundef %t7)
  ret i32 %t6
L10:
  %t8 = load i32, ptr %v39, align 4
  %t9 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t8) noinline
          to label %L13 unwind label %L7
L13:
  br label %L8
L7:
  %cs7 = catchswitch within none [label %L11] unwind label %L6
L11:
  %cp11 = catchpad within %cs7 [ptr @"?filt$0@0@four@@YAHH@Z"]
  catchret from %cp11 to label %L12
L12:
  invoke void @"?note@@YAXH@Z"(i32 9) noinline
          to label %L14 unwind label %L6
L14:
  br label %L8
L8:
  br label %L5
L5:
  %t10 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@four@@YAHH@Z"(i8 noundef 0, ptr noundef %t10)
  br label %L3
L3:
  %t11 = load i32, ptr %v41, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v41, align 4
  br label %L1
L4:
  %t13 = sub nsw i32 0, 1
  ret i32 %t13
L6:
  %cl6 = cleanuppad within none []
  %t14 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@four@@YAHH@Z"(i8 noundef 1, ptr noundef %t14) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind to caller
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?two@@YAHHH@Z"(i32 2, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?two@@YAHHH@Z"(i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = srem i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?two@@YAHHH@Z"(i32 2, i32 3)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = srem i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?two@@YAHHH@Z"(i32 1, i32 3)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = srem i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?three@@YAHHH@Z"(i32 1, i32 3)
  %t1 = call i32 @"?three@@YAHHH@Z"(i32 2, i32 3)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?three@@YAHHH@Z"(i32 1, i32 2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?four@@YAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t7@@YAHXZ"() personality ptr @__C_specific_handler {
L0:
  %v49 = alloca i32, align 4
  store i32 0, ptr %v49, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"?four@@YAHH@Z"(i32 3) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v49, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  store i32 77, ptr %v49, align 4
  br label %L2
L2:
  %t1 = load i32, ptr %v49, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal noundef i32 @"?filt$1@0@not_called@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?fin$0@0@not_called@@YAHH@Z", ptr %seh.frame)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?fin$0@0@not_called@@YAHH@Z", ptr %seh.f0, i32 0)
  %seh.u1 = call ptr @llvm.localrecover(ptr @"?fin$0@0@not_called@@YAHH@Z", ptr %seh.f0, i32 1)
  %seh.f1 = load ptr, ptr %seh.u1, align 8
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?not_called@@YAHH@Z", ptr %seh.f1, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr %seh.v0, align 4
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = add nsw i32 %t2, 7
  store i32 %t3, ptr %seh.v1, align 4
  ret i32 1
}

define internal void @"?fin$1@0@not_called@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?fin$0@0@not_called@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.u1 = call ptr @llvm.localrecover(ptr @"?fin$0@0@not_called@@YAHH@Z", ptr %seh.frame, i32 1)
  %seh.f1 = load ptr, ptr %seh.u1, align 8
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?not_called@@YAHH@Z", ptr %seh.f1, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load i32, ptr %seh.v1, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %seh.v1, align 4
  store i32 0, ptr %seh.v0, align 4
  ret void
}

define internal void @"?fin$0@0@not_called@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) personality ptr @__C_specific_handler {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?not_called@@YAHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?not_called@@YAHH@Z", ptr %seh.frame, i32 1)
  %m0 = alloca [4 x i8], align 4
  %v53 = alloca i32, align 4
  %seh.up = alloca ptr, align 8
  store ptr %seh.frame, ptr %seh.up, align 8
  call void (...) @llvm.localescape(ptr %v53, ptr %seh.up)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v53, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = add nsw i32 %t2, 2
  %t4 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t3) noinline
          to label %L9 unwind label %L1
L9:
  %t5 = load i32, ptr %v53, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v53, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$1@0@not_called@@YAHH@Z"]
  catchret from %cp3 to label %L4
L4:
  %t7 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t7, ptr %m0, align 4
  %t8 = load i32, ptr %v53, align 4
  %t9 = load i32, ptr %m0, align 4
  %t10 = and i32 %t9, 15
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %seh.v0, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %seh.v0, align 4
  br label %L2
L2:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t14 = load i32, ptr %v53, align 4
  %t15 = icmp sgt i32 %t14, 5
  br i1 %t15, label %L7, label %L8
L7:
  br label %L5
L8:
  br label %L5
L5:
  %t16 = call ptr @llvm.localaddress()
  call void @"?fin$1@0@not_called@@YAHH@Z"(i8 noundef 0, ptr noundef %t16)
  ret void
}

define internal noundef i32 @"?filt$0@0@not_called@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?not_called@@YAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?not_called@@YAHH@Z", ptr %seh.f0, i32 1)
  %t0 = load ptr, ptr %seh.info, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %seh.v0, align 4
  %t3 = add i32 3758096384, %t2
  %t4 = icmp eq i32 %t1, %t3
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?not_called@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v50 = alloca i32, align 4
  %v52 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v52, ptr %v50)
  store i32 %a0, ptr %v50, align 4
  store i32 1, ptr %v52, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v50, align 4
  %t1 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t0) noinline
          to label %L7 unwind label %L4
L7:
  %t2 = load i32, ptr %v52, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v52, align 4
  br label %L3
L3:
  %t4 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@not_called@@YAHH@Z"(i8 noundef 0, ptr noundef %t4) noinline
          to label %L8 unwind label %L1
L8:
  %t5 = load i32, ptr %v52, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %v52, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L5] unwind to caller
L5:
  %cp5 = catchpad within %cs1 [ptr @"?filt$0@0@not_called@@YAHH@Z"]
  catchret from %cp5 to label %L6
L6:
  %t7 = load i32, ptr %v52, align 4
  %t8 = add nsw i32 %t7, 1000
  store i32 %t8, ptr %v52, align 4
  br label %L2
L2:
  %t9 = load i32, ptr %v52, align 4
  ret i32 %t9
L4:
  %cl4 = cleanuppad within none []
  %t10 = call ptr @llvm.localaddress()
  invoke void @"?fin$0@0@not_called@@YAHH@Z"(i8 noundef 1, ptr noundef %t10) noinline [ "funclet"(token %cl4) ]
          to label %L9 unwind label %L1
L9:
  cleanupret from %cl4 unwind label %L1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 7, ptr %v58, align 4
  %t0 = call i32 @"?t1@@YAHXZ"()
  %t1 = load i32, ptr %v58, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v58, align 4
  %t3 = call i32 @"?t2@@YAHXZ"()
  %t4 = load i32, ptr %v58, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v58, align 4
  %t6 = call i32 @"?t3@@YAHXZ"()
  %t7 = load i32, ptr %v58, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v58, align 4
  %t9 = call i32 @"?t4@@YAHXZ"()
  %t10 = load i32, ptr %v58, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v58, align 4
  %t12 = call i32 @"?t5@@YAHXZ"()
  %t13 = load i32, ptr %v58, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v58, align 4
  %t15 = call i32 @"?t6@@YAHXZ"()
  %t16 = load i32, ptr %v58, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v58, align 4
  %t18 = call i32 @"?t7@@YAHXZ"()
  %t19 = load i32, ptr %v58, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v58, align 4
  %t21 = load i32, ptr %v58, align 4
  %t22 = and i32 %t21, 2147483647
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 50
  call void @"?note@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  store i32 %a1, ptr %v55, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v55, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

declare i32 @__C_specific_handler(...)

declare ptr @llvm.localaddress()

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare i32 @llvm.eh.exceptioncode(token)

declare void @llvm.localescape(...)

declare ptr @llvm.eh.recoverfp(ptr, ptr)

declare dso_local void @"RaiseException"(i32, i32, i32, ptr)

