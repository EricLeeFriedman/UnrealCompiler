target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?log@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v32, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v32, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %t2, i32 %t4)
  ret void
}

define dso_local i32 @"?look@@YAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load atomic i32, ptr @"static.36.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.36.0.guard")
  %t4 = load atomic i32, ptr @"static.36.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v36 = getelementptr inbounds i8, ptr @"static.36.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.36.0.rt1", i8 0, i64 16, i1 false)
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.36.0.rt2", i32 1)
  %t6 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"static.36.0.rt2", ptr @"static.36.0.rt1", align 8
  %t7 = getelementptr inbounds i8, ptr @"static.36.0.rt1", i64 8
  %t8 = call ptr @"??0T@@QEAA@H@Z"(ptr %t7, i32 3)
  %t9 = call i32 @atexit(ptr @"static.end.1")
  %t10 = getelementptr inbounds i8, ptr @"static.36.0.rt1", i64 8
  store ptr %t10, ptr %v36, align 8
  call void @_Init_thread_footer(ptr @"static.36.0.guard")
  br label %L3
L3:
  %t11 = load atomic i32, ptr @"static.37.1.guard" unordered, align 4
  %t12 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp sgt i32 %t11, %t13
  br i1 %t14, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.37.1.guard")
  %t15 = load atomic i32, ptr @"static.37.1.guard" unordered, align 4
  %t16 = icmp eq i32 %t15, -1
  br i1 %t16, label %L5, label %L6
L5:
  %v37 = getelementptr inbounds i8, ptr @"static.37.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.37.1.rt1", i8 0, i64 16, i1 false)
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.37.1.rt2", i32 4)
  %t17 = call i32 @atexit(ptr @"static.end.2")
  %t18 = getelementptr inbounds i8, ptr @"static.37.1.rt2", i64 4
  store ptr %t18, ptr @"static.37.1.rt1", align 8
  %t19 = getelementptr inbounds i8, ptr @"static.37.1.rt1", i64 8
  %t20 = call ptr @"??0T@@QEAA@H@Z"(ptr %t19, i32 6)
  store ptr @"static.37.1.rt1", ptr %v37, align 8
  %t21 = call i32 @atexit(ptr @"static.end.3")
  call void @_Init_thread_footer(ptr @"static.37.1.guard")
  br label %L6
L6:
  %t22 = load atomic i32, ptr @"static.38.2.guard" unordered, align 4
  %t23 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp sgt i32 %t22, %t24
  br i1 %t25, label %L7, label %L9, !prof !{!"branch_weights", i32 1, i32 2000}
L7:
  call void @_Init_thread_header(ptr @"static.38.2.guard")
  %t26 = load atomic i32, ptr @"static.38.2.guard" unordered, align 4
  %t27 = icmp eq i32 %t26, -1
  br i1 %t27, label %L8, label %L9
L8:
  %v38 = getelementptr inbounds i8, ptr @"static.38.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.38.2.rt1", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"static.38.2.rt2", i8 0, i64 16, i1 false)
  call void @"?make@@YA?AUP@@H@Z"(ptr sret([8 x i8]) align 4 @"static.38.2.rt3", i32 7)
  %t28 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"static.38.2.rt3", ptr @"static.38.2.rt2", align 8
  %t29 = getelementptr inbounds i8, ptr @"static.38.2.rt2", i64 8
  %t30 = call ptr @"??0T@@QEAA@H@Z"(ptr %t29, i32 9)
  %t31 = call i32 @atexit(ptr @"static.end.5")
  store ptr @"static.38.2.rt2", ptr @"static.38.2.rt1", align 8
  %t32 = getelementptr inbounds i8, ptr @"static.38.2.rt1", i64 8
  %t33 = call ptr @"??0T@@QEAA@H@Z"(ptr %t32, i32 10)
  %t34 = call i32 @atexit(ptr @"static.end.6")
  %t35 = getelementptr inbounds i8, ptr @"static.38.2.rt1", i64 8
  store ptr %t35, ptr %v38, align 8
  call void @_Init_thread_footer(ptr @"static.38.2.guard")
  br label %L9
L9:
  call void @"?log@@YAXH@Z"(i32 50)
  %t36 = load ptr, ptr @"static.36.0", align 8
  %t37 = load i32, ptr %t36, align 4
  %t38 = mul nsw i32 %t37, 100
  %t39 = load ptr, ptr @"static.37.1", align 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 10
  %t43 = add nsw i32 %t38, %t42
  %t44 = load ptr, ptr @"static.38.2", align 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t43, %t45
  %t47 = load i32, ptr %v34, align 4
  %t48 = add nsw i32 %t46, %t47
  ret i32 %t48
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?look@@YAHH@Z"(i32 0)
  call void @"?log@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?look@@YAHH@Z"(i32 1)
  call void @"?log@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr @"?h@@3HA", align 4
  ret i32 %t2
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.36.0.rt2", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  call void @"??1T@@QEAA@XZ"(ptr @"static.36.0.rt2")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.36.0.rt1", i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.37.1.rt2", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  call void @"??1T@@QEAA@XZ"(ptr @"static.37.1.rt2")
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.37.1.rt1", i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.38.2.rt3", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  call void @"??1T@@QEAA@XZ"(ptr @"static.38.2.rt3")
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.38.2.rt2", i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.38.2.rt1", i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  ret void
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?log@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  call void @"?log@@YAXH@Z"(i32 40)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.36.0" = internal global ptr null, align 8

@"static.36.0.guard" = internal global i32 0, align 4

@"static.36.0.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.36.0.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.37.1" = internal global ptr null, align 8

@"static.37.1.guard" = internal global i32 0, align 4

@"static.37.1.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.37.1.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.38.2" = internal global ptr null, align 8

@"static.38.2.guard" = internal global i32 0, align 4

@"static.38.2.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.38.2.rt2" = internal global [16 x i8] zeroinitializer, align 8

@"static.38.2.rt3" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

