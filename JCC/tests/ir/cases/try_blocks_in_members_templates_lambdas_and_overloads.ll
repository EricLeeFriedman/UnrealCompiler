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

define dso_local ptr @"??0Big@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v40, align 4
  %t3 = icmp slt i32 %t2, 6
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v38, align 8
  %t5 = load i32, ptr %v40, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %v40, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  store i32 %t10, ptr %t15, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v40, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v40, align 4
  br label %L1
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

define internal void @"?fin$0@0@byval@@YAHAEBUBig@@0H@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?byval@@YAHAEBUBig@@0H@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?byval@@YAHAEBUBig@@0H@Z", ptr %seh.frame, i32 1)
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %seh.v0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %seh.v1, align 8
  %t5 = sext i32 3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t3, %t8
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %seh.v0, i64 %t11
  store i32 9, ptr %t12, align 4
  ret void
}

define dso_local i32 @"?byval@@YAHAEBUBig@@0H@Z"(ptr %a0, ptr %a1, i32 %a2) personality ptr @__C_specific_handler {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %v60 = alloca [24 x i8], align 4
  call void (...) @llvm.localescape(ptr %v60, ptr %v57)
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store i32 %a2, ptr %v58, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = call ptr @"??0Big@@QEAA@AEBU0@@Z"(ptr %v60, ptr %t0)
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t2 = load i32, ptr %v58, align 4
  %t3 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t2) noinline
          to label %L3 unwind label %L2
L3:
  invoke void @"?note@@YAXH@Z"(i32 %t3) noinline
          to label %L4 unwind label %L2
L4:
  br label %L1
L1:
  %t4 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@byval@@YAHAEBUBig@@0H@Z"(i8 noundef 0, ptr noundef %t4)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v60, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  call void @"??1Big@@QEAA@XZ"(ptr %v60)
  ret i32 %t8
L2:
  %cl2 = cleanuppad within none []
  %t9 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@byval@@YAHAEBUBig@@0H@Z"(i8 noundef 1, ptr noundef %t9) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal noundef i32 @"?filt$0@0@lambda.0@@"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"lambda.0", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.0", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.0", ptr %seh.f0, i32 1)
  %seh.v2 = call ptr @llvm.localrecover(ptr @"lambda.0", ptr %seh.f0, i32 2)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %seh.v1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %seh.info, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %seh.v0, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add i32 3758096384, %t8
  %t10 = load i32, ptr %seh.v2, align 4
  %t11 = add i32 %t9, %t10
  %t12 = icmp eq i32 %t6, %t11
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t13
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v61 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v61, ptr %v63, ptr %v66)
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v63, align 8
  store i32 %a0, ptr %v66, align 4
  store i32 5, ptr %v67, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v66, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t3) noinline
          to label %L5 unwind label %L1
L5:
  %t5 = load i32, ptr %v67, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v67, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@lambda.0@@"]
  catchret from %cp3 to label %L4
L4:
  %t7 = load i32, ptr %v67, align 4
  %t8 = load ptr, ptr %v63, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
L2:
  %t11 = load i32, ptr %v67, align 4
  %t12 = load ptr, ptr %v63, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sub nsw i32 %t11, %t13
  ret i32 %t14
}

define internal void @"?fin$0@0@lambda.1@@"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"lambda.1", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"lambda.1", ptr %seh.frame, i32 1)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %seh.v1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %seh.v1, align 8
  %t6 = load i32, ptr %t5, align 4
  call void @"?note@@YAXH@Z"(i32 %t6)
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v61 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v61, ptr %v63)
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v61, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  store i32 %a0, ptr %v69, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v69, align 4
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %v69, align 4
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load ptr, ptr %v63, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.1@@"(i8 noundef 1, ptr noundef %t8)
  ret i32 %t7
L4:
  br label %L1
L1:
  %t9 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@lambda.1@@"(i8 noundef 0, ptr noundef %t9)
  %t10 = load ptr, ptr %v63, align 8
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

