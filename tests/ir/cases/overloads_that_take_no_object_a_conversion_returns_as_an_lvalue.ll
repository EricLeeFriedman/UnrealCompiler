target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Text@@QEAA@XZ"(ptr @"?shared@@3UText@@A")
  ret void
}

@"?shared@@3UText@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0View@@QEAA@XZ"(ptr @"?cell_view@@3UView@@A")
  ret void
}

@"?cell_view@@3UView@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Fixed@@QEAA@XZ"(ptr @"?fixed@@3UFixed@@A")
  ret void
}

@"?fixed@@3UFixed@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?seen@@3HA", align 4
  ret void
}

define dso_local ptr @"??BRow@@QEBAAEBUFixed@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret ptr @"?fixed@@3UFixed@@A"
}

define dso_local void @"?take@@YAXAEAUText@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  ret void
}

define dso_local void @"?take@@YAX$$QEAUText@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

define dso_local void @"?keep@@YAXAEBUText@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  ret void
}

define dso_local void @"?keep@@YAX$$QEAUText@@@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

define dso_local void @"?show@@YAXAEAUView@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  ret void
}

define dso_local void @"?show@@YAX$$QEAUView@@@Z"(ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

define dso_local void @"?only@@YAX$$QEAUFixed@@@Z"(ptr %a0) {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

define dso_local void @"?one@@YAX$$QEAUText@@@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BOwner@@QEBAAEAUText@@XZ"(ptr %m0)
  call void @"?take@@YAXAEAUText@@@Z"(ptr %t0)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = call ptr @"??BOwner@@QEBAAEAUText@@XZ"(ptr %t0)
  call void @"?take@@YAXAEAUText@@@Z"(ptr %t1)
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = call ptr @"??BOwner@@QEBAAEAUText@@XZ"(ptr %t0)
  call void @"?keep@@YAXAEBUText@@@Z"(ptr %t1)
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = call ptr @"??BCell@@QEAAAEAUView@@XZ"(ptr %t0)
  call void @"?show@@YAXAEAUView@@@Z"(ptr %t1)
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BCell@@QEAAAEAUView@@XZ"(ptr %m0)
  call void @"?show@@YAXAEAUView@@@Z"(ptr %t0)
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v87, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = call ptr @"??0Fixed@@QEAA@AEBURow@@@Z"(ptr %m0, ptr %t0)
  call void @"?only@@YAX$$QEAUFixed@@@Z"(ptr %m0)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v88 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v88, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v85, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load ptr, ptr %v85, align 8
  %t2 = load i8, ptr %m1, align 1
  %t3 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t2)
  call void @"?put@Sink@@QEAAX$$QEAUText@@@Z"(ptr %t0, ptr %m0)
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t1)
  call void @"?set@Sink@@SAX$$QEAUText@@@Z"(ptr %m0)
  ret void
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v90 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v90, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v85, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v85, align 8
  %t3 = load i8, ptr %m1, align 1
  %t4 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t3)
  call void %t1(ptr %m0)
  ret void
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t1)
  call void @"?one@@YAX$$QEAUText@@@Z"(ptr %m0)
  ret void
}

define internal void @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t1)
  store ptr %m0, ptr %v91, align 8
  %t3 = load ptr, ptr %v91, align 8
  ret void
}

define internal void @"lambda.11"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %m0, i8 %t1)
  call void @"?one@@YAX$$QEAUText@@@Z"(ptr %m0)
  ret void
}

define internal void @"lambda.12"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %v92 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = call ptr @"??BOwner@@QEBAAEAUText@@XZ"(ptr %t0)
  %t2 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %v92, ptr %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [8 x i8], align 8
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %v88 = alloca [1 x i8], align 1
  %v90 = alloca ptr, align 8
  store ptr @"?one@@YAX$$QEAUText@@@Z", ptr %v90, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$from@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t0)
  %t2 = icmp ne i32 %t1, 61
  br i1 %t2, label %L1, label %L2
L1:
  ret i32 1
