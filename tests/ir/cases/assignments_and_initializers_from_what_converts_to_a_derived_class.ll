target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

@"?cva@@3HD" = dso_local constant i32 3, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?wr@@3UWR@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?wr@@3UWR@@A", i32 11)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?wr@@3UWR@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?wv@@3UWV@@A" = internal global [4 x i8] c"\0C\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?wx@@3UWX@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?wx@@3UWX@@A", i32 13)
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?wx@@3UWX@@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?wc@@3UWC@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?wc@@3UWC@@A", i32 14)
  %t1 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?wc@@3UWC@@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?w2@@3UW2@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0D2@@QEAA@H@Z"(ptr @"?w2@@3UW2@@A", i32 15)
  %t1 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

@"?w2@@3UW2@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?wcv@@3UWCV@@A" = internal global [4 x i8] c"\10\00\00\00", align 4

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?cwr@@3UWR@@B", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?cwr@@3UWR@@B", i32 17)
  %t1 = call i32 @atexit(ptr @"static.end.4")
  ret void
}

@"?cwr@@3UWR@@B" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?d@@3UD@@A", i32 18)
  %t1 = call i32 @atexit(ptr @"static.end.5")
  ret void
}

@"?d@@3UD@@A" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.6"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr @"?cd@@3UD@@B", i32 19)
  %t1 = call i32 @atexit(ptr @"static.end.6")
  ret void
}

@"?cd@@3UD@@B" = internal global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.7"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?vw@@3UVW@@A", i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0VB@@QEAA@H@Z"(ptr @"?vw@@3UVW@@A", i32 21, i32 1)
  %t1 = call i32 @atexit(ptr @"static.end.7")
  ret void
}

@"?vw@@3UVW@@A" = internal global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.8"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?mw@@3UMW@@A", i32 0)
  %t1 = getelementptr inbounds i8, ptr @"?mw@@3UMW@@A", i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?mw@@3UMW@@A", i64 8
  store i32 2, ptr %t2, align 4
  %t3 = call i32 @atexit(ptr @"static.end.8")
  ret void
}

@"?mw@@3UMW@@A" = internal global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.9"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?mx@@3UMX@@A", i32 0)
  %t1 = getelementptr inbounds i8, ptr @"?mx@@3UMX@@A", i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?mx@@3UMX@@A", i64 8
  store i32 2, ptr %t2, align 4
  %t3 = call i32 @atexit(ptr @"static.end.9")
  ret void
}

@"?mx@@3UMX@@A" = internal global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.10"() {
L0:
  %t0 = call ptr @"??0I@@QEAA@H@Z"(ptr @"?i@@3UI@@A", i32 24)
  ret void
}

@"?i@@3UI@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.11"() {
L0:
  %t0 = call ptr @"??0ID@@QEAA@H@Z"(ptr @"?id@@3UID@@A", i32 25)
  ret void
}

@"?id@@3UID@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.12"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?iw@@3UIW@@A", i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0ID@@QEAA@H@Z"(ptr @"?iw@@3UIW@@A", i32 26)
  ret void
}

@"?iw@@3UIW@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.13"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?ibd@@3UIBD@@A", i32 0)
  %t1 = call i32 @atexit(ptr @"static.end.10")
  ret void
}

@"?ibd@@3UIBD@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.14"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?ibw@@3UIBW@@A", i32 0)
  %t1 = call i32 @atexit(ptr @"static.end.11")
  ret void
}

@"?ibw@@3UIBW@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.15"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?ibx@@3UIBX@@A", i32 0)
  %t1 = call i32 @atexit(ptr @"static.end.12")
  ret void
}

@"?ibx@@3UIBX@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.16"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?tw@@3UTW@@A")
  ret void
}

@"?tw@@3UTW@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.17"() {
L0:
  %t0 = call ptr @"??0T@@QEAA@XZ"(ptr @"?td@@3UTD@@A")
  ret void
}

@"?td@@3UTD@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.18"() {
L0:
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr @"?cibd@@3UIBD@@B", i32 0)
  %t1 = call i32 @atexit(ptr @"static.end.13")
  ret void
}

@"?cibd@@3UIBD@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.19"() {
L0:
  %t0 = call ptr @"??0SetUp@@QEAA@XZ"(ptr @"?setup_@@3USetUp@@A")
  ret void
}

@"?setup_@@3USetUp@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local void @"?L@@YAXH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v16, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?log_@@3HA", align 4
  ret void
}

define dso_local i32 @"?cs@@YAH_NAEAUWR@@AEAUB@@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v234 = alloca i8, align 1
  %v235 = alloca ptr, align 8
  %v236 = alloca ptr, align 8
  %v238 = alloca [4 x i8], align 4
  %v239 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v234, align 1
  store ptr %a1, ptr %v235, align 8
  store ptr %a2, ptr %v236, align 8
  %t1 = call ptr @"??0B@@QEAA@H@Z"(ptr %v238, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load i8, ptr %v234, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v235, align 8
  %t5 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  br label %L3
L2:
  %t7 = load ptr, ptr %v236, align 8
  br label %L3
L3:
  %t8 = phi ptr [ %t6, %L1 ], [ %t7, %L2 ]
  %t9 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v238, ptr %t8)
  %t10 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t10, ptr %v239, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t11 = load i32, ptr %v239, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = load i32, ptr %v238, align 4
  %t14 = add nsw i32 %t12, %t13
  call void @"??1B@@QEAA@XZ"(ptr %v238)
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?wr@@3UWR@@A", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?wx@@3UWX@@A", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?wc@@3UWC@@A", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?w2@@3UW2@@A", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?cwr@@3UWR@@B", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?cd@@3UD@@B", i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.7"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?vw@@3UVW@@A")
  %t0 = getelementptr inbounds i8, ptr @"?vw@@3UVW@@A", i64 16
  call void @"??1V0@@UEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.8"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?mw@@3UMW@@A")
  ret void
}

define internal void @"static.end.9"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?mx@@3UMX@@A")
  ret void
}

