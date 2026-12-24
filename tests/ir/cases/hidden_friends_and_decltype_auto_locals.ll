target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?touch@objects@lib@@3Ucallable@2@B" = comdat any

@"?touch@objects@lib@@3Ucallable@2@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v63 = alloca i32, align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [3 x i32], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$?RH@callable@lib@@QEBAHH@Z"(ptr @"?touch@objects@lib@@3Ucallable@2@B", i32 0)
  store i32 %t0, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 3, ptr %v64, align 4
  %t1 = call i32 @"?touch@lib@@YAHAEBUit@?$view@H@1@@Z"(ptr %v64)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v63, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v63, align 4
  %t5 = load i32, ptr %v63, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %v63, align 4
  %t7 = load i32, ptr %v63, align 4
  %t8 = add nsw i32 %t7, 200
  store i32 %t8, ptr %v63, align 4
  %t9 = icmp eq ptr @"?nothing@@3QEAUincomplete@@EA", @"?nothing@@3QEAUincomplete@@EA"
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000
  %t12 = load i32, ptr %v63, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 12, i1 false)
  store i32 1, ptr %v65, align 4
  %t14 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 3, ptr %t15, align 4
  store ptr %v65, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %v65, i64 12
  store ptr %t16, ptr %m1, align 8
  br label %L1
L1:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = load ptr, ptr %m1, align 8
  %t19 = icmp ne ptr %t17, %t18
  br i1 %t19, label %L2, label %L4
L2:
  %t20 = load ptr, ptr %m0, align 8
  store ptr %t20, ptr %v66, align 8
  %t21 = load ptr, ptr %v66, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = load i32, ptr %v63, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v63, align 4
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 4, i1 false)
  store i32 4, ptr %v67, align 4
  call void @"?bumped@counter@@QEAA@XZ"(ptr %v67, ptr sret([4 x i8]) align 4 %m2)
  %t28 = load i32, ptr %m2, align 4
  %t29 = mul nsw i32 %t28, 100000
  %t30 = load i32, ptr %v63, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v63, align 4
  %t32 = load i32, ptr %v63, align 4
  %t33 = add nsw i32 %t32, 1000000
  store i32 %t33, ptr %v63, align 4
  %t34 = load i32, ptr %v63, align 4
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"??$?RH@callable@lib@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  ret i32 7
}

$"??$?RH@callable@lib@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?touch@lib@@YAHAEBUit@?$view@H@1@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?touch@lib@@YAHAEBUit@?$view@H@1@@Z" = comdat any

define linkonce_odr dso_local void @"?bumped@counter@@QEAA@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %v57, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v57, align 4
  ret void
}

$"?bumped@counter@@QEAA@XZ" = comdat any

@"?nothing@@3QEAUincomplete@@EA" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

