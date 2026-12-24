target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?dd@@3UD@@A" = dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?b2@@3AEAUB2@@EA" = dso_local constant ptr getelementptr (i8, ptr @"?dd@@3UD@@A", i64 4), align 8

@"?cb@@3AEBUB2@@EB" = dso_local constant ptr getelementptr (i8, ptr @"?dd@@3UD@@A", i64 4), align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store ptr %t0, ptr @"?pb2@@3PEAUB2@@EA", align 8
  ret void
}

@"?pb2@@3PEAUB2@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store ptr %t0, ptr @"?pw@@3PEAHEA", align 8
  ret void
}

@"?pw@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store ptr %t0, ptr @"?rw@@3AEAHEA", align 8
  ret void
}

@"?rw@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?ro@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?dd@@3UD@@A", i64 8), align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr @"?vm@@3UM@@A", i32 1)
  ret void
}

@"?vm@@3UM@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = load ptr, ptr @"?vm@@3UM@@A", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr @"?vm@@3UM@@A", i64 %t3
  store ptr %t4, ptr @"?vr@@3AEAUV@@EA", align 8
  ret void
}

@"?vr@@3AEAUV@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = load ptr, ptr @"?vr@@3AEAUV@@EA", align 8
  store ptr %t0, ptr @"?vp@@3PEAUV@@EA", align 8
  ret void
}

@"?vp@@3PEAUV@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?mix@@3UMix@@A", i64 16
  store ptr @"??_7Poly@@6B@", ptr @"?mix@@3UMix@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?mix@@3UMix@@A", i64 8
  store i32 5, ptr %t1, align 4
  store ptr @"??_7Mix@@6B@", ptr @"?mix@@3UMix@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?mix@@3UMix@@A", i64 20
  store i32 6, ptr %t2, align 4
  %t3 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?mix@@3UMix@@A" = dso_local global [24 x i8] zeroinitializer, align 8

@"?mp@@3AEAUPoly@@EA" = dso_local constant ptr @"?mix@@3UMix@@A", align 8

@"?mz@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?mix@@3UMix@@A", i64 20), align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 2
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  %t4 = call i32 @"?f@B2@@QEAAHXZ"(ptr %t3)
  %t5 = icmp ne i32 %t4, 2
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = load ptr, ptr @"?cb@@3AEBUB2@@EB", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp ne i32 %t8, 2
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t11 = load ptr, ptr @"?pb2@@3PEAUB2@@EA", align 8
  %t12 = icmp eq ptr @"?dd@@3UD@@A", null
  %t13 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t14 = select i1 %t12, ptr null, ptr %t13
  %t15 = icmp ne ptr %t11, %t14
  br i1 %t15, label %L8, label %L7
L7:
  %t16 = load ptr, ptr @"?pw@@3PEAHEA", align 8
  %t17 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t18 = icmp ne ptr %t16, %t17
  br label %L8
L8:
  %t19 = phi i1 [ true, %L6 ], [ %t18, %L7 ]
  br i1 %t19, label %L10, label %L9
L9:
  %t20 = load ptr, ptr @"?rw@@3AEAHEA", align 8
  %t21 = load ptr, ptr @"?pw@@3PEAHEA", align 8
  %t22 = icmp ne ptr %t20, %t21
  br label %L10
L10:
  %t23 = phi i1 [ true, %L8 ], [ %t22, %L9 ]
  br i1 %t23, label %L12, label %L11
L11:
  %t24 = load ptr, ptr @"?ro@@3AEAHEA", align 8
  %t25 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 8
  %t26 = icmp ne ptr %t24, %t25
  br label %L12
L12:
  %t27 = phi i1 [ true, %L10 ], [ %t26, %L11 ]
  br i1 %t27, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t28 = load ptr, ptr @"?vp@@3PEAUV@@EA", align 8
  store ptr null, ptr %m0, align 8
  %t29 = icmp eq ptr @"?vm@@3UM@@A", null
  br i1 %t29, label %L16, label %L15
L15:
  %t30 = load ptr, ptr @"?vm@@3UM@@A", align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = getelementptr inbounds i8, ptr @"?vm@@3UM@@A", i64 %t33
  store ptr %t34, ptr %m0, align 8
  br label %L16
L16:
  %t35 = load ptr, ptr %m0, align 8
  %t36 = icmp ne ptr %t28, %t35
  br i1 %t36, label %L17, label %L18
L17:
  ret i32 3
L18:
  %t37 = load ptr, ptr @"?mp@@3AEAUPoly@@EA", align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp ne i32 %t39, 5
  br i1 %t40, label %L20, label %L19
L19:
  %t41 = load ptr, ptr @"?mz@@3AEAHEA", align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = icmp ne i32 %t42, 6
  br label %L20
L20:
  %t44 = phi i1 [ true, %L18 ], [ %t43, %L19 ]
  br i1 %t44, label %L22, label %L21
L21:
  %t45 = load ptr, ptr @"?mp@@3AEAUPoly@@EA", align 8
  %t46 = icmp ne ptr %t45, @"?mix@@3UMix@@A"
  br label %L22
L22:
  %t47 = phi i1 [ true, %L20 ], [ %t46, %L21 ]
  br i1 %t47, label %L23, label %L24
L23:
  ret i32 4
L24:
  %t48 = load ptr, ptr @"?b2@@3AEAUB2@@EA", align 8
  store i32 9, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr @"?dd@@3UD@@A", i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = sub nsw i32 %t50, 9
  ret i32 %t51
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  br label %L2
L2:
  ret ptr %this
}

$"??0M@@QEAA@XZ" = comdat any

define internal void @"static.end.0"() {
L0:
  call void @"??1Poly@@UEAA@XZ"(ptr @"?mix@@3UMix@@A")
  %t0 = getelementptr inbounds i8, ptr @"?mix@@3UMix@@A", i64 16
  ret void
}

define linkonce_odr dso_local i32 @"?f@B2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@B2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Poly@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Poly@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Poly@@UEAA@XZ" = comdat any

@"??_7Poly@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GPoly@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Poly@@6B@" = comdat any

@"??_7Mix@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GMix@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Mix@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GPoly@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Poly@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GPoly@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GMix@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Poly@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMix@@UEAAPEAXI@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8M@@7B@" = comdat any

@"??_8M@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