define internal void @"static.end.10"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?ibd@@3UIBD@@A")
  ret void
}

define internal void @"static.end.11"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?ibw@@3UIBW@@A")
  ret void
}

define internal void @"static.end.12"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?ibx@@3UIBX@@A")
  ret void
}

define internal void @"static.end.13"() {
L0:
  call void @"??1B@@QEAA@XZ"(ptr @"?cibd@@3UIBD@@B")
  ret void
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = call ptr @"??0B@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v41, align 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0VB@@QEAA@H@Z"(ptr %this, i32 %a0, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v138 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v138, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8VB@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7V0@@6B@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 3, ptr %t4, align 4
  br label %L2
L2:
  %t5 = load i32, ptr %v138, align 4
  %t6 = call ptr @"??0B@@QEAA@H@Z"(ptr %t0, i32 %t5)
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7VB@@6B@", ptr %t12, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0VB@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0I@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v85, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0I@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ID@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v92, align 4
  %t2 = call ptr @"??0I@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0ID@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0SetUp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 22, ptr @"?mw@@3UMW@@A", align 4
  store i32 23, ptr @"?mx@@3UMX@@A", align 4
  store i32 27, ptr @"?ibd@@3UIBD@@A", align 4
  store i32 28, ptr @"?ibw@@3UIBW@@A", align 4
  store i32 29, ptr @"?ibx@@3UIBX@@A", align 4
  store i32 30, ptr @"?tw@@3UTW@@A", align 4
  store i32 31, ptr @"?td@@3UTD@@A", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0SetUp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWR@@QEBAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  call void @"?L@@YAXH@Z"(i32 3)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4B@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?L@@YAXH@Z"(i32 5)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [8 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [8 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = call i32 @"??$as@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z"(ptr %m0, ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call ptr @"??0B@@QEAA@H@Z"(ptr %m1, i32 0)
  %t3 = call i32 @"??$as@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z"(ptr %m1, ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = getelementptr inbounds i8, ptr @"?wx@@3UWX@@A", i64 4
  %t5 = load i32, ptr %t4, align 4
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call ptr @"??0B@@QEAA@H@Z"(ptr %m2, i32 0)
  %t7 = call i32 @"??$as@UB@@UWX@@@@YAHUB@@AEAUWX@@@Z"(ptr %m2, ptr @"?wx@@3UWX@@A")
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = getelementptr inbounds i8, ptr @"?wx@@3UWX@@A", i64 4
  %t9 = load i32, ptr %t8, align 4
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call ptr @"??0B@@QEAA@H@Z"(ptr %m3, i32 0)
  %t11 = call i32 @"??$as@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z"(ptr %m3, ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call ptr @"??0B@@QEAA@H@Z"(ptr %m4, i32 0)
  %t13 = call i32 @"??$as@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z"(ptr %m4, ptr @"?w2@@3UW2@@A")
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call ptr @"??0B@@QEAA@H@Z"(ptr %m5, i32 0)
  %t15 = call i32 @"??$as@UB@@$$CBUWR@@@@YAHUB@@AEBUWR@@@Z"(ptr %m5, ptr @"?cwr@@3UWR@@B")
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call ptr @"??0B@@QEAA@H@Z"(ptr %m6, i32 0)
  %t17 = call i32 @"??$as@UB@@UD@@@@YAHUB@@AEAUD@@@Z"(ptr %m6, ptr @"?d@@3UD@@A")
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call ptr @"??0B@@QEAA@H@Z"(ptr %m7, i32 0)
  %t19 = call i32 @"??$as@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z"(ptr %m7, ptr @"?cd@@3UD@@B")
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call ptr @"??0B@@QEAA@H@Z"(ptr %m8, i32 0)
  %t21 = call i32 @"??$as@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z"(ptr %m8, ptr @"?vw@@3UVW@@A")
  call void @"?told@@YAXH@Z"(i32 %t21)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 @"?wr@@3UWR@@A", i64 4, i1 false)
  %t22 = getelementptr inbounds i8, ptr %m9, i64 4
  %t23 = getelementptr inbounds i8, ptr @"?wr@@3UWR@@A", i64 4
  %t24 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t22, ptr %t23)
  %t25 = call ptr @"??0B@@QEAA@H@Z"(ptr %m10, i32 0)
  %t26 = call i32 @"??$asr@UB@@UWR@@@@YAHUB@@UWR@@@Z"(ptr %m10, ptr %m9)
  call void @"?told@@YAXH@Z"(i32 %t26)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 @"?wv@@3UWV@@A", i64 4, i1 false)
  %t27 = load i32, ptr %m11, align 4
  %t28 = call ptr @"??0B@@QEAA@H@Z"(ptr %m12, i32 0)
  %t29 = call i32 @"??$asr@UB@@UWV@@@@YAHUB@@UWV@@@Z"(ptr %m12, i32 %t27)
  call void @"?told@@YAXH@Z"(i32 %t29)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m13, ptr align 4 @"?d@@3UD@@A", i64 4, i1 false)
  %t30 = getelementptr inbounds i8, ptr %m13, i64 4
  %t31 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  %t32 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t30, ptr %t31)
  %t33 = call ptr @"??0B@@QEAA@H@Z"(ptr %m14, i32 0)
  %t34 = call i32 @"??$asr@UB@@UD@@@@YAHUB@@UD@@@Z"(ptr %m14, ptr %m13)
  call void @"?told@@YAXH@Z"(i32 %t34)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m15, ptr align 4 @"?cd@@3UD@@B", i64 4, i1 false)
  %t35 = getelementptr inbounds i8, ptr %m15, i64 4
  %t36 = getelementptr inbounds i8, ptr @"?cd@@3UD@@B", i64 4
  %t37 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t35, ptr %t36)
  %t38 = call ptr @"??0B@@QEAA@H@Z"(ptr %m16, i32 0)
  %t39 = call i32 @"??$asr@UB@@UD@@@@YAHUB@@UD@@@Z"(ptr %m16, ptr %m15)
  call void @"?told@@YAXH@Z"(i32 %t39)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m17, ptr align 4 @"?wc@@3UWC@@A", i64 4, i1 false)
  %t40 = getelementptr inbounds i8, ptr %m17, i64 4
  %t41 = getelementptr inbounds i8, ptr @"?wc@@3UWC@@A", i64 4
  %t42 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t40, ptr %t41)
  %t43 = call ptr @"??0B@@QEAA@H@Z"(ptr %m18, i32 0)
  %t44 = call i32 @"??$asr@UB@@UWC@@@@YAHUB@@UWC@@@Z"(ptr %m18, ptr %m17)
  call void @"?told@@YAXH@Z"(i32 %t44)
  %t45 = call ptr @"??0B@@QEAA@H@Z"(ptr %m19, i32 0)
  %t46 = call i32 @"??$nm@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z"(ptr %m19, ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t46)
  %t47 = call ptr @"??0B@@QEAA@H@Z"(ptr %m20, i32 0)
  %t48 = call i32 @"??$nm@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z"(ptr %m20, ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t48)
  %t49 = call ptr @"??0B@@QEAA@H@Z"(ptr %m21, i32 0)
  %t50 = call i32 @"??$nm@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z"(ptr %m21, ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t50)
  %t51 = call ptr @"??0B@@QEAA@H@Z"(ptr %m22, i32 0)
  %t52 = call i32 @"??$nm@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z"(ptr %m22, ptr @"?w2@@3UW2@@A")
  call void @"?told@@YAXH@Z"(i32 %t52)
  %t53 = call ptr @"??0B@@QEAA@H@Z"(ptr %m23, i32 0)
  %t54 = call i32 @"??$nm@UB@@UD@@@@YAHUB@@AEAUD@@@Z"(ptr %m23, ptr @"?d@@3UD@@A")
  call void @"?told@@YAXH@Z"(i32 %t54)
  %t55 = call ptr @"??0B@@QEAA@H@Z"(ptr %m24, i32 0)
  %t56 = call i32 @"??$nm@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z"(ptr %m24, ptr @"?cd@@3UD@@B")
  call void @"?told@@YAXH@Z"(i32 %t56)
  %t57 = call ptr @"??0B@@QEAA@H@Z"(ptr %m25, i32 0)
  %t58 = call i32 @"??$nm@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z"(ptr %m25, ptr @"?vw@@3UVW@@A")
  call void @"?told@@YAXH@Z"(i32 %t58)
  %t59 = call i32 @"??$ini@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t59)
  %t60 = call i32 @"??$ini@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t60)
  %t61 = call i32 @"??$ini@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t61)
  %t62 = call i32 @"??$ini@UB@@UW2@@@@YAHAEAUW2@@@Z"(ptr @"?w2@@3UW2@@A")
  call void @"?told@@YAXH@Z"(i32 %t62)
  %t63 = call i32 @"??$ini@UB@@$$CBUWR@@@@YAHAEBUWR@@@Z"(ptr @"?cwr@@3UWR@@B")
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = call i32 @"??$ini@UB@@UVW@@@@YAHAEAUVW@@@Z"(ptr @"?vw@@3UVW@@A")
  call void @"?told@@YAXH@Z"(i32 %t64)
  %t65 = call i32 @"??$inid@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t65)
  %t66 = call i32 @"??$inid@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t66)
  %t67 = call i32 @"??$inid@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t67)
  %t68 = call i32 @"??$inib@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t68)
  %t69 = call i32 @"??$inib@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t69)
  %t70 = call i32 @"??$inib@UB@@UW2@@@@YAHAEAUW2@@@Z"(ptr @"?w2@@3UW2@@A")
  call void @"?told@@YAXH@Z"(i32 %t70)
  %t71 = call i32 @"??$refb@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = call i32 @"??$refb@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t72)
  %t73 = call i32 @"??$refb@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t73)
  %t74 = call i32 @"??$refl@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t74)
  %t75 = call i32 @"??$refl@UB@@UD@@@@YAHAEAUD@@@Z"(ptr @"?d@@3UD@@A")
  call void @"?told@@YAXH@Z"(i32 %t75)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [12 x i8], align 4
  %t0 = call i32 @"??$refl@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$refl@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr @"?wc@@3UWC@@A")
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$refl@UD@@UWR@@@@YAHAEAUWR@@@Z"(ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$refl@UD@@UWV@@@@YAHAEAUWV@@@Z"(ptr @"?wv@@3UWV@@A")
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$refl@UD@@U1@@@YAHAEAUD@@@Z"(ptr @"?d@@3UD@@A")
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$mm@UMW@@@@YAHAEAUMW@@@Z"(ptr @"?mw@@3UMW@@A")
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$mm@UMX@@@@YAHAEAUMX@@@Z"(ptr @"?mx@@3UMX@@A")
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = load i32, ptr @"?mx@@3UMX@@A", align 4
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$mm@UMD@@@@YAHAEAUMD@@@Z"(ptr @"?mw@@3UMW@@A")
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$ib@UIBD@@@@YAHAEAUIBD@@@Z"(ptr @"?ibd@@3UIBD@@A")
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$ib@$$CBUIBD@@@@YAHAEBUIBD@@@Z"(ptr @"?cibd@@3UIBD@@B")
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$ib@UIBW@@@@YAHAEAUIBW@@@Z"(ptr @"?ibw@@3UIBW@@A")
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$ib@UIBX@@@@YAHAEAUIBX@@@Z"(ptr @"?ibx@@3UIBX@@A")
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr @"?ibx@@3UIBX@@A", align 4
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m0, ptr @"?ibd@@3UIBD@@A")
  %t15 = call i32 @"??$ibr@UIBD@@@@YAHUIBD@@@Z"(ptr %m0)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?ibw@@3UIBW@@A")
  %t17 = call i32 @"??$ibr@UIBW@@@@YAHUIBW@@@Z"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call ptr @"??0I@@QEAA@H@Z"(ptr %m2, i32 0)
  %t19 = load i32, ptr %m2, align 4
  %t20 = call i32 @"??$as@UI@@U1@@@YAHUI@@AEAU0@@Z"(i32 %t19, ptr @"?i@@3UI@@A")
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call ptr @"??0I@@QEAA@H@Z"(ptr %m3, i32 0)
  %t22 = load i32, ptr %m3, align 4
  %t23 = call i32 @"??$as@UI@@UID@@@@YAHUI@@AEAUID@@@Z"(i32 %t22, ptr @"?id@@3UID@@A")
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call ptr @"??0I@@QEAA@H@Z"(ptr %m4, i32 0)
  %t25 = load i32, ptr %m4, align 4
  %t26 = call i32 @"??$as@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z"(i32 %t25, ptr @"?iw@@3UIW@@A")
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call ptr @"??0I@@QEAA@H@Z"(ptr %m5, i32 0)
  %t28 = load i32, ptr %m5, align 4
  %t29 = call i32 @"??$nm@UI@@UID@@@@YAHUI@@AEAUID@@@Z"(i32 %t28, ptr @"?id@@3UID@@A")
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call ptr @"??0I@@QEAA@H@Z"(ptr %m6, i32 0)
  %t31 = load i32, ptr %m6, align 4
  %t32 = call i32 @"??$nm@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z"(i32 %t31, ptr @"?iw@@3UIW@@A")
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call ptr @"??0T@@QEAA@XZ"(ptr %m7)
  %t34 = load i32, ptr %m7, align 4
  %t35 = call i32 @"??$as@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z"(i32 %t34, ptr @"?tw@@3UTW@@A")
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call ptr @"??0T@@QEAA@XZ"(ptr %m8)
  %t37 = load i32, ptr %m8, align 4
  %t38 = call i32 @"??$as@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z"(i32 %t37, ptr @"?td@@3UTD@@A")
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call ptr @"??0T@@QEAA@XZ"(ptr %m9)
  %t40 = load i32, ptr %m9, align 4
  %t41 = call i32 @"??$nm@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z"(i32 %t40, ptr @"?tw@@3UTW@@A")
  call void @"?told@@YAXH@Z"(i32 %t41)
  %t42 = call ptr @"??0T@@QEAA@XZ"(ptr %m10)
  %t43 = load i32, ptr %m10, align 4
  %t44 = call i32 @"??$nm@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z"(i32 %t43, ptr @"?td@@3UTD@@A")
  call void @"?told@@YAXH@Z"(i32 %t44)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 @"?id@@3UID@@A", i64 4, i1 false)
  %t45 = load i32, ptr %m11, align 4
  %t46 = call ptr @"??0I@@QEAA@H@Z"(ptr %m12, i32 0)
  %t47 = load i32, ptr %m12, align 4
  %t48 = call i32 @"??$asr@UI@@UID@@@@YAHUI@@UID@@@Z"(i32 %t47, i32 %t45)
  call void @"?told@@YAXH@Z"(i32 %t48)
  %t49 = call ptr @"??0Ho@@QEAA@AEBUWR@@@Z"(ptr %m13, ptr @"?wr@@3UWR@@A")
  %t50 = load ptr, ptr %m13, align 8
  %t51 = load i32, ptr %t50, align 4
  call void @"?told@@YAXH@Z"(i32 %t51)
  %t52 = call ptr @"??0Ho@@QEAA@AEBUWR@@@Z"(ptr %m14, ptr @"?wr@@3UWR@@A")
  %t53 = load ptr, ptr %m14, align 8
  %t54 = getelementptr inbounds i8, ptr @"?wr@@3UWR@@A", i64 4
  %t55 = icmp eq ptr %t53, %t54
  %t56 = zext i1 %t55 to i32
  call void @"?told@@YAXH@Z"(i32 %t56)
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 12, i1 false)
  %t57 = call ptr @"??0D@@QEAA@H@Z"(ptr %m15, i32 1)
  %t58 = getelementptr inbounds i8, ptr %m15, i64 8
  %t59 = call ptr @"??0B@@QEAA@H@Z"(ptr %t58, i32 2)
  %t60 = call i32 @"?go@H3@@QEAAHAEAUWR@@@Z"(ptr %m15, ptr @"?wr@@3UWR@@A")
  call void @"?told@@YAXH@Z"(i32 %t60)
  %t61 = getelementptr inbounds i8, ptr %m15, i64 8
  call void @"??1B@@QEAA@XZ"(ptr %t61)
  %t62 = getelementptr inbounds i8, ptr %m15, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t62)
  %t63 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  %t64 = call i32 @"?cs@@YAH_NAEAUWR@@AEAUB@@@Z"(i1 zeroext true, ptr @"?wr@@3UWR@@A", ptr %t63)
  call void @"?told@@YAXH@Z"(i32 %t64)
  %t65 = load atomic volatile i32, ptr @"?cva@@3HD" acquire, align 4
  %t66 = add nsw i32 %t65, 4
  %t67 = add nsw i32 %t66, 5
  %t68 = add nsw i32 %t67, 6
  call void @"?told@@YAXH@Z"(i32 %t68)
  ret void
}

