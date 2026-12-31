target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Derived@@QEAA@XZ"(ptr @"?$RT1@by_static@@3AEBUBase@@EB")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@by_static@@3AEBUBase@@EB", ptr @"?by_static@@3AEBUBase@@EB", align 8
  ret void
}

@"?by_static@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Derived@@QEAA@XZ"(ptr @"?$RT1@by_c@@3AEBUBase@@EB")
  %t1 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"?$RT1@by_c@@3AEBUBase@@EB", ptr @"?by_c@@3AEBUBase@@EB", align 8
  ret void
}

@"?by_c@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Derived@@QEAA@XZ"(ptr @"?$RT1@by_name@@3AEBUBase@@EB")
  %t1 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"?$RT1@by_name@@3AEBUBase@@EB", ptr @"?by_name@@3AEBUBase@@EB", align 8
  ret void
}

@"?by_name@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@member@@3AEBHEB", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@member@@3AEBHEB", i32 6)
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@member@@3AEBHEB", i64 4
  store i32 7, ptr %t1, align 4
  %t2 = call i32 @atexit(ptr @"static.end.3")
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@member@@3AEBHEB", i64 4
  store ptr %t3, ptr @"?member@@3AEBHEB", align 8
  ret void
}

@"?member@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?$RT1@number@@3AEBHEB" = internal global [4 x i8] c"\05\00\00\00", align 4

@"?number@@3AEBHEB" = dso_local constant ptr @"?$RT1@number@@3AEBHEB", align 8

define dso_local i32 @"?made_of_calls@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  store i32 0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v42, align 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %v43, i32 9)
  %t3 = load i32, ptr %v42, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v42, align 4
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %v44, i32 8)
  %t6 = load i32, ptr %v43, align 4
  %t7 = load i32, ptr %v44, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v42, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v42, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v44)
  call void @"??1T@@QEAA@XZ"(ptr %v43)
  %t11 = load i32, ptr %v42, align 4
  ret i32 %t11
}

define dso_local i32 @"?of_kind@@YAHXZ"() {
L0:
  %v48 = alloca i8, align 1
  %v49 = alloca ptr, align 8
  store i8 3, ptr %v48, align 1
  store ptr %v48, ptr %v49, align 8
  %t0 = trunc i32 13 to i8
  store i8 %t0, ptr %v48, align 1
  %t1 = load ptr, ptr %v49, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?local_casts@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v51 = alloca float, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store float 0x4016000000000000, ptr %v51, align 4
  %t0 = load float, ptr %v51, align 4
  %t1 = fptosi float %t0 to i32
  store i32 %t1, ptr %m0, align 4
  store ptr %m0, ptr %v52, align 8
  %t2 = load float, ptr %v51, align 4
  %t3 = fptosi float %t2 to i32
  store i32 %t3, ptr %m1, align 4
  store ptr %m1, ptr %v53, align 8
  %t4 = load atomic i32, ptr @"static.54.0.guard" unordered, align 4
  %t5 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t4, %t6
  br i1 %t7, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.54.0.guard")
  %t8 = load atomic i32, ptr @"static.54.0.guard" unordered, align 4
  %t9 = icmp eq i32 %t8, -1
  br i1 %t9, label %L2, label %L3
L2:
  %v54 = getelementptr inbounds i8, ptr @"static.54.0", i64 0
  %t10 = call ptr @"??0Derived@@QEAA@XZ"(ptr @"static.54.0.rt1")
  %t11 = call i32 @atexit(ptr @"static.end.4")
  store ptr @"static.54.0.rt1", ptr %v54, align 8
  call void @_Init_thread_footer(ptr @"static.54.0.guard")
  br label %L3
L3:
  %t12 = load atomic i32, ptr @"static.55.1.guard" unordered, align 4
  %t13 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp sgt i32 %t12, %t14
  br i1 %t15, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.55.1.guard")
  %t16 = load atomic i32, ptr @"static.55.1.guard" unordered, align 4
  %t17 = icmp eq i32 %t16, -1
  br i1 %t17, label %L5, label %L6
L5:
  %v55 = getelementptr inbounds i8, ptr @"static.55.1", i64 0
  %t18 = call ptr @"??0T@@QEAA@H@Z"(ptr @"static.55.1.rt1", i32 2)
  %t19 = call i32 @atexit(ptr @"static.end.5")
  store ptr @"static.55.1.rt1", ptr %v55, align 8
  call void @_Init_thread_footer(ptr @"static.55.1.guard")
  br label %L6
L6:
  %t20 = load ptr, ptr %v52, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = load ptr, ptr %v53, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t22, %t25
  %t27 = load ptr, ptr @"static.54.0", align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t26, %t29
  %t31 = load ptr, ptr @"static.55.1", align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  %t0 = load ptr, ptr @"?by_static@@3AEBUBase@@EB", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"?by_c@@3AEBUBase@@EB", align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr @"?by_name@@3AEBUBase@@EB", align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = load ptr, ptr @"?member@@3AEBHEB", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr @"?number@@3AEBHEB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t16, %t19
  store i32 %t20, ptr %v57, align 4
  %t21 = call i32 @"?made_of_calls@@YAHXZ"()
  %t22 = call i32 @"?of_kind@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = load i32, ptr %v57, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v57, align 4
  %t26 = call i32 @"?local_casts@@YAHXZ"()
  %t27 = call i32 @"?local_casts@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = load i32, ptr %v57, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v57, align 4
  %t31 = load i32, ptr %v57, align 4
  %t32 = load i32, ptr @"?ended@@3HA", align 4
  %t33 = mul nsw i32 %t32, 7
  %t34 = add nsw i32 %t31, %t33
  ret i32 %t34
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr @"?$RT1@by_static@@3AEBUBase@@EB")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr @"?$RT1@by_c@@3AEBUBase@@EB")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr @"?$RT1@by_name@@3AEBUBase@@EB")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@member@@3AEBHEB")
  ret void
}

define internal void @"static.end.4"() {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr @"static.54.0.rt1")
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"static.55.1.rt1")
  ret void
}

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 20
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"?$RT1@by_static@@3AEBUBase@@EB" = internal global [24 x i8] zeroinitializer, align 8

@"?$RT1@by_c@@3AEBUBase@@EB" = internal global [24 x i8] zeroinitializer, align 8

@"?$RT1@by_name@@3AEBUBase@@EB" = internal global [24 x i8] zeroinitializer, align 8

@"?$RT1@member@@3AEBHEB" = internal global [8 x i8] zeroinitializer, align 4

@"static.54.0" = internal global ptr null, align 8

@"static.54.0.guard" = internal global i32 0, align 4

@"static.54.0.rt1" = internal global [24 x i8] zeroinitializer, align 8

@"static.55.1" = internal global ptr null, align 8

@"static.55.1.guard" = internal global i32 0, align 4

@"static.55.1.rt1" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

