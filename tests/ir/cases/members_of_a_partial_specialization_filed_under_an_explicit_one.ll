target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 4, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v64, i8 0, i64 16, i1 false)
  store double 0x0000000000000000, ptr %v64, align 8
  %t0 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 9, ptr %t0, align 4
  %t1 = call i32 @"??$Add@H@?$Impl@U?$Seq@H$0A@@@M@@QEAAHH@Z"(ptr %v63, i32 3)
  %t2 = call i32 @"??$Add@H@?$Impl@U?$Seq@H$S@@@@QEAAHH@Z"(ptr %v64, i32 2)
  %t3 = add nsw i32 %t1, %t2
  call void @"?AddTag@?$Impl@U?$Seq@H$0A@@@M@@QEAA?AU?$Builder@MD@@H@Z"(ptr %v63, ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t4 = load i32, ptr %m0, align 4
  %t5 = add nsw i32 %t3, %t4
  call void @"?AddTag@?$Impl@U?$Seq@H$S@@@@QEAA?AU?$Builder@D@@H@Z"(ptr %v64, ptr sret([4 x i8]) align 4 %m1, i32 2)
  %t6 = load i32, ptr %m1, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?run2@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store i32 4, ptr %v90, align 4
  call void @"?AddMutual@?$Impl2@U?$Seq@H$0A@@@M@@QEAA?AU?$Mutual@M@@XZ"(ptr %v90, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$Add@H@?$Impl@U?$Seq@H$0A@@@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v58, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$Add@H@?$Impl@U?$Seq@H$0A@@@M@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Add@H@?$Impl@U?$Seq@H$S@@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v37, align 4
  %t4 = sub nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$Add@H@?$Impl@U?$Seq@H$S@@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"?AddTag@?$Impl@U?$Seq@H$0A@@@M@@QEAA?AU?$Builder@MD@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v53, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %ret, align 4
  ret void
}

$"?AddTag@?$Impl@U?$Seq@H$0A@@@M@@QEAA?AU?$Builder@MD@@H@Z" = comdat any

define linkonce_odr dso_local void @"?AddTag@?$Impl@U?$Seq@H$S@@@@QEAA?AU?$Builder@D@@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %ret, align 4
  ret void
}

$"?AddTag@?$Impl@U?$Seq@H$S@@@@QEAA?AU?$Builder@D@@H@Z" = comdat any

define linkonce_odr dso_local void @"?AddMutual@?$Impl2@U?$Seq@H$0A@@@M@@QEAA?AU?$Mutual@M@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v88, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v88, i64 4, i1 false)
  ret void
}

$"?AddMutual@?$Impl2@U?$Seq@H$0A@@@M@@QEAA?AU?$Mutual@M@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