define linkonce_odr dso_local void @"??1V0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V0@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v146, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v270 = alloca i32, align 4
  store i32 %a0, ptr %v270, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v270, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$as@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v146, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t2, ptr %t1)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t4)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UWX@@@@YAHUB@@AEAUWX@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BWX@@QEBA$$QEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v146, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@UWX@@@@YAHUB@@AEAUWX@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v146, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BW2@@QEBAAEAUD2@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v146, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@$$CBUWR@@@@YAHUB@@AEBUWR@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v146, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v150, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v146, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$as@UB@@$$CBUWR@@@@YAHUB@@AEBUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UD@@@@YAHUB@@AEAUD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %v146, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t2, ptr %t1)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v150, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v146, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$as@UB@@UD@@@@YAHUB@@AEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %v146, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t2, ptr %t1)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v150, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v146, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$as@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %a0, ptr %v146, align 8
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BVW@@QEBAAEAUVB@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v146, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t2, ptr %t1)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v150, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v146, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$as@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  call void @"?L@@YAXH@Z"(i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asr@UB@@UWR@@@@YAHUB@@UWR@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v153 = alloca ptr, align 8
  %v154 = alloca ptr, align 8
  %v157 = alloca i32, align 4
  store ptr %a0, ptr %v153, align 8
  store ptr %a1, ptr %v154, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v154, align 8
  %t1 = call ptr @"??$mv@UWR@@@@YA$$QEAUWR@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load ptr, ptr %v153, align 8
  %t5 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t3)
  %t6 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t6, ptr %v157, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = load i32, ptr %v157, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load ptr, ptr %v153, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  %t12 = getelementptr inbounds i8, ptr %a1, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t12)
  ret i32 %t11
}

