target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$byfwd@AEAUC@@U1@@@YA?A_PAEAUC@@$$QEAU0@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"??$fwd@AEAUC@@@@YAAEAUC@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %ret, i64 4
  %t4 = load ptr, ptr %v64, align 8
  %t5 = call ptr @"??$fwd@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %t4)
  %t6 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %t5)
  ret void
}

$"??$byfwd@AEAUC@@U1@@@YA?A_PAEAUC@@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUC@@@@YAAEAUC@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@AEAUC@@@@YAAEAUC@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?g@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@UC@@@@YA$$QEAUC@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@UC@@@@YA$$QEAUC@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr @"?g@@3HA", align 4
  %t6 = load ptr, ptr %v36, align 8
  store i32 0, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$bymove@UC@@U1@@@YA?A_PUC@@0@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load ptr, ptr %v64, align 8
  %t4 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t2, ptr %t3)
  call void @"??1C@@QEAA@XZ"(ptr %a0)
  call void @"??1C@@QEAA@XZ"(ptr %a1)
  ret void
}

$"??$bymove@UC@@U1@@@YA?A_PUC@@0@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?g@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i8 @"??$byfwd@$$V@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$byfwd@$$V@@YA?A_PXZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  store i32 0, ptr %v56, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v57, i32 1)
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %v58, i32 2)
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 5)
  call void @"??$byfwd@AEAUC@@U1@@@YA?A_PAEAUC@@$$QEAU0@@Z"(ptr sret([8 x i8]) align 4 %v59, ptr %v57, ptr %m0)
  call void @"??1C@@QEAA@XZ"(ptr %m0)
  %t3 = call i32 @"lambda.0"(ptr %v59)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr %v57, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v56, align 4
  %t7 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v58)
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v57)
  call void @"??$bymove@UC@@U1@@@YA?A_PUC@@0@Z"(ptr sret([8 x i8]) align 4 %v60, ptr %m2, ptr %m1)
  %t9 = load i32, ptr %v56, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = call i32 @"lambda.1"(ptr %v60)
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v57, align 4
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v56, align 4
  %t15 = load i32, ptr %v56, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = call i32 @"??$byref@UC@@U1@@@YAHAEAUC@@0@Z"(ptr %v57, ptr %v58)
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v56, align 4
  %t19 = call i8 @"??$byfwd@$$V@@YA?A_PXZ"()
  store i8 %t19, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v61, ptr align 1 %m3, i64 1, i1 false)
  %t20 = call i32 @"lambda.2"(ptr %v61)
  %t21 = load i32, ptr %v56, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v56, align 4
  %t23 = getelementptr inbounds i8, ptr %v60, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t23)
  call void @"??1C@@QEAA@XZ"(ptr %v60)
  %t24 = getelementptr inbounds i8, ptr %v59, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t24)
  call void @"??1C@@QEAA@XZ"(ptr %v59)
  call void @"??1C@@QEAA@XZ"(ptr %v58)
  call void @"??1C@@QEAA@XZ"(ptr %v57)
  %t25 = load i32, ptr %v56, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = load i32, ptr @"?g@@3HA", align 4
  %t28 = srem i32 %t27, 100000
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v64, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v63, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 0, %t7
  %t9 = load ptr, ptr %v64, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$byref@UC@@U1@@@YAHAEAUC@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v53 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v63, align 8
  store ptr %a1, ptr %v64, align 8
  %t0 = load ptr, ptr %v63, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v64, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call i32 @"lambda.3"(ptr %v53)
  ret i32 %t3
}

$"??$byref@UC@@U1@@@YAHAEAUC@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

