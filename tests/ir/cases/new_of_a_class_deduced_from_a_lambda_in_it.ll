target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = load i32, ptr %v37, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAA@V<lambda_1>@?1??f@@YAHH@Z@@Z"(ptr %t0, i32 %t2)
  store ptr %t0, ptr %v39, align 8
  %t4 = load ptr, ptr %v39, align 8
  %t5 = call i32 @"?go@?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAAHXZ"(ptr %t4)
  store i32 %t5, ptr %v40, align 4
  %t6 = load ptr, ptr %v39, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t6, i64 4)
  br label %L2
L2:
  %t8 = load i32, ptr %v40, align 4
  ret i32 %t8
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?g@@YAHH_J@Z"(i32 %a0, i64 %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca i64, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  store i64 %a1, ptr %v42, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t1 = load i32, ptr %v41, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = load i64, ptr %v42, align 8
  store i64 %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@QEAA@V<lambda_1>@?1??g@@YAHH_J@Z@H@Z"(ptr %t0, ptr %m0, i32 7)
  store ptr %t0, ptr %v44, align 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  store i32 %t9, ptr %v45, align 4
  %t10 = load ptr, ptr %v44, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = load ptr, ptr %t10, align 8
  %t13 = getelementptr inbounds ptr, ptr %t12, i64 1
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call ptr %t14(ptr %t10, i32 1)
  br label %L2
L2:
  %t16 = load i32, ptr %v45, align 4
  ret i32 %t16
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %t0 = call ptr @"??$make@_J@@YAPEAUbase@@_J@Z"(i64 3)
  store ptr %t0, ptr %v47, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  store i32 %t5, ptr %v48, align 4
  %t6 = load ptr, ptr %v47, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %t6, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 1
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call ptr %t10(ptr %t6, i32 1)
  br label %L2
L2:
  %t12 = load i32, ptr %v48, align 4
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 3)
  %t1 = sext i32 500 to i64
  %t2 = call i32 @"?g@@YAHH_J@Z"(i32 40, i64 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"?h@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 100000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAA@V<lambda_1>@?1??f@@YAHH@Z@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v16, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAA@V<lambda_1>@?1??f@@YAHH@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"?go@?$named@V<lambda_1>@?1??f@@YAHH@Z@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@QEAA@V<lambda_1>@?1??g@@YAHH_J@Z@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7base@@6B@", ptr %t0, align 8
  store ptr @"??_7?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v29, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 24
  %t5 = load i32, ptr %v30, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@QEAA@V<lambda_1>@?1??g@@YAHH_J@Z@H@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = trunc i64 8 to i32
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$make@_J@@YAPEAUbase@@_J@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v34 = alloca i64, align 8
  store i64 %a0, ptr %v34, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = load i64, ptr %v34, align 8
  store i64 %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@QEAA@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@H@Z"(ptr %t0, i64 %t2, i32 5)
  ret ptr %t0
}

$"??$make@_J@@YAPEAUbase@@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@QEAA@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7base@@6B@", ptr %t0, align 8
  store ptr @"??_7?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %v29, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load i32, ptr %v30, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@QEAA@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@H@Z" = comdat any

@"??_7base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_Gbase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7base@@6B@" = comdat any

@"??_7?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?go@?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAHXZ", ptr @"??_G?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@6B@" = comdat any

@"??_7?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?go@?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAHXZ", ptr @"??_G?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_Gbase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_Gbase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"lambda.1"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$task@V<lambda_1>@?1??g@@YAHH_J@Z@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"lambda.2"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$task@V<lambda_1>@?1???$make@_J@@YAPEAUbase@@_J@Z@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1base@@UEAA@XZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