$"??$asr@UB@@UWR@@@@YAHUB@@UWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asr@UB@@UWV@@@@YAHUB@@UWV@@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v153 = alloca ptr, align 8
  %v154 = alloca [4 x i8], align 4
  %v157 = alloca i32, align 4
  store ptr %a0, ptr %v153, align 8
  store i32 %a1, ptr %v154, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = call ptr @"??$mv@UWV@@@@YA$$QEAUWV@@AEAU0@@Z"(ptr %v154)
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v153, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t2, ptr %t1)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t4)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v157, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v157, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v153, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$asr@UB@@UWV@@@@YAHUB@@UWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asr@UB@@UD@@@@YAHUB@@UD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v153 = alloca ptr, align 8
  %v154 = alloca ptr, align 8
  %v157 = alloca i32, align 4
  store ptr %a0, ptr %v153, align 8
  store ptr %a1, ptr %v154, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v154, align 8
  %t1 = call ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v153, align 8
  %t4 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t3, ptr %t2)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v157, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v157, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v153, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  %t11 = getelementptr inbounds i8, ptr %a1, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t11)
  ret i32 %t10
}

$"??$asr@UB@@UD@@@@YAHUB@@UD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asr@UB@@UWC@@@@YAHUB@@UWC@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v153 = alloca ptr, align 8
  %v154 = alloca ptr, align 8
  %v157 = alloca i32, align 4
  store ptr %a0, ptr %v153, align 8
  store ptr %a1, ptr %v154, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v154, align 8
  %t1 = call ptr @"??$mv@UWC@@@@YA$$QEAUWC@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load ptr, ptr %v153, align 8
  %t5 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t3)
  %t6 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t6, ptr %v157, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = load i32, ptr %v157, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load ptr, ptr %v153, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  %t12 = getelementptr inbounds i8, ptr %a1, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t12)
  ret i32 %t11
}