define dso_local i32 @"?in_lambda@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v61 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca [16 x i8], align 8
  %v68 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  store i32 3, ptr %v63, align 4
  store ptr %v63, ptr %v64, align 8
  %t0 = load i32, ptr %v61, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v63, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %m0, i64 16, i1 false)
  %t2 = load i32, ptr %v61, align 4
  store i32 %t2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = load i32, ptr %v63, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %m1, i64 8, i1 false)
  %t5 = load ptr, ptr %v64, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = call i32 @"lambda.0"(ptr %v65, i32 1)
  %t9 = mul nsw i32 %t8, 100
  %t10 = call i32 @"lambda.1"(ptr %v68, i32 2)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"lambda.1"(ptr %v68, i32 3)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define internal void @"?fin$1@0@gotos@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?gotos@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr %seh.v0, align 4
  ret void
}

define internal void @"?fin$0@0@gotos@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?gotos@@YAHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr %seh.v0, align 4
  %t2 = load i32, ptr %seh.v0, align 4
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret void
}

define dso_local i32 @"?gotos@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v70 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v74 = alloca [4 x i8], align 4
  call void (...) @llvm.localescape(ptr %v72)
  store i32 %a0, ptr %v70, align 4
  store i32 0, ptr %v72, align 4
  store i32 0, ptr %v73, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v73, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t2 = load i32, ptr %v73, align 4
  %t3 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v74, i32 %t2) noinline
          to label %L17 unwind label %L6
L17:
  %t4 = load i32, ptr %v73, align 4
  %t5 = load i32, ptr %v70, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L7, label %L8
L7:
  invoke void @"??1D@@QEAA@XZ"(ptr %v74) noinline
          to label %L18 unwind label %L6
L18:
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gotos@@YAHH@Z"(i8 noundef 1, ptr noundef %t7)
  br label %L9
L8:
  %t8 = load i32, ptr %v73, align 4
  %t9 = add nsw i32 %t8, 1
  %t10 = load i32, ptr %v70, align 4
  %t11 = icmp eq i32 %t9, %t10
  br i1 %t11, label %L10, label %L11
L10:
  invoke void @"??1D@@QEAA@XZ"(ptr %v74) noinline
          to label %L19 unwind label %L6
L19:
  %t12 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gotos@@YAHH@Z"(i8 noundef 1, ptr noundef %t12)
  br label %L3
L11:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t13 = load i32, ptr %v72, align 4
  %t14 = add nsw i32 %t13, 5
  store i32 %t14, ptr %v72, align 4
  %t15 = load i32, ptr %v70, align 4
  %t16 = icmp eq i32 %t15, 7
  br i1 %t16, label %L14, label %L15
L14:
  %t17 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@gotos@@YAHH@Z"(i8 noundef 1, ptr noundef %t17) noinline
          to label %L20 unwind label %L6
L20:
  br label %L16
L15:
  br label %L12
L12:
  %t18 = call ptr @llvm.localaddress()
  invoke void @"?fin$1@0@gotos@@YAHH@Z"(i8 noundef 0, ptr noundef %t18) noinline
          to label %L21 unwind label %L6
L21:
  br label %L16
L16:
  %t19 = load i32, ptr %v72, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v72, align 4
  invoke void @"??1D@@QEAA@XZ"(ptr %v74) noinline
          to label %L22 unwind label %L6
L22:
  br label %L5
L5:
  %t21 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gotos@@YAHH@Z"(i8 noundef 0, ptr noundef %t21)
  br label %L3
L3:
  %t22 = load i32, ptr %v73, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v73, align 4
  br label %L1
L4:
  br label %L9
L9:
  %t24 = load i32, ptr %v72, align 4
  ret i32 %t24
