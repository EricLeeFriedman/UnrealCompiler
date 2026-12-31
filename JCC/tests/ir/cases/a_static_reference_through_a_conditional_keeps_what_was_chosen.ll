target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr @"?global@@3UL@@A", i32 9)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?global@@3UL@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v22, align 4
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %t2, i32 %t4)
  ret void
}

define dso_local i32 @"?nested@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load atomic i32, ptr @"static.31.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.31.0.guard")
  %t4 = load atomic i32, ptr @"static.31.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v31 = getelementptr inbounds i8, ptr @"static.31.0", i64 0
  %t6 = load i32, ptr %v29, align 4
  %t7 = icmp sgt i32 %t6, 1
  br i1 %t7, label %L4, label %L5
L4:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 1)
  store i8 1, ptr %m1, align 1
  %t8 = load i32, ptr %m0, align 4
  store i32 %t8, ptr @"static.31.0.rt1", align 4
  br label %L6
L5:
  %t9 = load i32, ptr %v29, align 4
  %t10 = icmp sgt i32 %t9, 0
  br i1 %t10, label %L7, label %L8
L7:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %m2, i32 3)
  store i8 1, ptr %m3, align 1
  %t11 = getelementptr inbounds i8, ptr %m2, i64 4
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr @"static.31.0.rt1", align 4
  br label %L9
L8:
  %t13 = load i32, ptr @"?global@@3UL@@A", align 4
  store i32 %t13, ptr @"static.31.0.rt1", align 4
  br label %L9
L9:
  br label %L6
L6:
  store ptr @"static.31.0.rt1", ptr %v31, align 8
  %t14 = load i8, ptr %m3, align 1
  %t15 = icmp ne i8 %t14, 0
  br i1 %t15, label %L10, label %L11
L10:
  %t16 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t16)
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m3, align 1
  br label %L11
L11:
  %t17 = load i8, ptr %m1, align 1
  %t18 = icmp ne i8 %t17, 0
  br i1 %t18, label %L12, label %L13
L12:
  %t19 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t19)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L13
L13:
  %t20 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"static.31.0.guard")
  br label %L3
L3:
  %t21 = load ptr, ptr @"static.31.0", align 8
  %t22 = load i32, ptr %t21, align 4
  ret i32 %t22
}

define dso_local i32 @"?member_of@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load atomic i32, ptr @"static.34.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.34.1.guard")
  %t4 = load atomic i32, ptr @"static.34.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v34 = getelementptr inbounds i8, ptr @"static.34.1", i64 0
  %t6 = load i32, ptr %v32, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.34.1.rt1", i32 11)
  %t8 = call i32 @atexit(ptr @"static.end.2")
  br label %L6
L5:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.34.1.rt2", i32 13)
  %t9 = call i32 @atexit(ptr @"static.end.3")
  %t10 = getelementptr inbounds i8, ptr @"static.34.1.rt2", i64 4
  br label %L6
L6:
  %t11 = phi ptr [ @"static.34.1.rt1", %L4 ], [ %t10, %L5 ]
  store ptr %t11, ptr %v34, align 8
  call void @_Init_thread_footer(ptr @"static.34.1.guard")
  br label %L3
L3:
  %t12 = load ptr, ptr @"static.34.1", align 8
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?held@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load atomic i32, ptr @"static.37.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.37.2.guard")
  %t4 = load atomic i32, ptr @"static.37.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v37 = getelementptr inbounds i8, ptr @"static.37.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.37.2.rt1", i8 0, i64 16, i1 false)
  %t6 = load i32, ptr %v35, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.37.2.rt2", i32 21)
  %t8 = call i32 @atexit(ptr @"static.end.4")
  br label %L6
L5:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.37.2.rt3", i32 23)
  %t9 = call i32 @atexit(ptr @"static.end.5")
  %t10 = getelementptr inbounds i8, ptr @"static.37.2.rt3", i64 4
  br label %L6