$"??$asr@UB@@UWC@@@@YAHUB@@UWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t3)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v164, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v160, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$nm@UB@@UWR@@@@YAHUB@@AEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t1, ptr sret([8 x i8]) align 4 %m0)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t0, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t4)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v164, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v160, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$nm@UB@@UWV@@@@YAHUB@@AEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t3)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v164, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v160, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$nm@UB@@UWC@@@@YAHUB@@AEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = call ptr @"??BW2@@QEBAAEAUD2@@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t3)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v164, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v160, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t10
}

$"??$nm@UB@@UW2@@@@YAHUB@@AEAUW2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UD@@@@YAHUB@@AEAUD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v164, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v160, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$nm@UB@@UD@@@@YAHUB@@AEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v164, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v160, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$nm@UB@@$$CBUD@@@@YAHUB@@AEBUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store ptr %a0, ptr %v160, align 8
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v160, align 8
  %t1 = load ptr, ptr %v161, align 8
  %t2 = call ptr @"??BVW@@QEBAAEAUVB@@XZ"(ptr %t1)
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v164, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v160, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$nm@UB@@UVW@@@@YAHUB@@AEAUVW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v170, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v171, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v170, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t8
}

$"??$ini@UB@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %v170, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t3)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v171, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v170, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t8
}

$"??$ini@UB@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v170, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v171, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v170, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t8
}

$"??$ini@UB@@UWC@@@@YAHAEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@UW2@@@@YAHAEAUW2@@@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call ptr @"??BW2@@QEBAAEAUD2@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v170, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v171, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v170, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t8
}

$"??$ini@UB@@UW2@@@@YAHAEAUW2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@$$CBUWR@@@@YAHAEBUWR@@@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v170, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v171, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v170, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t8
}

$"??$ini@UB@@$$CBUWR@@@@YAHAEBUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ini@UB@@UVW@@@@YAHAEAUVW@@@Z"(ptr %a0) comdat {
L0:
  %v167 = alloca ptr, align 8
  %v170 = alloca [4 x i8], align 4
  %v171 = alloca i32, align 4
  store ptr %a0, ptr %v167, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call ptr @"??BVW@@QEBAAEAUVB@@XZ"(ptr %t0)
  %t2 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v170, ptr %t1)
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v171, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v171, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v170, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1B@@QEAA@XZ"(ptr %v170)
  ret i32 %t7
}

$"??$ini@UB@@UVW@@@@YAHAEAUVW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inid@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %v174 = alloca ptr, align 8
  %v177 = alloca [4 x i8], align 4
  %v178 = alloca i32, align 4
  store ptr %a0, ptr %v174, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v174, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v177, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v178, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v178, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v177, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v177)
  ret i32 %t8
}

$"??$inid@UB@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inid@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v174 = alloca ptr, align 8
  %v177 = alloca [4 x i8], align 4
  %v178 = alloca i32, align 4
  store ptr %a0, ptr %v174, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v174, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %v177, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t3)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v178, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v178, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v177, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v177)
  ret i32 %t8
}

$"??$inid@UB@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inid@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr %a0) comdat {
L0:
  %v174 = alloca ptr, align 8
  %v177 = alloca [4 x i8], align 4
  %v178 = alloca i32, align 4
  store ptr %a0, ptr %v174, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v174, align 8
  %t1 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v177, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v178, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v178, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v177, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v177)
  ret i32 %t8
}

