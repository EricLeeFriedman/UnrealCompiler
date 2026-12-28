target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"??BFArgs@@QEGBA?AUargs_t@@XZ"(ptr %this, ptr sret([24 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v30 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 %t0, i64 24, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 24
  call void @"??BFStr@@QEGBA?AUstr_t@@XZ"(ptr %t2, ptr sret([16 x i8]) align 8 %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define dso_local void @"?assign@@YAXAEBUFStr@@AEAUstr_t@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"??BFStr@@QEGBA?AUstr_t@@XZ"(ptr %t0, ptr sret([16 x i8]) align 8 %m0)
  %t1 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [40 x i8], align 8
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 40, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v35, i64 24
  %t1 = getelementptr inbounds i8, ptr %v35, i64 16
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v35, i64 24
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 5, ptr %t3, align 4
  call void @"??BFArgs@@QEGBA?AUargs_t@@XZ"(ptr %v35, ptr sret([24 x i8]) align 8 %v36)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v35, i64 24
  call void @"?assign@@YAXAEBUFStr@@AEAUstr_t@@@Z"(ptr %t4, ptr %v37)
  %t5 = getelementptr inbounds i8, ptr %v36, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v36, i64 16
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v37, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"??BFStr@@QEGBA?AUstr_t@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 16, i1 false)
  ret void
}

$"??BFStr@@QEGBA?AUstr_t@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