L6:
  %t11 = phi ptr [ @"static.37.2.rt2", %L4 ], [ %t10, %L5 ]
  store ptr %t11, ptr @"static.37.2.rt1", align 8
  %t12 = getelementptr inbounds i8, ptr @"static.37.2.rt1", i64 8
  store i32 5, ptr %t12, align 4
  store ptr @"static.37.2.rt1", ptr %v37, align 8
  call void @_Init_thread_footer(ptr @"static.37.2.guard")
  br label %L3
L3:
  %t13 = load ptr, ptr @"static.37.2", align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr @"static.37.2", align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define dso_local i32 @"?object@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load atomic i32, ptr @"static.40.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.40.3.guard")
  %t4 = load atomic i32, ptr @"static.40.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v40 = getelementptr inbounds i8, ptr @"static.40.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 16, i1 false)
  %t6 = load i32, ptr %v38, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.40.3.rt1", i32 31)
  %t8 = call i32 @atexit(ptr @"static.end.6")
  br label %L6
L5:
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.40.3.rt2", i32 33)
  %t9 = call i32 @atexit(ptr @"static.end.7")
  %t10 = getelementptr inbounds i8, ptr @"static.40.3.rt2", i64 4
  br label %L6
L6:
  %t11 = phi ptr [ @"static.40.3.rt1", %L4 ], [ %t10, %L5 ]
  store ptr %t11, ptr %v40, align 8
  %t12 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 7, ptr %t12, align 4
  call void @_Init_thread_footer(ptr @"static.40.3.guard")
  br label %L3
L3:
  %t13 = load ptr, ptr @"static.40.3", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr @"static.40.3", i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define dso_local i32 @"?clobber@@YAHXZ"() {
L0:
  %v42 = alloca [64 x i32], align 4
  %v43 = alloca i32, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = sub nsw i32 0, 1
  %t3 = load i32, ptr %v43, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v42, i64 %t5
  store atomic volatile i32 %t2, ptr %t6 release, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v43, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v43, align 4
  br label %L1
L4:
  %t9 = sext i32 63 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v42, i64 %t10
  %t12 = load atomic volatile i32, ptr %t11 acquire, align 4
  %t13 = add nsw i32 %t12, 1
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 0, ptr %v45, align 4
  store i32 0, ptr %v46, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v46, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v45, align 4
  %t3 = mul nsw i32 %t2, 31
  %t4 = call i32 @"?nested@@YAHH@Z"(i32 1)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?member_of@@YAHH@Z"(i32 0)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?held@@YAHH@Z"(i32 1)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?object@@YAHH@Z"(i32 0)
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v45, align 4
  %t15 = call i32 @"?clobber@@YAHXZ"()
  %t16 = load i32, ptr %v45, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v45, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v46, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v46, align 4
  br label %L1
L4:
  %t20 = load i32, ptr %v45, align 4
  %t21 = mul nsw i32 %t20, 16
  %t22 = load i32, ptr @"?alive@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define internal void @"static.end.0"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?global@@3UL@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"static.31.0.rt1")
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.34.1.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.34.1.rt1")
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.34.1.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.34.1.rt2")
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.37.2.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.37.2.rt2")
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.37.2.rt3", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.37.2.rt3")
  ret void
}

define internal void @"static.end.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.40.3.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.40.3.rt1")
  ret void
}

define internal void @"static.end.7"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.40.3.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.40.3.rt2")
  ret void
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?alive@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?alive@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t2, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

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

@"static.31.0" = internal global ptr null, align 8

@"static.31.0.guard" = internal global i32 0, align 4

@"static.31.0.rt1" = internal global [4 x i8] zeroinitializer, align 4

@"static.34.1" = internal global ptr null, align 8

@"static.34.1.guard" = internal global i32 0, align 4

@"static.34.1.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.34.1.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.37.2" = internal global ptr null, align 8

@"static.37.2.guard" = internal global i32 0, align 4

@"static.37.2.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.37.2.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.37.2.rt3" = internal global [8 x i8] zeroinitializer, align 4

@"static.40.3" = internal global [16 x i8] zeroinitializer, align 8

@"static.40.3.guard" = internal global i32 0, align 4

@"static.40.3.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.40.3.rt2" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

