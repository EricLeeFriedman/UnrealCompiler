target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr @"?h@@3HA", align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = load i32, ptr %v79, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v82 = alloca [12 x i8], align 4
  %v83 = alloca [12 x i8], align 4
  %v84 = alloca [12 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [8 x i8], align 4
  store i32 1, ptr %v82, align 4
  %t0 = getelementptr inbounds i8, ptr %v82, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v82, i64 8
  store i32 3, ptr %t1, align 4
  store i32 1, ptr %v83, align 4
  %t2 = getelementptr inbounds i8, ptr %v83, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v83, i64 8
  store i32 4, ptr %t3, align 4
  store i32 20, ptr %v83, align 4
  %t4 = call ptr @"??4Any@@QEAAAEAU0@AEBU0@@Z"(ptr %v82, ptr %v83)
  %t5 = getelementptr inbounds i8, ptr %v82, i64 4
  %t6 = getelementptr inbounds i8, ptr %v83, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr %v82, align 4
  call void @"?add@@YAXH@Z"(i32 %t8)
  %t9 = getelementptr inbounds i8, ptr %v82, i64 8
  %t10 = load i32, ptr %t9, align 4
  call void @"?add@@YAXH@Z"(i32 %t10)
  store i32 1, ptr %v84, align 4
  %t11 = getelementptr inbounds i8, ptr %v84, i64 4
  store i32 2, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v84, i64 8
  store i32 3, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v84, i64 8
  store i32 8, ptr %t13, align 4
  %t14 = call ptr @"??4Any@@QEAAAEAU0@AEBU0@@Z"(ptr %v82, ptr %v84)
  %t15 = getelementptr inbounds i8, ptr %v82, i64 4
  %t16 = getelementptr inbounds i8, ptr %v84, i64 4
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  %t18 = getelementptr inbounds i8, ptr %v82, i64 8
  %t19 = getelementptr inbounds i8, ptr %v84, i64 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t18, align 4
  %t21 = load i32, ptr %v82, align 4
  call void @"?add@@YAXH@Z"(i32 %t21)
  %t22 = getelementptr inbounds i8, ptr %v82, i64 8
  %t23 = load i32, ptr %t22, align 4
  call void @"?add@@YAXH@Z"(i32 %t23)
  store i32 3, ptr %v85, align 4
  store i32 9, ptr %v86, align 4
  call void @"??$copy_one@USpotted@@U1@@@YAXAEAUSpotted@@AEBU0@@Z"(ptr %v85, ptr %v86)
  %t24 = load i32, ptr %v85, align 4
  call void @"?add@@YAXH@Z"(i32 %t24)
  %t25 = load i32, ptr %v85, align 4
  call void @"?add@@YAXH@Z"(i32 %t25)
  store i32 5, ptr %v87, align 4
  store i32 5, ptr %v88, align 4
  store i32 6, ptr %v88, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v87, ptr align 4 %v88, i64 4, i1 false)
  %t26 = load i32, ptr %v87, align 4
  call void @"?add@@YAXH@Z"(i32 %t26)
  store i32 5, ptr %v89, align 4
  %t27 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 1, ptr %t27, align 4
  store i32 9, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v87, ptr align 4 %v89, i64 4, i1 false)
  %t28 = load i32, ptr %v87, align 4
  call void @"?add@@YAXH@Z"(i32 %t28)
  %t29 = call ptr @"??0Numbers@@QEAA@H@Z"(ptr %m0, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v87, ptr align 4 %m0, i64 4, i1 false)
  %t30 = load i32, ptr %v87, align 4
  call void @"?add@@YAXH@Z"(i32 %t30)
  %t31 = load i8, ptr %m1, align 1
  %t32 = call ptr @"??4Numbers@@QEAAAEAU0@UPlain@@@Z"(ptr %v87, i8 %t31)
  %t33 = load i32, ptr %v87, align 4
  call void @"?add@@YAXH@Z"(i32 %t33)
  %t34 = call ptr @"??$?4H@Numbers@@QEAAAEAU0@PEAH@Z"(ptr %v87, ptr @"?h@@3HA")
  %t35 = load i32, ptr %v87, align 4
  call void @"?add@@YAXH@Z"(i32 %t35)
  %t36 = load i32, ptr @"?h@@3HA", align 4
  %t37 = and i32 %t36, 2147483647
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??4Any@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Any@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$copy_one@USpotted@@U1@@@YAXAEAUSpotted@@AEBU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %v59, align 8
  ret void
}

$"??$copy_one@USpotted@@U1@@@YAXAEAUSpotted@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Numbers@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v67, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Numbers@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Numbers@@QEAAAEAU0@UPlain@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v69, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 70, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??4Numbers@@QEAAAEAU0@UPlain@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4H@Numbers@@QEAAAEAU0@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 80, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4H@Numbers@@QEAAAEAU0@PEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