$"??$inid@UB@@UWC@@@@YAHAEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inib@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %v181 = alloca ptr, align 8
  %v184 = alloca [4 x i8], align 4
  %v185 = alloca i32, align 4
  store ptr %a0, ptr %v181, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v181, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v184, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v185, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v185, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v184, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v184)
  ret i32 %t8
}

$"??$inib@UB@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inib@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v181 = alloca ptr, align 8
  %v184 = alloca [4 x i8], align 4
  %v185 = alloca i32, align 4
  store ptr %a0, ptr %v181, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v181, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %v184, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t3)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v185, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v185, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v184, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v184)
  ret i32 %t8
}

$"??$inib@UB@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inib@UB@@UW2@@@@YAHAEAUW2@@@Z"(ptr %a0) comdat {
L0:
  %v181 = alloca ptr, align 8
  %v184 = alloca [4 x i8], align 4
  %v185 = alloca i32, align 4
  store ptr %a0, ptr %v181, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v181, align 8
  %t1 = call ptr @"??BW2@@QEBAAEAUD2@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %v184, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v185, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v185, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v184, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v184)
  ret i32 %t8
}

$"??$inib@UB@@UW2@@@@YAHAEAUW2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refb@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %v188 = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  store ptr %a0, ptr %v188, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v188, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr %v191, align 8
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v192, align 4
  %t4 = load ptr, ptr %v191, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v193, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v192, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr %v193, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$refb@UB@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refb@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v188 = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  store ptr %a0, ptr %v188, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v188, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t1, ptr %v191, align 8
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v192, align 4
  %t3 = load ptr, ptr %v191, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v193, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v192, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v193, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t9)
  ret i32 %t8
}

$"??$refb@UB@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refb@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr %a0) comdat {
L0:
  %v188 = alloca ptr, align 8
  %v191 = alloca ptr, align 8
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  store ptr %a0, ptr %v188, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v188, align 8
  %t1 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr %v191, align 8
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v192, align 4
  %t4 = load ptr, ptr %v191, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v193, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v192, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = load i32, ptr %v193, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$refb@UB@@UWC@@@@YAHAEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UB@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t2)
  store ptr %m0, ptr %v199, align 8
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v200, align 4
  %t5 = load ptr, ptr %v199, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = load i32, ptr %v200, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v201, align 4
  %t10 = add nsw i32 %t8, %t9
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  ret i32 %t10
}

$"??$refl@UB@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UB@@UD@@@@YAHAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store ptr %t1, ptr %v199, align 8
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v200, align 4
  %t3 = load ptr, ptr %v199, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v200, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v201, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$refl@UB@@UD@@@@YAHAEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UB@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t1)
  store ptr %m0, ptr %v199, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t3)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v200, align 4
  %t5 = load ptr, ptr %v199, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = load i32, ptr %v200, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v201, align 4
  %t10 = add nsw i32 %t8, %t9
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  ret i32 %t10
}

$"??$refl@UB@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UB@@UWC@@@@YAHAEAUWC@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t2)
  store ptr %m0, ptr %v199, align 8
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v200, align 4
  %t5 = load ptr, ptr %v199, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t7 = load i32, ptr %v200, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v201, align 4
  %t10 = add nsw i32 %t8, %t9
  call void @"??1B@@QEAA@XZ"(ptr %m0)
  ret i32 %t10
}

$"??$refl@UB@@UWC@@@@YAHAEAUWC@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UD@@UWR@@@@YAHAEAUWR@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  store ptr %m0, ptr %v199, align 8
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v200, align 4
  %t6 = load ptr, ptr %v199, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t9 = load i32, ptr %v200, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load i32, ptr %v201, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t13)
  ret i32 %t12
}

$"??$refl@UD@@UWR@@@@YAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UD@@UWV@@@@YAHAEAUWV@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  call void @"??BWV@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m0)
  store ptr %m0, ptr %v199, align 8
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v200, align 4
  %t2 = load ptr, ptr %v199, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v200, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v201, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t9)
  ret i32 %t8
}

$"??$refl@UD@@UWV@@@@YAHAEAUWV@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$refl@UD@@U1@@@YAHAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v196 = alloca ptr, align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca i32, align 4
  %v201 = alloca i32, align 4
  store ptr %a0, ptr %v196, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v196, align 8
  store ptr %t0, ptr %v199, align 8
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v200, align 4
  %t2 = load ptr, ptr %v199, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %v201, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v200, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v201, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$refl@UD@@U1@@@YAHAEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mm@UMW@@@@YAHAEAUMW@@@Z"(ptr %a0) comdat {
L0:
  %v203 = alloca ptr, align 8
  %v206 = alloca [8 x i8], align 4
  %v207 = alloca i32, align 4
  store ptr %a0, ptr %v203, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v206, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v206, i64 4
  store i32 1, ptr %t1, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load ptr, ptr %v203, align 8
  %t3 = call ptr @"??BMW@@QEBAAEAUMD@@XZ"(ptr %t2)
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v206, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v206, i64 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t8, ptr %v207, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t9 = load i32, ptr %v207, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load i32, ptr %v206, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v206, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  call void @"??1B@@QEAA@XZ"(ptr %v206)
  ret i32 %t16
}

$"??$mm@UMW@@@@YAHAEAUMW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mm@UMX@@@@YAHAEAUMX@@@Z"(ptr %a0) comdat {
L0:
  %v203 = alloca ptr, align 8
  %v206 = alloca [8 x i8], align 4
  %v207 = alloca i32, align 4
  store ptr %a0, ptr %v203, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v206, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v206, i64 4
  store i32 1, ptr %t1, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load ptr, ptr %v203, align 8
  %t3 = call ptr @"??BMX@@QEBA$$QEAUMD@@XZ"(ptr %t2)
  %t4 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v206, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v206, i64 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t8, ptr %v207, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t9 = load i32, ptr %v207, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load i32, ptr %v206, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v206, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  call void @"??1B@@QEAA@XZ"(ptr %v206)
  ret i32 %t16
}