L6:
  %cl6 = cleanuppad within none []
  %t25 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@gotos@@YAHH@Z"(i8 noundef 1, ptr noundef %t25) [ "funclet"(token %cl6) ]
  cleanupret from %cl6 unwind to caller
}

define internal noundef i32 @"?filt$0@0@cond@@YAHHHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?cond@@YAHHHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?cond@@YAHHHH@Z", ptr %seh.f0, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?cond@@YAHHHH@Z", ptr %seh.f0, i32 1)
  %seh.v2 = call ptr @llvm.localrecover(ptr @"?cond@@YAHHHH@Z", ptr %seh.f0, i32 2)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %seh.v1, align 4
  %t3 = icmp eq i32 %t2, 2
  br label %L3
L2:
  %t4 = load i32, ptr %seh.v2, align 4
  %t5 = icmp eq i32 %t4, 3
  br label %L3
L3:
  %t6 = phi i1 [ %t3, %L1 ], [ %t5, %L2 ]
  %t7 = zext i1 %t6 to i32
  ret i32 %t7
}

define dso_local i32 @"?cond@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) personality ptr @__C_specific_handler {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v75, ptr %v76, ptr %v77)
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  store i32 %a2, ptr %v77, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"?raise_it@@YAHH@Z"(i32 1) noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@cond@@YAHHHH@Z"]
  catchret from %cp3 to label %L4
L4:
  ret i32 1
L2:
  ret i32 0
}

define internal void @"?fin$0@0@both@@YAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %t0 = load i32, ptr @"static.83.2", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"static.83.2", align 4
  %t2 = load i32, ptr @"static.83.2", align 4
  %t3 = load i32, ptr @"static.81.0", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"static.81.0", align 4
  ret void
}

define dso_local i32 @"?both@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load atomic i32, ptr @"static.82.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  invoke void @_Init_thread_header(ptr @"static.82.1.guard") noinline
          to label %L6 unwind label %L2
L6:
  %t4 = load atomic i32, ptr @"static.82.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L4, label %L5
L4:
  %v82 = getelementptr inbounds i8, ptr @"static.82.1", i64 0
  %t6 = invoke ptr @"??0D@@QEAA@H@Z"(ptr %v82, i32 4) noinline
          to label %L7 unwind label %L2
L7:
  %t7 = invoke i32 @atexit(ptr @"static.end.0") noinline
          to label %L8 unwind label %L2
L8:
  invoke void @_Init_thread_footer(ptr @"static.82.1.guard") noinline
          to label %L9 unwind label %L2
L9:
  br label %L5
L5:
  %t8 = load i32, ptr %v79, align 4
  %t9 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t8) noinline
          to label %L10 unwind label %L2
L10:
  %t10 = load i32, ptr @"static.81.0", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"static.81.0", align 4
  br label %L1
L1:
  %t12 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@both@@YAHH@Z"(i8 noundef 0, ptr noundef %t12)
  %t13 = load i32, ptr @"static.81.0", align 4
  ret i32 %t13
L2:
  %cl2 = cleanuppad within none []
  %t14 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@both@@YAHH@Z"(i8 noundef 1, ptr noundef %t14) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

define internal noundef i32 @"?filt$0@0@over@@YAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?over@@YAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?over@@YAHH@Z", ptr %seh.f0, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = icmp eq i32 %t0, 1
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?over@@YAHH@Z"(i32 %a0) personality ptr @__C_specific_handler {
L0:
  %v84 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v84)
  store i32 %a0, ptr %v84, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v84, align 4
  %t1 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t0) noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@over@@YAHH@Z"]
  catchret from %cp3 to label %L4
L4:
  ret i32 1
L2:
  ret i32 0
}

define internal noundef i32 @"?filt$0@0@over@@YAHD@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?over@@YAHD@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?over@@YAHD@Z", ptr %seh.f0, i32 0)
  %t0 = load i8, ptr %seh.v0, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 3
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?over@@YAHD@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %v86 = alloca i8, align 1
  call void (...) @llvm.localescape(ptr %v86)
  store i8 %a0, ptr %v86, align 1
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i8, ptr %v86, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t1) noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@over@@YAHD@Z"]
  catchret from %cp3 to label %L4
