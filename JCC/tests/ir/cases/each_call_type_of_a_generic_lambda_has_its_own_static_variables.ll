target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?next@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.18.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.18.0", align 4
  %t2 = load i32, ptr @"static.18.0", align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.1")
  %t1 = load atomic i32, ptr @"static.23.2.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.23.2.guard")
  %t5 = load atomic i32, ptr @"static.23.2.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v23 = getelementptr inbounds i8, ptr @"static.23.2", i64 0
  %t7 = call i32 @"?next@@YAHXZ"()
  %t8 = call ptr @"??0Rec@@QEAA@H@Z"(ptr %v23, i32 %t7)
  %t9 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"static.23.2.guard")
  br label %L3
L3:
  %t10 = load i32, ptr @"static.24.3", align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr @"static.24.3", align 4
  %t12 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.1")
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t12, align 4
  %t15 = load i32, ptr @"static.23.2", align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = load i32, ptr @"static.24.3", align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t16, %t18
  %t20 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.1")
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v21, align 4
  %t24 = mul nsw i32 %t23, 0
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define internal i32 @"lambda.2"(ptr %closure, double %a0) {
L0:
  %v21 = alloca double, align 8
  store double %a0, ptr %v21, align 8
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.4")
  %t1 = load atomic i32, ptr @"static.23.5.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.23.5.guard")
  %t5 = load atomic i32, ptr @"static.23.5.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v23 = getelementptr inbounds i8, ptr @"static.23.5", i64 0
  %t7 = call i32 @"?next@@YAHXZ"()
  %t8 = call ptr @"??0Rec@@QEAA@H@Z"(ptr %v23, i32 %t7)
  %t9 = call i32 @atexit(ptr @"static.end.1")
  call void @_Init_thread_footer(ptr @"static.23.5.guard")
  br label %L3
L3:
  %t10 = load i32, ptr @"static.24.6", align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr @"static.24.6", align 4
  %t12 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.4")
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t12, align 4
  %t15 = load i32, ptr @"static.23.5", align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = load i32, ptr @"static.24.6", align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t16, %t18
  %t20 = call ptr @llvm.threadlocal.address.p0(ptr @"static.22.4")
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = load double, ptr %v21, align 8
  %t24 = fptosi double %t23 to i32
  %t25 = mul nsw i32 %t24, 0
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v20, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v20, i32 1)
  store i32 %t0, ptr %v25, align 4
  %t1 = call i32 @"lambda.2"(ptr %v20, double 0x4000000000000000)
  store i32 %t1, ptr %v26, align 4
  %t2 = call i32 @"lambda.1"(ptr %v20, i32 3)
  store i32 %t2, ptr %v27, align 4
  %t3 = call i32 @"lambda.2"(ptr %v20, double 0x4010000000000000)
  store i32 %t3, ptr %v28, align 4
  %t4 = load i32, ptr %v25, align 4
  %t5 = icmp eq i32 %t4, 111
  %t6 = load i32, ptr %v26, align 4
  %t7 = icmp eq i32 %t6, 211
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 %t5 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = load i32, ptr %v27, align 4
  %t13 = icmp eq i32 %t12, 122
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t11, %t15
  %t17 = load i32, ptr %v28, align 4
  %t18 = icmp eq i32 %t17, 222
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 8
  %t21 = add nsw i32 %t16, %t20
  ret i32 %t21
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Rec@@QEAA@XZ"(ptr @"static.23.2")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1Rec@@QEAA@XZ"(ptr @"static.23.5")
  ret void
}

define linkonce_odr dso_local ptr @"??0Rec@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Rec@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Rec@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Rec@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.18.0" = internal global i32 0, align 4

@"static.22.1" = internal thread_local global i32 0, align 4

@"static.23.2" = internal global [4 x i8] zeroinitializer, align 4

@"static.23.2.guard" = internal global i32 0, align 4

@"static.24.3" = internal global i32 0, align 4

@"static.22.4" = internal thread_local global i32 0, align 4

@"static.23.5" = internal global [4 x i8] zeroinitializer, align 4

@"static.23.5.guard" = internal global i32 0, align 4

@"static.24.6" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

