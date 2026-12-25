target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?s@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@kept@@3AEBHEB", i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr @"?$RT1@kept@@3AEBHEB", i32 5)
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@kept@@3AEBHEB", i64 4
  store i32 6, ptr %t2, align 4
  %t3 = call i32 @atexit(ptr @"static.end.0")
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@kept@@3AEBHEB", i64 4
  store ptr %t4, ptr @"?kept@@3AEBHEB", align 8
  ret void
}

@"?kept@@3AEBHEB" = internal global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  store i32 0, ptr %v36, align 4
  store i32 0, ptr @"?log@@3HA", align 4
  %t0 = call i32 @"?s@@YAHXZ"()
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %v37, i32 1)
  %t2 = load i32, ptr %v36, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr @"?log@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v37, align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v36, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v37)
  store i32 0, ptr @"?log@@3HA", align 4
  %t8 = call i32 @"?s@@YAHXZ"()
  %t9 = call ptr @"??0T@@QEAA@H@Z"(ptr %v38, i32 2)
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %v39, i32 3)
  %t10 = load i32, ptr %v36, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = load i32, ptr @"?log@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v38, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v39, align 4
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v36, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v39)
  call void @"??1T@@QEAA@XZ"(ptr %v38)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  call void @"??QOther@@QEBA?AU0@AEBU0@@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %m2, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %m2, i64 4, i1 false)
  %t18 = load i32, ptr %v36, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = load i32, ptr %v40, align 4
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v36, align 4
  %t22 = call i32 @"?s@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  %t23 = call ptr @"??0T@@QEAA@H@Z"(ptr %m3, i32 4)
  %t24 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 5, ptr %t24, align 4
  store ptr %m3, ptr %v41, align 8
  %t25 = load i32, ptr %v36, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = load ptr, ptr %v41, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v36, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m3)
  %t30 = load i32, ptr %v36, align 4
  %t31 = mul nsw i32 %t30, 10
  %t32 = load ptr, ptr @"?kept@@3AEBHEB", align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  ret i32 %t34
}

define internal void @"static.end.0"() {
L0:
  call void @"??1T@@QEAA@XZ"(ptr @"?$RT1@kept@@3AEBHEB")
  ret void
}

define internal i32 @"?s@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr @"?log@@3HA", align 4
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?log@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define internal void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = call i32 @"?s@@YAHXZ"()
  %t1 = load i32, ptr %v28, align 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

define linkonce_odr dso_local void @"??QOther@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v14, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %ret, align 4
  ret void
}

$"??QOther@@QEBA?AU0@AEBU0@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

@"?$RT1@kept@@3AEBHEB" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