L4:
  ret i32 2
L2:
  ret i32 0
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tmpl@H@@YAHHH@Z"(i32 3, i32 2)
  %t1 = call double @"??$tmpl@N@@YANNH@Z"(double 0x3FF8000000000000, i32 4)
  %t2 = fptosi double %t1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = call i32 @"??$tmpl@H@@YAHHH@Z"(i32 3, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$guarded@V<lambda_1>@?1??t2@@YAHXZ@@@YAHV<lambda_1>@?1??t2@@YAHXZ@@Z"(i8 %t0)
  %t2 = load i32, ptr @"?seen@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v96 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v96, align 8
  %t0 = load ptr, ptr %v96, align 8
  %t1 = call i32 @"?go@S@@QEAAHH@Z"(ptr %t0, i32 3)
  ret i32 %t1
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca [4 x i8], align 4
  %v97 = alloca i32, align 4
  %v98 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 4, i1 false)
  store i32 4, ptr %v96, align 4
  %t0 = call i32 @"?go@S@@QEAAHH@Z"(ptr %v96, i32 2)
  store i32 %t0, ptr %v97, align 4
  store ptr %v96, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$guarded@V<lambda_1>@?1??t3@@YAHXZ@@@YAHV<lambda_1>@?1??t3@@YAHXZ@@Z"(i64 %t1)
  store i32 %t2, ptr %v98, align 4
  %t3 = load i32, ptr %v97, align 4
  %t4 = mul nsw i32 %t3, 10000
  %t5 = load i32, ptr %v98, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v96, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?seen@@3HA", align 4
  %t12 = srem i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %v100 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  store i32 4, ptr %v100, align 4
  %t0 = call i32 @"?filt@S@@QEAAHH@Z"(ptr %v100, i32 5)
  %t1 = call i32 @"?filt@S@@QEAAHH@Z"(ptr %v100, i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 4
  %m1 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m0, i32 2)
  %t1 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m1, i32 1)
  %t2 = call i32 @"?byval@@YAHAEBUBig@@0H@Z"(ptr %m1, ptr %m0, i32 2)
  call void @"??1Big@@QEAA@XZ"(ptr %m1)
  call void @"??1Big@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 4
  %m1 = alloca [24 x i8], align 4
  %t0 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m0, i32 2)
  %t1 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m1, i32 1)
  %t2 = call i32 @"?byval@@YAHAEBUBig@@0H@Z"(ptr %m1, ptr %m0, i32 3)
  call void @"??1Big@@QEAA@XZ"(ptr %m1)
  call void @"??1Big@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$guarded@V<lambda_1>@?1??t5@@YAHXZ@@@YAHV<lambda_1>@?1??t5@@YAHXZ@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 1000
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call i32 @"??$guarded@V<lambda_2>@?1??t5@@YAHXZ@@@YAHV<lambda_2>@?1??t5@@YAHXZ@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?seen@@3HA", align 4
  %t7 = srem i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?in_lambda@@YAHH@Z"(i32 2)
  %t1 = call i32 @"?in_lambda@@YAHH@Z"(i32 3)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  %t5 = srem i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %v104 = alloca i32, align 4
  %v105 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  store i32 0, ptr %v105, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v105, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v104, align 4
  %t3 = mul nsw i32 %t2, 13
  %t4 = load i32, ptr %v105, align 4
  %t5 = call i32 @"?gotos@@YAHH@Z"(i32 %t4)
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v104, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v105, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v105, align 4
  br label %L1
