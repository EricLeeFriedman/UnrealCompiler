target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  store ptr %t0, ptr %v60, align 8
  %t1 = load ptr, ptr %v60, align 8
  %t2 = call zeroext i1 @"?InEdit@W@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 0
}

define dso_local void @"?Reg@@YAXAEAUInit@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call ptr @"??$?0V<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Attr@@QEAA@$$QEAV<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Z"(ptr %m0, ptr %m1)
  call void @"?Add@Init@@QEAAXH$$QEAUAttr@@@Z"(ptr %t0, i32 3, ptr %m0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 0, ptr %v62, align 4
  call void @"?Reg@@YAXAEAUInit@@@Z"(ptr %v62)
  %t0 = load i32, ptr %v62, align 4
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"?InEdit@W@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"?InEdit@W@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Attr@@QEAA@$$QEAV<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v36, align 8
  store ptr @"lambda.0.invoke", ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Attr@@QEAA@$$QEAV<lambda_1>@?0??Reg@@YAXAEAUInit@@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"?Add@Init@@QEAAXH$$QEAUAttr@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v52 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  store ptr %a1, ptr %v50, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 1, ptr %v52, align 4
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(ptr %v52)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?Add@Init@@QEAAXH$$QEAUAttr@@@Z" = comdat any

define internal i32 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, ptr %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

