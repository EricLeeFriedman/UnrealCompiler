target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@gr@@3AEBUT@@EB", i8 0, i64 8, i1 false)
  store i32 5, ptr @"?$RT1@gr@@3AEBUT@@EB", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@gr@@3AEBUT@@EB", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 5, ptr %t0, align 4
  %t1 = call i32 @atexit(ptr @"static.end.0")
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@gr@@3AEBUT@@EB", i64 4
  store ptr %t2, ptr @"?gr@@3AEBUT@@EB", align 8
  ret void
}

@"?gr@@3AEBUT@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"??1T@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local ptr @"?get@@YAAEBUT@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.21.0.guard")
  %t4 = load atomic i32, ptr @"static.21.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"static.21.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 @"static.21.0.rt1", i8 0, i64 8, i1 false)
  store i32 8, ptr @"static.21.0.rt1", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.21.0.rt1", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 4, i1 false)
  store i32 8, ptr %t6, align 4
  %t7 = call i32 @atexit(ptr @"static.end.1")
  %t8 = getelementptr inbounds i8, ptr @"static.21.0.rt1", i64 4
  store ptr %t8, ptr %v21, align 8
  call void @_Init_thread_footer(ptr @"static.21.0.guard")
  br label %L3
L3:
  %t9 = load ptr, ptr @"static.21.0", align 8
  ret ptr %t9
}

define dso_local void @"?clobber@@YAXXZ"() {
L0:
  %v24 = alloca [64 x i32], align 4
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v25, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v24, i64 %t4
  store atomic volatile i32 99, ptr %t5 release, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v25, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v25, align 4
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?get@@YAAEBUT@@XZ"()
  call void @"?clobber@@YAXXZ"()
  %t1 = call ptr @"?get@@YAAEBUT@@XZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"?gr@@3AEBUT@@EB", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@gr@@3AEBUT@@EB", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.21.0.rt1", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"?$RT1@gr@@3AEBUT@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"static.21.0" = internal global ptr null, align 8

@"static.21.0.guard" = internal global i32 0, align 4

@"static.21.0.rt1" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