$"??$mm@UMX@@@@YAHAEAUMX@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mm@UMD@@@@YAHAEAUMD@@@Z"(ptr %a0) comdat {
L0:
  %v203 = alloca ptr, align 8
  %v206 = alloca [8 x i8], align 4
  %v207 = alloca i32, align 4
  store ptr %a0, ptr %v203, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v206, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v206, i64 4
  store i32 1, ptr %t1, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load ptr, ptr %v203, align 8
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v206, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v206, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t7, ptr %v207, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t8 = load i32, ptr %v207, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = load i32, ptr %v206, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v206, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  call void @"??1B@@QEAA@XZ"(ptr %v206)
  ret i32 %t15
}

$"??$mm@UMD@@@@YAHAEAUMD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ib@UIBD@@@@YAHAEAUIBD@@@Z"(ptr %a0) comdat {
L0:
  %v209 = alloca ptr, align 8
  %v212 = alloca [4 x i8], align 4
  %v213 = alloca i32, align 4
  store ptr %a0, ptr %v209, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v212, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v209, align 8
  %t2 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v212, ptr %t1)
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v213, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v213, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr %v212, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1B@@QEAA@XZ"(ptr %v212)
  ret i32 %t7
}

$"??$ib@UIBD@@@@YAHAEAUIBD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ib@$$CBUIBD@@@@YAHAEBUIBD@@@Z"(ptr %a0) comdat {
L0:
  %v209 = alloca ptr, align 8
  %v212 = alloca [4 x i8], align 4
  %v213 = alloca i32, align 4
  store ptr %a0, ptr %v209, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v212, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v209, align 8
  %t2 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v212, ptr %t1)
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v213, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v213, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr %v212, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1B@@QEAA@XZ"(ptr %v212)
  ret i32 %t7
}

$"??$ib@$$CBUIBD@@@@YAHAEBUIBD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ib@UIBW@@@@YAHAEAUIBW@@@Z"(ptr %a0) comdat {
L0:
  %v209 = alloca ptr, align 8
  %v212 = alloca [4 x i8], align 4
  %v213 = alloca i32, align 4
  store ptr %a0, ptr %v209, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v212, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v209, align 8
  %t2 = call ptr @"??BIBW@@QEBAAEAUIBD@@XZ"(ptr %t1)
  %t3 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v212, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v213, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v213, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v212, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v212)
  ret i32 %t8
}

$"??$ib@UIBW@@@@YAHAEAUIBW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ib@UIBX@@@@YAHAEAUIBX@@@Z"(ptr %a0) comdat {
L0:
  %v209 = alloca ptr, align 8
  %v212 = alloca [4 x i8], align 4
  %v213 = alloca i32, align 4
  store ptr %a0, ptr %v209, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v212, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v209, align 8
  %t2 = call ptr @"??BIBX@@QEBA$$QEAUIBD@@XZ"(ptr %t1)
  %t3 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v212, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v213, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v213, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v212, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v212)
  ret i32 %t8
}

$"??$ib@UIBX@@@@YAHAEAUIBX@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ibr@UIBD@@@@YAHUIBD@@@Z"(ptr %a0) comdat {
L0:
  %v215 = alloca ptr, align 8
  %v218 = alloca [4 x i8], align 4
  %v219 = alloca i32, align 4
  store ptr %a0, ptr %v215, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v218, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v215, align 8
  %t2 = call ptr @"??$mv@UIBD@@@@YA$$QEAUIBD@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v218, ptr %t2)
  %t4 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t4, ptr %v219, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t5 = load i32, ptr %v219, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load i32, ptr %v218, align 4
  %t8 = add nsw i32 %t6, %t7
  call void @"??1B@@QEAA@XZ"(ptr %v218)
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t8
}

$"??$ibr@UIBD@@@@YAHUIBD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ibr@UIBW@@@@YAHUIBW@@@Z"(ptr %a0) comdat {
L0:
  %v215 = alloca ptr, align 8
  %v218 = alloca [4 x i8], align 4
  %v219 = alloca i32, align 4
  store ptr %a0, ptr %v215, align 8
  %t0 = call ptr @"??0B@@QEAA@H@Z"(ptr %v218, i32 0)
  store i32 0, ptr @"?log_@@3HA", align 4
  %t1 = load ptr, ptr %v215, align 8
  %t2 = call ptr @"??$mv@UIBW@@@@YA$$QEAUIBW@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??BIBW@@QEBAAEAUIBD@@XZ"(ptr %t2)
  %t4 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %v218, ptr %t3)
  %t5 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t5, ptr %v219, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t6 = load i32, ptr %v219, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = load i32, ptr %v218, align 4
  %t9 = add nsw i32 %t7, %t8
  call void @"??1B@@QEAA@XZ"(ptr %v218)
  call void @"??1B@@QEAA@XZ"(ptr %a0)
  ret i32 %t9
}

