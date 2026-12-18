target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?which@@YAHAEAU?$Ptr@UTex@@@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 1
}

define dso_local i32 @"?which@@YAHAEBU?$Ptr@UTex@@@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 5, ptr %v43, align 4
  store i32 0, ptr %v44, align 4
  %t0 = call i32 @"?go@RHI@@QEAAHPEAUTex@@@Z"(ptr %v44, ptr %v43)
  ret i32 %t0
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v36, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?which@@YAHAEAU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %v36, align 8
  call void @"??$Defer@UTex@@@RHI@@QEAAXAEAU?$Ptr@UTex@@@@@Z"(ptr %t6, ptr %t7)
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v37, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t3, ptr %t4, align 8
  call void @"lambda.4"(ptr %m0)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?which@@YAHAEBU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.6"(ptr %m0)
  ret void
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?which@@YAHAEBU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t7, i64 8, i1 false)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  %t9 = load ptr, ptr %v37, align 8
  store ptr %t9, ptr %t8, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t10, ptr %t11, align 8
  call void @"??$Run@V<lambda_1>@?0???R1?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R1?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %t6, ptr %m0)
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t13, i64 8, i1 false)
  %t14 = getelementptr inbounds i8, ptr %m1, i64 8
  %t15 = load ptr, ptr %v37, align 8
  store ptr %t15, ptr %t14, align 8
  call void @"??$Run@V<lambda_2>@?0???R<lambda_1>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_2>@?0???R<lambda_1>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %t12, ptr %m1)
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call i32 @"?which@@YAHAEBU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10000
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v37, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.7"(ptr %m0)
  ret void
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"?which@@YAHAEAU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000000
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v41 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v41, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.9"(ptr %m0)
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"?which@@YAHAEBU?$Ptr@UTex@@@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100000
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %v41, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t7, i64 8, i1 false)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  %t9 = load ptr, ptr %v37, align 8
  store ptr %t9, ptr %t8, align 8
  call void @"??$Run@V<lambda_1>@?0???R<lambda_3>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R<lambda_3>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %t6, ptr %m0)
  ret void
}

define linkonce_odr dso_local i32 @"?go@RHI@@QEAAHPEAUTex@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca [24 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v34, align 8
  store ptr %t0, ptr %v36, align 8
  store i32 0, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v36, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v37, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m0, i64 24, i1 false)
  call void @"lambda.0"(ptr %v38)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v36, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v37, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %m1, i64 16, i1 false)
  call void @"lambda.1"(ptr %v39)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v36, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v37, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr %t6, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 %m2, i64 24, i1 false)
  call void @"lambda.2"(ptr %v40)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v37, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

$"?go@RHI@@QEAAHPEAUTex@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Defer@UTex@@@RHI@@QEAAXAEAU?$Ptr@UTex@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %v27, align 8
  store ptr null, ptr %t10, align 8
  ret void
}

$"??$Defer@UTex@@@RHI@@QEAAXAEAU?$Ptr@UTex@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Run@V<lambda_1>@?0???R1?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R1?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"lambda.3"(ptr %t0)
  ret void
}

$"??$Run@V<lambda_1>@?0???R1?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R1?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Run@V<lambda_2>@?0???R<lambda_1>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_2>@?0???R<lambda_1>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"lambda.5"(ptr %t0)
  ret void
}

$"??$Run@V<lambda_2>@?0???R<lambda_1>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_2>@?0???R<lambda_1>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Run@V<lambda_1>@?0???R<lambda_3>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R<lambda_3>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"lambda.8"(ptr %t0)
  ret void
}

$"??$Run@V<lambda_1>@?0???R<lambda_3>@?0??go@RHI@@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@RHI@@QEAAX$$QEAV<lambda_1>@?0???R<lambda_3>@?0??go@0@QEAAHPEAUTex@@@Z@QEBA?A?<auto>@@XZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

