target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read@@YAHU?$Shared@UOuter@@@@@Z"(i64 %a0) {
L0:
  %v55 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v55, align 8
  %t0 = call ptr @"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %v55)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?call@@YAHU?$Shared@UOuter@@@@@Z"(i64 %a0) {
L0:
  %v57 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v57, align 8
  %t0 = call ptr @"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %v57)
  %t1 = call ptr @"?inner@Outer@@QEBAAEBUInner@@XZ"(ptr %t0)
  %t2 = call i32 @"?twice@Inner@@QEBAHXZ"(ptr %t1)
  ret i32 %t2
}

define dso_local ptr @"?address@@YAPEBUInner@@U?$Shared@UOuter@@@@@Z"(i64 %a0) {
L0:
  %v59 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v59, align 8
  %t0 = call ptr @"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %v59)
  %t1 = call ptr @"?inner@Outer@@QEBAAEBUInner@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v62 = alloca [8 x i8], align 4
  %v63 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  store i32 3, ptr %v62, align 4
  %t0 = getelementptr inbounds i8, ptr %v62, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 7, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 8, i1 false)
  store ptr %v62, ptr %v63, align 8
  %t1 = call ptr @"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %v63)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v63, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 8
  %t5 = call i32 @"?read@@YAHU?$Shared@UOuter@@@@@Z"(i64 %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v63, i64 8, i1 false)
  %t6 = load i64, ptr %m1, align 8
  %t7 = call i32 @"?call@@YAHU?$Shared@UOuter@@@@@Z"(i64 %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v63, i64 8, i1 false)
  %t10 = load i64, ptr %m2, align 8
  %t11 = call ptr @"?address@@YAPEBUInner@@U?$Shared@UOuter@@@@@Z"(i64 %t10)
  %t12 = getelementptr inbounds i8, ptr %v62, i64 4
  %t13 = icmp eq ptr %t11, %t12
  br i1 %t13, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t14 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?get@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %t0)
  ret ptr %t1
}

$"??$?CUOuter@@$0A@@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?inner@Outer@@QEBAAEBUInner@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"?inner@Outer@@QEBAAEBUInner@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@Inner@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@Inner@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?get@?$Shared@UOuter@@@@QEBAPEAUOuter@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

