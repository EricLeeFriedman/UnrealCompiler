target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v42, i8 0, i64 1, i1 false)
  store i32 4, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store ptr %v42, ptr %v44, align 8
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call ptr @"?GetInput@S@@QEBAAEBUPose@@AEBUFB@@@Z"(ptr %t1, ptr %v43)
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v44, align 8
  %t6 = call ptr @"?GetOther@S@@QEBAAEBHAEBUFB@@@Z"(ptr %t5, ptr %v43)
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"?GetInput@S@@QEBAAEBUPose@@AEBUFB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v35 = alloca i64, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = ptrtoint ptr null to i64
  store i64 %t0, ptr %v35, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"?GetInput@S@@QEBAAEBUPose@@AEBUFB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetOther@S@@QEBAAEBHAEBUFB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v37 = alloca i64, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = getelementptr inbounds i8, ptr null, i64 4
  %t1 = ptrtoint ptr %t0 to i64
  store i64 %t1, ptr %v37, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  ret ptr %t3
}

$"?GetOther@S@@QEBAAEBHAEBUFB@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