L4:
  %t9 = load i32, ptr %v104, align 4
  %t10 = call i32 @"?gotos@@YAHH@Z"(i32 7)
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr @"?seen@@3HA", align 4
  %t13 = srem i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %t0 = call i32 @"?cond@@YAHHHH@Z"(i32 1, i32 1, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?cond@@YAHHHH@Z"(i32 1, i32 2, i32 0)
  %t1 = call i32 @"?cond@@YAHHHH@Z"(i32 0, i32 0, i32 3)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$guarded@V<lambda_1>@?1??t9@@YAHXZ@@@YAHV<lambda_1>@?1??t9@@YAHXZ@@Z"(i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %t0 = call i32 @"?both@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?both@@YAHH@Z"(i32 2)
  %t1 = call i32 @"?both@@YAHH@Z"(i32 4)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$guarded@V<lambda_1>@?1??t10@@YAHXZ@@@YAHV<lambda_1>@?1??t10@@YAHXZ@@Z"(i8 %t4)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"?both@@YAHH@Z"(i32 6)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?t11@@YAHXZ"() {
L0:
  %t0 = call i32 @"?over@@YAHH@Z"(i32 1)
  %t1 = trunc i32 3 to i8
  %t2 = call i32 @"?over@@YAHD@Z"(i8 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  store i32 7, ptr %v113, align 4
  %t0 = call i32 @"?t1@@YAHXZ"()
  %t1 = load i32, ptr %v113, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v113, align 4
  %t3 = call i32 @"?t2@@YAHXZ"()
  %t4 = load i32, ptr %v113, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v113, align 4
  %t6 = call i32 @"?t3@@YAHXZ"()
  %t7 = load i32, ptr %v113, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v113, align 4
  %t9 = call i32 @"?t4@@YAHXZ"()
  %t10 = load i32, ptr %v113, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v113, align 4
  %t12 = call i32 @"?t5@@YAHXZ"()
  %t13 = load i32, ptr %v113, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v113, align 4
  %t15 = call i32 @"?t6@@YAHXZ"()
  %t16 = load i32, ptr %v113, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v113, align 4
  %t18 = call i32 @"?t8@@YAHXZ"()
  %t19 = load i32, ptr %v113, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v113, align 4
  %t21 = call i32 @"?t9@@YAHXZ"()
  %t22 = load i32, ptr %v113, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v113, align 4
  %t24 = call i32 @"?t10@@YAHXZ"()
  %t25 = load i32, ptr %v113, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v113, align 4
  %t27 = call i32 @"?t11@@YAHXZ"()
  %t28 = load i32, ptr %v113, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v113, align 4
  %t30 = load i32, ptr %v113, align 4
  %t31 = and i32 %t30, 2147483647
  ret i32 %t31
}

define internal void @"static.end.0"() {
L0:
  call void @"??1D@@QEAA@XZ"(ptr @"static.82.1")
  ret void
}

define linkonce_odr dso_local void @"??1Big@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Big@@QEAA@XZ" = comdat any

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

define internal void @"?fin$0@0@?$tmpl@H@@YAHHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$tmpl@H@@YAHHH@Z", ptr %seh.frame, i32 0)
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %seh.v0, align 4
  %t2 = zext i8 %seh.abnormal to i32
  call void @"?note@@YAXH@Z"(i32 %t2)
  ret void
}

define linkonce_odr dso_local i32 @"??$tmpl@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat personality ptr @__C_specific_handler {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v46 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v46)
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v42, align 4
  store i32 %t0, ptr %v46, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load i32, ptr %v46, align 4
  %t2 = load i32, ptr %v43, align 4
  %t3 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t2) noinline
          to label %L3 unwind label %L2
L3:
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v46, align 4
  br label %L1
L1:
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tmpl@H@@YAHHH@Z"(i8 noundef 0, ptr noundef %t5)
  %t6 = load i32, ptr %v46, align 4
  ret i32 %t6
L2:
  %cl2 = cleanuppad within none []
  %t7 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tmpl@H@@YAHHH@Z"(i8 noundef 1, ptr noundef %t7) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$tmpl@H@@YAHHH@Z" = comdat any