$"??$ibr@UIBW@@@@YAHUIBW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UI@@U1@@@YAHUI@@AEAU0@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v146, align 4
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v146, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load i32, ptr %v150, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v146, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$as@UI@@U1@@@YAHUI@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UI@@UID@@@@YAHUI@@AEAUID@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v146, align 4
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v146, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load i32, ptr %v150, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v146, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$as@UI@@UID@@@@YAHUI@@AEAUID@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v146, align 4
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BIW@@QEBAAEAUID@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v146, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t3 = load i32, ptr %v150, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v146, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$as@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UI@@UID@@@@YAHUI@@AEAUID@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v160 = alloca [4 x i8], align 4
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v161, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v160, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load i32, ptr %v164, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v160, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$nm@UI@@UID@@@@YAHUI@@AEAUID@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v160 = alloca [4 x i8], align 4
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v161, align 8
  %t1 = call ptr @"??BIW@@QEBAAEAUID@@XZ"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v160, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t3 = load i32, ptr %v164, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v160, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$nm@UI@@UIW@@@@YAHUI@@AEAUIW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v146, align 4
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??BTW@@QEBAAEAUTD@@XZ"(ptr %t0)
  %t2 = call ptr @"??4T@@QEAAAEAU0@AEBU0@@Z"(ptr %v146, ptr %t1)
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v150, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v146, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$as@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$as@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v146 = alloca [4 x i8], align 4
  %v147 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store i32 %a0, ptr %v146, align 4
  store ptr %a1, ptr %v147, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call ptr @"??4T@@QEAAAEAU0@AEBU0@@Z"(ptr %v146, ptr %t0)
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v150, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t3 = load i32, ptr %v150, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v146, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$as@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v160 = alloca [4 x i8], align 4
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v161, align 8
  %t1 = call ptr @"??BTW@@QEBAAEAUTD@@XZ"(ptr %t0)
  %t2 = call ptr @"??4T@@QEAAAEAU0@AEBU0@@Z"(ptr %v160, ptr %t1)
  %t3 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t3, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t4 = load i32, ptr %v164, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v160, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$nm@UT@@UTW@@@@YAHUT@@AEAUTW@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$nm@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v160 = alloca [4 x i8], align 4
  %v161 = alloca ptr, align 8
  %v164 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store ptr %a1, ptr %v161, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v161, align 8
  %t1 = call ptr @"??4T@@QEAAAEAU0@AEBU0@@Z"(ptr %v160, ptr %t0)
  %t2 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t2, ptr %v164, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t3 = load i32, ptr %v164, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v160, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$nm@UT@@UTD@@@@YAHUT@@AEAUTD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asr@UI@@UID@@@@YAHUI@@UID@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v153 = alloca [4 x i8], align 4
  %v154 = alloca [4 x i8], align 4
  %v157 = alloca i32, align 4
  store i32 %a0, ptr %v153, align 4
  store i32 %a1, ptr %v154, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = call ptr @"??$mv@UID@@@@YA$$QEAUID@@AEAU0@@Z"(ptr %v154)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v153, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t1, ptr %v157, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t2 = load i32, ptr %v157, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v153, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$asr@UI@@UID@@@@YAHUI@@UID@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ho@@QEAA@AEBUWR@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v223 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v223, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v223, align 8
  %t3 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store ptr %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Ho@@QEAA@AEBUWR@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@H3@@QEAAHAEAUWR@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v231 = alloca ptr, align 8
  %v233 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v231, align 8
  store i32 0, ptr @"?log_@@3HA", align 4
  %t0 = load ptr, ptr %v231, align 8
  %t1 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t2)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load ptr, ptr %v231, align 8
  %t9 = call ptr @"??BWR@@QEBAAEAUD@@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = call ptr @"??4B@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t10)
  %t12 = load i32, ptr @"?log_@@3HA", align 4
  store i32 %t12, ptr %v233, align 4
  store i32 0, ptr @"?log_@@3HA", align 4
  %t13 = load i32, ptr %v233, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t18, %t21
  ret i32 %t22
}

$"?go@H3@@QEAAHAEAUWR@@@Z" = comdat any

define linkonce_odr dso_local void @"??BWV@@QEBA?AUD@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BWV@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = sub nsw i32 0, 1
  %t4 = load ptr, ptr %v29, align 8
  store i32 %t3, ptr %t4, align 4
  call void @"?L@@YAXH@Z"(i32 4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4B@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BWX@@QEBA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %t0)
  ret ptr %t1
}

$"??BWX@@QEBA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWC@@QEBAAEBUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BW2@@QEBAAEAUD2@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BW2@@QEBAAEAUD2@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BVW@@QEBAAEAUVB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BVW@@QEBAAEAUVB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UWR@@@@YA$$QEAUWR@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UWR@@@@YA$$QEAUWR@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UWV@@@@YA$$QEAUWV@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UWV@@@@YA$$QEAUWV@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UD@@@@YA$$QEAUD@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UWC@@@@YA$$QEAUWC@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UWC@@@@YA$$QEAUWC@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v25, align 8
  store i32 %t4, ptr %t5, align 4
  call void @"?L@@YAXH@Z"(i32 2)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BMW@@QEBAAEAUMD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BMW@@QEBAAEAUMD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BMX@@QEBA$$QEAUMD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$mv@UMD@@@@YA$$QEAUMD@@AEAU0@@Z"(ptr %t0)
  ret ptr %t1
}

$"??BMX@@QEBA$$QEAUMD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BIBW@@QEBAAEAUIBD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BIBW@@QEBAAEAUIBD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BIBX@@QEBA$$QEAUIBD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$mv@UIBD@@@@YA$$QEAUIBD@@AEAU0@@Z"(ptr %t0)
  ret ptr %t1
}

$"??BIBX@@QEBA$$QEAUIBD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UIBD@@@@YA$$QEAUIBD@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UIBD@@@@YA$$QEAUIBD@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UIBW@@@@YA$$QEAUIBW@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UIBW@@@@YA$$QEAUIBW@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BIW@@QEBAAEAUID@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BIW@@QEBAAEAUID@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BTW@@QEBAAEAUTD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BTW@@QEBAAEAUTD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4T@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v124 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  call void @"?L@@YAXH@Z"(i32 6)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4T@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UID@@@@YA$$QEAUID@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UID@@@@YA$$QEAUID@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@UMD@@@@YA$$QEAUMD@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$mv@UMD@@@@YA$$QEAUMD@@AEAU0@@Z" = comdat any

@"??_7V0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GV0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7V0@@6B@" = comdat any

@"??_7VB@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7VB@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GV0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1V0@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GV0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -16
  call void @"??1B@@QEAA@XZ"(ptr %start)
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1V0@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GVB@@UEAAPEAXI@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  call void @"global.init.12"()
  call void @"global.init.13"()
  call void @"global.init.14"()
  call void @"global.init.15"()
  call void @"global.init.16"()
  call void @"global.init.17"()
  call void @"global.init.18"()
  call void @"global.init.19"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8VB@@7B@" = comdat any

@"??_8VB@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 8], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

