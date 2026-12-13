target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?g@@3HA", align 4
  %t4 = load i32, ptr %v12, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t4 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t4, ptr %m1, align 4
  %t5 = call i32 @"??$h@HH@@YAHHH@Z"(i32 4, i32 5)
  store i32 %t5, ptr %v33, align 4
  %t6 = call ptr @"??0F@@QEAA@XZ"(ptr %v34)
  %t7 = load i32, ptr @"?g@@3HA", align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v33, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  call void @"??$included@HH@F@@QEBA?AU0@HH@Z"(ptr %v34, ptr sret([4 x i8]) align 4 %m2, i32 1, i32 4)
  %t12 = load i32, ptr %m2, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$h@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 %t1)
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v37, align 4
  %t5 = call i32 @"?f@@YAHH@Z"(i32 %t4)
  store i32 %t5, ptr %t3, align 4
  %t6 = trunc i64 2 to i32
  ret i32 %t6
}

$"??$h@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$included@HH@F@@QEBA?AU0@HH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v24, ptr align 4 %t0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = call ptr @"?include@F@@QEAAAEAU1@H@Z"(ptr %v24, i32 %t2)
  store i32 0, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load i32, ptr %v37, align 4
  %t6 = call ptr @"?include@F@@QEAAAEAU1@H@Z"(ptr %v24, i32 %t5)
  store i32 0, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v24, i64 4, i1 false)
  ret void
}

$"??$included@HH@F@@QEBA?AU0@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"?include@F@@QEAAAEAU1@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = or i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?include@F@@QEAAAEAU1@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