define internal void @"?fin$0@0@?$tmpl@N@@YANNH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"??$tmpl@N@@YANNH@Z", ptr %seh.frame, i32 0)
  %t0 = load double, ptr %seh.v0, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  store double %t2, ptr %seh.v0, align 8
  %t3 = zext i8 %seh.abnormal to i32
  call void @"?note@@YAXH@Z"(i32 %t3)
  ret void
}

define linkonce_odr dso_local double @"??$tmpl@N@@YANNH@Z"(double %a0, i32 %a1) comdat personality ptr @__C_specific_handler {
L0:
  %v42 = alloca double, align 8
  %v43 = alloca i32, align 4
  %v46 = alloca double, align 8
  call void (...) @llvm.localescape(ptr %v46)
  store double %a0, ptr %v42, align 8
  store i32 %a1, ptr %v43, align 4
  %t0 = load double, ptr %v42, align 8
  store double %t0, ptr %v46, align 8
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t1 = load double, ptr %v46, align 8
  %t2 = load i32, ptr %v43, align 4
  %t3 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t2) noinline
          to label %L3 unwind label %L2
L3:
  %t4 = sitofp i32 %t3 to double
  %t5 = fadd double %t1, %t4
  store double %t5, ptr %v46, align 8
  br label %L1
L1:
  %t6 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tmpl@N@@YANNH@Z"(i8 noundef 0, ptr noundef %t6)
  %t7 = load double, ptr %v46, align 8
  ret double %t7
L2:
  %cl2 = cleanuppad within none []
  %t8 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@?$tmpl@N@@YANNH@Z"(i8 noundef 1, ptr noundef %t8) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"??$tmpl@N@@YANNH@Z" = comdat any

define internal i32 @"??$guarded@V<lambda_1>@?1??t2@@YAHXZ@@@YAHV<lambda_1>@?1??t2@@YAHXZ@@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i8 %a0, ptr %v89, align 1
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.2"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v54, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"?fin$0@0@go@S@@QEAAHH@Z"(i8 noundef %seh.abnormal, ptr noundef %seh.frame) {
L0:
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?go@S@@QEAAHH@Z", ptr %seh.frame, i32 0)
  %seh.v1 = call ptr @llvm.localrecover(ptr @"?go@S@@QEAAHH@Z", ptr %seh.frame, i32 1)
  %seh.v2 = call ptr @llvm.localrecover(ptr @"?go@S@@QEAAHH@Z", ptr %seh.frame, i32 2)
  %m0 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %t0 = load i32, ptr %seh.v0, align 4
  %t1 = load i32, ptr %seh.v1, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %seh.v2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %seh.v0, ptr %t6, align 8
  %t7 = load ptr, ptr %seh.v2, align 8
  store ptr %t7, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v55, ptr align 8 %m0, i64 16, i1 false)
  %t8 = call i32 @"lambda.8"(ptr %v55)
  call void @"?note@@YAXH@Z"(i32 %t8)
  ret void
}

define linkonce_odr dso_local i32 @"?go@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v54 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %v54, ptr %v50, ptr %this.addr)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 0, ptr %v54, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v50, align 4
  %t1 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t0) noinline
          to label %L3 unwind label %L2
L3:
  store i32 %t1, ptr %v54, align 4
  br label %L1
L1:
  %t2 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@S@@QEAAHH@Z"(i8 noundef 0, ptr noundef %t2)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
L2:
  %cl2 = cleanuppad within none []
  %t5 = call ptr @llvm.localaddress()
  call void @"?fin$0@0@go@S@@QEAAHH@Z"(i8 noundef 1, ptr noundef %t5) [ "funclet"(token %cl2) ]
  cleanupret from %cl2 unwind to caller
}

$"?go@S@@QEAAHH@Z" = comdat any

