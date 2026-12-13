target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 4, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 8, i1 false)
  store ptr %v37, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  store ptr %v37, ptr %v39, align 8
  %t0 = call ptr @"?GetList@Host@@QEBAAEBUList@@XZ"(ptr %v38)
  call void @"?GetRoot@List@@QEBA?BU?$Weak@UW@@@@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  call void @"?Pin@?$Weak@UW@@@@QEGBA?AU?$Shared@UW@@@@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call ptr @"?GetList@Host@@QEBAAEBUList@@XZ"(ptr %v38)
  call void @"?GetPlain@List@@QEBA?AU?$Weak@UW@@@@XZ"(ptr %t4, ptr sret([8 x i8]) align 8 %m2)
  call void @"?Pin@?$Weak@UW@@@@QEHAA?AU?$Shared@UW@@@@XZ"(ptr %m2, ptr sret([16 x i8]) align 8 %m3)
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  call void @"?Pin@?$Weak@UW@@@@QEGBA?AU?$Shared@UW@@@@XZ"(ptr %v39, ptr sret([16 x i8]) align 8 %m4)
  %t9 = getelementptr inbounds i8, ptr %m4, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"?GetList@Host@@QEBAAEBUList@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?GetList@Host@@QEBAAEBUList@@XZ" = comdat any

define linkonce_odr dso_local void @"?GetRoot@List@@QEBA?BU?$Weak@UW@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"?GetRoot@List@@QEBA?BU?$Weak@UW@@@@XZ" = comdat any

define linkonce_odr dso_local void @"?Pin@?$Weak@UW@@@@QEGBA?AU?$Shared@UW@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

$"?Pin@?$Weak@UW@@@@QEGBA?AU?$Shared@UW@@@@XZ" = comdat any

define linkonce_odr dso_local void @"?GetPlain@List@@QEBA?AU?$Weak@UW@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  ret void
}

$"?GetPlain@List@@QEBA?AU?$Weak@UW@@@@XZ" = comdat any

define linkonce_odr dso_local void @"?Pin@?$Weak@UW@@@@QEHAA?AU?$Shared@UW@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 2, ptr %t2, align 4
  ret void
}

$"?Pin@?$Weak@UW@@@@QEHAA?AU?$Shared@UW@@@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

