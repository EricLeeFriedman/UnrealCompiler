target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Kept@@3P6AHQEAUObj@@H@ZEA" = dso_local global <{ ptr }> <{ ptr @"?Add@@YAHQEAUObj@@H@Z" }>, align 8

define dso_local i32 @"?Twice@@YAHPEAUObj@@QEAX@Z"(ptr %a0, ptr %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %v21, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?Add@@YAHQEAUObj@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i8 @"?Register@@YAEHAEBQ6AHPEAUObj@@QEAX@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  store ptr %a1, ptr %v27, align 8
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t0, %t4
  %t6 = trunc i32 %t5 to i8
  ret i8 %t6
}

define dso_local i32 @"?Call@@YAHP6AHQEAUObj@@H@ZPEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = call i32 %t0(ptr %t1, i32 3)
  ret i32 %t2
}

define dso_local ptr @"?Pick@@YAP6AHPEAUObj@@QEAX@ZH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"?Twice@@YAHPEAUObj@@QEAX@Z", %L1 ], [ null, %L2 ]
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 5, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 1, ptr %v48, align 4
  store ptr @"?Twice@@YAHPEAUObj@@QEAX@Z", ptr %m0, align 8
  %t0 = call i8 @"?Register@@YAEHAEBQ6AHPEAUObj@@QEAX@Z@Z"(i32 1, ptr %m0)
  %t1 = zext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?Call@@YAHP6AHQEAUObj@@H@ZPEAU1@@Z"(ptr @"?Add@@YAHQEAUObj@@H@Z", ptr %v47)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr @"?Kept@@3P6AHQEAUObj@@H@ZEA", align 8
  %t7 = call i32 %t6(ptr %v47, i32 1)
  %t8 = add nsw i32 %t5, %t7
  %t9 = call ptr @"?Pick@@YAP6AHPEAUObj@@QEAX@ZH@Z"(i32 1)
  %t10 = call i32 %t9(ptr %v47, ptr null)
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?Through@S@@QEAAHP81@EAAHQEAH@ZH@Z"(ptr %v48, ptr @"?Get@S@@QEAAHQEAH@Z", i32 2)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?Get@S@@QEAAHQEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?Get@S@@QEAAHQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Through@S@@QEAAHP81@EAAHQEAH@ZH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call i32 %t1(ptr %t0, ptr %v44)
  ret i32 %t2
}

$"?Through@S@@QEAAHP81@EAAHQEAH@ZH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

