target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @"?make@@YA?AUV@@_N@Z"(ptr sret([16 x i8]) align 8 @"?x@@3UV@@B", i1 zeroext true)
  ret void
}

@"?x@@3UV@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @"?make@@YA?AUV@@_N@Z"(ptr sret([16 x i8]) align 8 @"?y@@3UV@@B", i1 zeroext false)
  ret void
}

@"?y@@3UV@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local void @"?unset@@YAXAEAUContext@@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret void
}

define dso_local i32 @"?six@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [4 x i8], align 4
  %t0 = load ptr, ptr @"?x@@3UV@@B", align 8
  %t1 = call i32 %t0(i32 2)
  %t2 = icmp ne i32 %t1, 6
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = getelementptr inbounds i8, ptr @"?x@@3UV@@B", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 2)
  %t6 = icmp ne i32 %t5, 2
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = load ptr, ptr @"?y@@3UV@@B", align 8
  %t9 = call i32 %t8(i32 4)
  %t10 = icmp ne i32 %t9, 4
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t12 = call ptr @"??0?$Checked@HDF@@QEAA@H@Z"(ptr %v69, i32 3)
  %t13 = load i32, ptr %v69, align 4
  ret i32 %t13
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local void @"?make@@YA?AUV@@_N@Z"(ptr sret([16 x i8]) align 8 %ret, i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca i8, align 1
  %v62 = alloca [16 x i8], align 8
  %v64 = getelementptr inbounds i8, ptr %ret, i64 0
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 16, i1 false)
  store ptr @"lambda.0.invoke", ptr %v62, align 8
  %t1 = getelementptr inbounds i8, ptr %v62, i64 8
  %t2 = load ptr, ptr %v62, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 %v62, i64 16, i1 false)
  %t3 = load i8, ptr %v60, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  store ptr @"lambda.1.invoke", ptr %v64, align 8
  br label %L2
L2:
  ret void
}

$"?make@@YA?AUV@@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Checked@HDF@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  store ptr @"?handles@?$Checked@HDF@@2QBUHandle@@B", ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr @"?handles@?$Checked@HDF@@2QBUHandle@@B", i64 24
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  %t7 = load i32, ptr %v37, align 4
  store i32 %t7, ptr %v40, align 4
  %t8 = load ptr, ptr %v39, align 8
  call void @"?parse@Handle@@QEBAXAEAUContext@@@Z"(ptr %t8, ptr %v40)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr %v40, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load ptr, ptr %this.addr, align 8
  store i32 %t13, ptr %t14, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0?$Checked@HDF@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?to@Context@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?to@Context@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?parse@Handle@@QEBAXAEAUContext@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v26, align 8
  call void %t1(ptr %t2)
  ret void
}

$"?parse@Handle@@QEBAXAEAUContext@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal void @"lambda.2.invoke"(ptr %a0) {
L0:
  call void @"lambda.2"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.3.invoke"(ptr %a0) {
L0:
  call void @"lambda.3"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.4.invoke"(ptr %a0) {
L0:
  call void @"lambda.4"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = trunc i64 4 to i32
  call void @"?to@Context@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = trunc i64 1 to i32
  call void @"?to@Context@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = trunc i64 2 to i32
  call void @"?to@Context@@QEAAXH@Z"(ptr %t0, i32 %t1)
  ret void
}

$"?handles@?$Checked@HDF@@2QBUHandle@@B" = comdat any

@"?handles@?$Checked@HDF@@2QBUHandle@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr }> <{ ptr @"lambda.2.invoke", ptr @"lambda.3.invoke", ptr @"lambda.4.invoke" }>, comdat, align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