L2:
  store ptr %v85, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t3 = load i64, ptr %m2, align 8
  %t4 = call i32 @"??$from@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %t3)
  %t5 = icmp ne i32 %t4, 61
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 2
L4:
  store ptr %v85, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t6 = load i64, ptr %m4, align 8
  %t7 = call i32 @"??$from@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %t6)
  %t8 = icmp ne i32 %t7, 65
  br i1 %t8, label %L5, label %L6
L5:
  ret i32 3
L6:
  store ptr %v86, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 8, i1 false)
  %t9 = load i64, ptr %m6, align 8
  %t10 = call i32 @"??$from@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z"(i64 %t9)
  %t11 = icmp ne i32 %t10, 61
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 4
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %m9, i64 1, i1 false)
  %t12 = load i8, ptr %m8, align 1
  %t13 = call i32 @"??$from@V<lambda_5>@?1??run@@YAHXZ@@@YAHV<lambda_5>@?1??run@@YAHXZ@@Z"(i8 %t12)
  %t14 = icmp ne i32 %t13, 61
  br i1 %t14, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t15 = sext i32 1 to i64
  %t16 = icmp ne i64 1, %t15
  br i1 %t16, label %L11, label %L12
L11:
  ret i32 6
L12:
  store ptr %v87, ptr %m11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m11, i64 8, i1 false)
  %t17 = load i64, ptr %m10, align 8
  %t18 = call i32 @"??$from@V<lambda_6>@?1??run@@YAHXZ@@@YAHV<lambda_6>@?1??run@@YAHXZ@@Z"(i64 %t17)
  %t19 = icmp ne i32 %t18, 94
  br i1 %t19, label %L13, label %L14
L13:
  ret i32 7
L14:
  store ptr %v88, ptr %m13, align 8
  %t20 = getelementptr inbounds i8, ptr %m13, i64 8
  store ptr %v85, ptr %t20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m13, i64 16, i1 false)
  %t21 = call i32 @"??$from@V<lambda_7>@?1??run@@YAHXZ@@@YAHV<lambda_7>@?1??run@@YAHXZ@@Z"(ptr %m12)
  %t22 = icmp ne i32 %t21, 84
  br i1 %t22, label %L15, label %L16
L15:
  ret i32 8
L16:
  store ptr %v85, ptr %m15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m15, i64 8, i1 false)
  %t23 = load i64, ptr %m14, align 8
  %t24 = call i32 @"??$from@V<lambda_8>@?1??run@@YAHXZ@@@YAHV<lambda_8>@?1??run@@YAHXZ@@Z"(i64 %t23)
  %t25 = icmp ne i32 %t24, 84
  br i1 %t25, label %L17, label %L18
L17:
  ret i32 9
L18:
  store ptr %v90, ptr %m17, align 8
  %t26 = getelementptr inbounds i8, ptr %m17, i64 8
  store ptr %v85, ptr %t26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m17, i64 16, i1 false)
  %t27 = call i32 @"??$from@V<lambda_9>@?1??run@@YAHXZ@@@YAHV<lambda_9>@?1??run@@YAHXZ@@Z"(ptr %m16)
  %t28 = icmp ne i32 %t27, 84
  br i1 %t28, label %L19, label %L20
L19:
  ret i32 10
L20:
  store ptr %v85, ptr %m19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m19, i64 8, i1 false)
  %t29 = load i64, ptr %m18, align 8
  %t30 = call i32 @"??$from@V<lambda_10>@?1??run@@YAHXZ@@@YAHV<lambda_10>@?1??run@@YAHXZ@@Z"(i64 %t29)
  %t31 = icmp ne i32 %t30, 84
  br i1 %t31, label %L21, label %L22
L21:
  ret i32 11
L22:
  store ptr %v85, ptr %m21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m20, ptr align 8 %m21, i64 8, i1 false)
  %t32 = load i64, ptr %m20, align 8
  %t33 = call i32 @"??$from@V<lambda_11>@?1??run@@YAHXZ@@@YAHV<lambda_11>@?1??run@@YAHXZ@@Z"(i64 %t32)
  %t34 = icmp ne i32 %t33, 8
  br i1 %t34, label %L23, label %L24
