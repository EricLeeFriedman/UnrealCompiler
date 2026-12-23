target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  %t2 = call ptr @"??0?$B@N@@QEAA@NU?$A@H@@@Z"(ptr %v51, double 0x4000000000000000, i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t3, align 4
  %t4 = load i64, ptr %m1, align 4
  %t5 = call ptr @"??0?$D@D@@QEAA@UE1@@D@Z"(ptr %v52, i64 %t4, i8 99)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 7, ptr %m2, align 4
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = load i64, ptr %m2, align 4
  %t8 = call ptr @"??0?$D@N@@QEAA@UE1@@N@Z"(ptr %v53, i64 %t7, double 0x4000000000000000)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t9 = load i64, ptr %m3, align 4
  %t10 = call ptr @"??0?$D@M@@QEAA@UE1@@M@Z"(ptr %v54, i64 %t9, float 0x4000000000000000)
  %t11 = load i32, ptr %v51, align 4
  %t12 = load i32, ptr %v52, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v53, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v54, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0?$B@N@@QEAA@NU?$A@H@@@Z"(ptr %this, double %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca double, align 8
  %v27 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v26, align 8
  store i64 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 8, %t3
  %t5 = getelementptr inbounds i8, ptr %v27, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t4, %t7
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$B@N@@QEAA@NU?$A@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@D@@QEAA@UE1@@D@Z"(ptr %this, i64 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v46, align 4
  store i8 %a1, ptr %v47, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v46, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v46, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 1
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$D@D@@QEAA@UE1@@D@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@N@@QEAA@UE1@@N@Z"(ptr %this, i64 %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v46, align 4
  store double %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v46, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v46, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 8
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$D@N@@QEAA@UE1@@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$D@M@@QEAA@UE1@@M@Z"(ptr %this, i64 %a0, float %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v46, align 4
  store float %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v46, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = getelementptr inbounds i8, ptr %v46, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 %t6 to i64
  %t8 = add i64 %t7, 4
  %t9 = trunc i64 %t8 to i32
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$D@M@@QEAA@UE1@@M@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