define internal i32 @"??$guarded@V<lambda_1>@?1??t3@@YAHXZ@@@YAHV<lambda_1>@?1??t3@@YAHXZ@@Z"(i64 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [8 x i8], align 8
  %v92 = alloca i32, align 4
  store i64 %a0, ptr %v89, align 8
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.3"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal noundef i32 @"?filt$0@0@filt@S@@QEAAHH@Z"(ptr noundef %seh.info, ptr noundef %seh.frame) {
L0:
  %seh.f0 = call ptr @llvm.eh.recoverfp(ptr @"?filt@S@@QEAAHH@Z", ptr %seh.frame)
  %seh.v0 = call ptr @llvm.localrecover(ptr @"?filt@S@@QEAAHH@Z", ptr %seh.f0, i32 0)
  %t0 = load ptr, ptr %seh.v0, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 4
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?filt@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  call void (...) @llvm.localescape(ptr %this.addr)
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = load i32, ptr %v52, align 4
  %t1 = invoke i32 @"?raise_it@@YAHH@Z"(i32 %t0) noinline
          to label %L5 unwind label %L1
L5:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"?filt$0@0@filt@S@@QEAAHH@Z"]
  catchret from %cp3 to label %L4
L4:
  %t2 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = and i32 %t3, 255
  ret i32 %t4
L2:
  %t5 = sub nsw i32 0, 1
  ret i32 %t5
}

$"?filt@S@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Big@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v37, align 8
  %t8 = load i32, ptr %v34, align 4
  %t9 = load ptr, ptr %v37, align 8
  store i32 %t8, ptr %t9, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Big@@QEAA@H@Z" = comdat any

define internal i32 @"??$guarded@V<lambda_1>@?1??t5@@YAHXZ@@@YAHV<lambda_1>@?1??t5@@YAHXZ@@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i8 %a0, ptr %v89, align 1
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.4"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal i32 @"??$guarded@V<lambda_2>@?1??t5@@YAHXZ@@@YAHV<lambda_2>@?1??t5@@YAHXZ@@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i8 %a0, ptr %v89, align 1
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.5"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal i32 @"??$guarded@V<lambda_1>@?1??t9@@YAHXZ@@@YAHV<lambda_1>@?1??t9@@YAHXZ@@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i8 %a0, ptr %v89, align 1
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.6"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal i32 @"??$guarded@V<lambda_1>@?1??t10@@YAHXZ@@@YAHV<lambda_1>@?1??t10@@YAHXZ@@Z"(i8 %a0) personality ptr @__C_specific_handler {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca [1 x i8], align 1
  %v92 = alloca i32, align 4
  store i8 %a0, ptr %v89, align 1
  store i32 0, ptr %v92, align 4
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  %t0 = invoke i32 @"lambda.7"(ptr %v89) noinline
          to label %L5 unwind label %L1
L5:
  store i32 %t0, ptr %v92, align 4
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr null]
  catchret from %cp3 to label %L4
L4:
  %t1 = call i32 @llvm.eh.exceptioncode(token %cp3)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = and i32 %t2, 255
  %t4 = sub nsw i32 0, %t3
  store i32 %t4, ptr %v92, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v92, align 4
  ret i32 %t5
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  store i32 %a0, ptr %v109, align 4
  store i32 %a1, ptr %v110, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v110, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare i32 @__C_specific_handler(...)

declare ptr @llvm.localaddress()

declare ptr @llvm.localrecover(ptr, ptr, i32 immarg)

declare void @llvm.localescape(...)

declare ptr @llvm.eh.recoverfp(ptr, ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare i32 @llvm.eh.exceptioncode(token)

@"static.81.0" = internal global i32 0, align 4

@"static.82.1" = internal global [4 x i8] zeroinitializer, align 4

@"static.82.1.guard" = internal global i32 0, align 4

@"static.83.2" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local void @"RaiseException"(i32, i32, i32, ptr)