L23:
  ret i32 12
L24:
  store ptr %v85, ptr %m23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m22, ptr align 8 %m23, i64 8, i1 false)
  %t35 = load i64, ptr %m22, align 8
  %t36 = call i32 @"??$from@V<lambda_12>@?1??run@@YAHXZ@@@YAHV<lambda_12>@?1??run@@YAHXZ@@Z"(i64 %t35)
  %t37 = icmp ne i32 %t36, 84
  br i1 %t37, label %L25, label %L26
L25:
  ret i32 13
L26:
  store ptr %v85, ptr %m25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m24, ptr align 8 %m25, i64 8, i1 false)
  %t38 = load i64, ptr %m24, align 8
  %t39 = call i32 @"??$from@V<lambda_13>@?1??run@@YAHXZ@@@YAHV<lambda_13>@?1??run@@YAHXZ@@Z"(i64 %t38)
  %t40 = icmp ne i32 %t39, 62
  br i1 %t40, label %L27, label %L28
L27:
  ret i32 14
L28:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Text@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0View@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Fixed@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Fixed@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BOwner@@QEBAAEAUText@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret ptr @"?shared@@3UText@@A"
}

$"??BOwner@@QEBAAEAUText@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v81 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v81, align 1
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.0"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.1"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.2"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BCell@@QEAAAEAUView@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret ptr @"?cell_view@@3UView@@A"
}

$"??BCell@@QEAAAEAUView@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.3"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_5>@?1??run@@YAHXZ@@@YAHV<lambda_5>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v81 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v81, align 1
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.4"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_5>@?1??run@@YAHXZ@@@YAHV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fixed@@QEAA@AEBURow@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 9)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Fixed@@QEAA@AEBURow@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_6>@?1??run@@YAHXZ@@@YAHV<lambda_6>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.5"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_6>@?1??run@@YAHXZ@@@YAHV<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 8)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UOwner@@@Text@@QEAA@UOwner@@@Z" = comdat any

define linkonce_odr dso_local void @"?put@Sink@@QEAAX$$QEAUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

$"?put@Sink@@QEAAX$$QEAUText@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_7>@?1??run@@YAHXZ@@@YAHV<lambda_7>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  %t0 = load ptr, ptr %v81, align 8
  call void @"lambda.6"(ptr %t0)
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t1
}

$"??$from@V<lambda_7>@?1??run@@YAHXZ@@@YAHV<lambda_7>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?set@Sink@@SAX$$QEAUText@@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  ret void
}

$"?set@Sink@@SAX$$QEAUText@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_8>@?1??run@@YAHXZ@@@YAHV<lambda_8>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.7"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_8>@?1??run@@YAHXZ@@@YAHV<lambda_8>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_9>@?1??run@@YAHXZ@@@YAHV<lambda_9>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  %t0 = load ptr, ptr %v81, align 8
  call void @"lambda.8"(ptr %t0)
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t1
}

$"??$from@V<lambda_9>@?1??run@@YAHXZ@@@YAHV<lambda_9>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_10>@?1??run@@YAHXZ@@@YAHV<lambda_10>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.9"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_10>@?1??run@@YAHXZ@@@YAHV<lambda_10>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_11>@?1??run@@YAHXZ@@@YAHV<lambda_11>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.10"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_11>@?1??run@@YAHXZ@@@YAHV<lambda_11>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_12>@?1??run@@YAHXZ@@@YAHV<lambda_12>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.11"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_12>@?1??run@@YAHXZ@@@YAHV<lambda_12>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Text@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from@V<lambda_13>@?1??run@@YAHXZ@@@YAHV<lambda_13>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v81 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v81, align 8
  store i32 0, ptr @"?seen@@3HA", align 4
  call void @"lambda.12"(ptr %v81)
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t0
}

$"??$from@V<lambda_13>@?1??run@@YAHXZ@@@YAHV<lambda_13>@?1??run@@YAHXZ@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

