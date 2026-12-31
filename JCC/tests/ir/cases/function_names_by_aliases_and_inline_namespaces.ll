target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"strcmp"(ptr @.str.0, ptr @.str.0)
  %t1 = icmp eq i32 %t0, 0
  ret i1 %t1
}

define dso_local i32 @"?g@I@N@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call zeroext i1 @"lambda.0"(ptr %v25)
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?f@A@@QEAAHHPEAHQEAH@Z"(ptr %m0, i32 1, ptr null, ptr %v27)
  %t1 = call i32 @"?g@I@N@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?f@A@@QEAAHHPEAHQEAH@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  store ptr %a2, ptr %v20, align 8
  %t0 = call i32 @"strcmp"(ptr @.str.1, ptr @.str.1)
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?f@A@@QEAAHHPEAHQEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [38 x i8] c"N::g()::(anonymous class)::operator()\00", align 1

@.str.1 = private unnamed_addr constant [34 x i8] c"Int A::f(const Int, Int *, int *)\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"strcmp"(ptr, ptr)

