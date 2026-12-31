target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @"?make@@YA?AUW@@H@Z"(ptr sret([16 x i8]) align 4 @"?$RT1@member_element@@3AEBHEB", i32 1)
  %t0 = call i32 @atexit(ptr @"static.end.0")
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@member_element@@3AEBHEB", i64 4
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr @"?member_element@@3AEBHEB", align 8
  ret void
}

@"?member_element@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@element@@3AEBUT@@EB", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@element@@3AEBUT@@EB", i32 2)
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@element@@3AEBUT@@EB", i64 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %t1, i32 3)
  %t3 = call i32 @atexit(ptr @"static.end.1")
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?$RT1@element@@3AEBUT@@EB", i64 %t5
  store ptr %t6, ptr @"?element@@3AEBUT@@EB", align 8
  ret void
}

@"?element@@3AEBUT@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load i32, ptr @"?made@@3HA", align 4
  %t1 = add nsw i32 %t0, 0
  store i32 %t1, ptr @"?made@@3HA", align 4
  call void @"?make@@YA?AUW@@H@Z"(ptr sret([16 x i8]) align 4 @"?$RT1@after_comma@@3AEBHEB", i32 4)
  %t2 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"?$RT1@after_comma@@3AEBHEB", ptr @"?after_comma@@3AEBHEB", align 8
  ret void
}

@"?after_comma@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@objects@@3AEAY01$$CBUT@@EA", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@objects@@3AEAY01$$CBUT@@EA", i32 5)
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@objects@@3AEAY01$$CBUT@@EA", i64 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %t1, i32 6)
  store ptr @"?$RT1@objects@@3AEAY01$$CBUT@@EA", ptr @"?objects@@3AEAY01$$CBUT@@EA", align 8
  %t3 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

@"?$RT1@objects@@3AEAY01$$CBUT@@EA" = internal global [8 x i8] zeroinitializer, align 4

@"?objects@@3AEAY01$$CBUT@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@cast@@3$$QEAUT@@EA", i32 9)
  %t1 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"?$RT1@cast@@3$$QEAUT@@EA", ptr @"?cast@@3$$QEAUT@@EA", align 8
  ret void
}

@"?cast@@3$$QEAUT@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?$RT1@unbounded@@3AEAY02$$CBHEA" = internal global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?unbounded@@3AEAY02$$CBHEA" = dso_local constant ptr @"?$RT1@unbounded@@3AEAY02$$CBHEA", align 8

define internal void @"global.init.5"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@under_comma@@3AEBUT@@EB", i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@under_comma@@3AEBUT@@EB", i32 2)
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@under_comma@@3AEBUT@@EB", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 0, ptr %t4, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  %t5 = call i32 @atexit(ptr @"static.end.5")
  store ptr @"?$RT1@under_comma@@3AEBUT@@EB", ptr @"?under_comma@@3AEBUT@@EB", align 8
  ret void
}

@"?under_comma@@3AEBUT@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"?make@@YA?AUW@@H@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v23, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = load i32, ptr %v23, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t2, i64 8
  %t9 = load i32, ptr %v23, align 4
  %t10 = add nsw i32 %t9, 3
  store i32 %t10, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?local_element@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load atomic i32, ptr @"static.34.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.34.0.guard")
  %t4 = load atomic i32, ptr @"static.34.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v34 = getelementptr inbounds i8, ptr @"static.34.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 @"static.34.0.rt1", i8 0, i64 12, i1 false)
  %t6 = load i32, ptr %v32, align 4
  store i32 %t6, ptr @"static.34.0.rt1", align 4
  %t7 = getelementptr inbounds i8, ptr @"static.34.0.rt1", i64 4
  %t8 = load i32, ptr %v32, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = getelementptr inbounds i8, ptr @"static.34.0.rt1", i64 8
  %t11 = load i32, ptr %v32, align 4
  %t12 = add nsw i32 %t11, 2
  store i32 %t12, ptr %t10, align 4
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr @"static.34.0.rt1", i64 %t14
  store ptr %t15, ptr %v34, align 8
  call void @_Init_thread_footer(ptr @"static.34.0.guard")
  br label %L3
L3:
  %t16 = load ptr, ptr @"static.34.0", align 8
  %t17 = load i32, ptr %t16, align 4
  ret i32 %t17
}

define dso_local i32 @"?overwrite@@YAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  %v37 = alloca [24 x i32], align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp slt i32 %t0, 24
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v35, align 4
  %t3 = load i32, ptr %v38, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v37, i64 %t5
  store atomic volatile i32 %t2, ptr %t6 release, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v38, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v38, align 4
  br label %L1
L4:
  %t9 = sext i32 5 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v37, i64 %t10
  %t12 = load atomic volatile i32, ptr %t11 acquire, align 4
  ret i32 %t12
}

define dso_local i32 @"?comma_value@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t0, ptr %v42, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 3)
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v43, i32 4)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"??1T@@QEAA@XZ"(ptr %v43)
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr %v42, align 4
  %t5 = sub nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %t0 = trunc i64 12 to i32
  %t1 = load ptr, ptr @"?under_comma@@3AEBUT@@EB", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?comma_value@@YAHXZ"()
  %t5 = srem i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v45, align 4
  %t7 = call i32 @"?local_element@@YAHH@Z"(i32 20)
  store i32 %t7, ptr %v46, align 4
  %t8 = call i32 @"?overwrite@@YAHH@Z"(i32 77)
  %t9 = load i32, ptr %v45, align 4
  %t10 = load i32, ptr %v46, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?local_element@@YAHH@Z"(i32 30)
  %t13 = add nsw i32 %t11, %t12
  %t14 = load ptr, ptr @"?member_element@@3AEBHEB", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr @"?element@@3AEBUT@@EB", align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr @"?after_comma@@3AEBHEB", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t21, %t24
  %t26 = load ptr, ptr @"?objects@@3AEAY01$$CBUT@@EA", align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t25, %t31
  %t33 = add nsw i32 %t32, 1000000
  %t34 = load ptr, ptr @"?cast@@3$$QEAUT@@EA", align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 10000000
  %t37 = add nsw i32 %t33, %t36
  %t38 = load i32, ptr @"?made@@3HA", align 4
  %t39 = srem i32 %t38, 1000
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr @"?ended@@3HA", align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = add nsw i32 %t40, %t42
  ret i32 %t43
}

define internal void @"static.end.0"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@member_element@@3AEBHEB")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@element@@3AEBUT@@EB", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@element@@3AEBUT@@EB")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@after_comma@@3AEBHEB")
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@objects@@3AEAY01$$CBUT@@EA", i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t0)
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@objects@@3AEAY01$$CBUT@@EA")
  ret void
}

define internal void @"static.end.4"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@cast@@3$$QEAUT@@EA")
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@under_comma@@3AEBUT@@EB")
  ret void
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v16, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"?$RT1@member_element@@3AEBHEB" = internal global [16 x i8] zeroinitializer, align 4

@"?$RT1@element@@3AEBUT@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@after_comma@@3AEBHEB" = internal global [16 x i8] zeroinitializer, align 4

@"?$RT1@cast@@3$$QEAUT@@EA" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@under_comma@@3AEBUT@@EB" = internal global [16 x i8] zeroinitializer, align 4

@"static.34.0" = internal global ptr null, align 8

@"static.34.0.guard" = internal global i32 0, align 4

@"static.34.0.rt1" = internal global [12 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

