target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ran@@3HA" = internal global i32 0, align 4

define internal void @"lambda.0"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %t2, ptr %t3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [1 x i8], align 1
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  store i32 0, ptr @"?ran@@3HA", align 4
  %t0 = call ptr @"??0L2@@QEAA@XZ"(ptr %v38)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  %t2 = call ptr @"??0L2@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %v39, ptr %v38)
  %t4 = getelementptr inbounds i8, ptr %v39, i64 4
  %t5 = getelementptr inbounds i8, ptr %v38, i64 4
  %t6 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %m0, ptr %v38)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  %t9 = getelementptr inbounds i8, ptr %v38, i64 4
  %t10 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %t8, ptr %t9)
  %t11 = call i32 @"?take@@YAHUG1@@@Z"(ptr %m0)
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v39, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v40, align 4
  %t17 = call ptr @"??0L2@@QEAA@XZ"(ptr %v41)
  %t18 = getelementptr inbounds i8, ptr %v41, i64 4
  %t19 = call ptr @"??0L2@@QEAA@XZ"(ptr %t18)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m1, i64 1, i1 false)
  %t20 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %m2, ptr %v41)
  %t21 = getelementptr inbounds i8, ptr %m2, i64 4
  %t22 = getelementptr inbounds i8, ptr %v41, i64 4
  %t23 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %t21, ptr %t22)
  call void @"lambda.0"(ptr %v42, ptr sret([8 x i8]) align 4 %v44, ptr %m2)
  %t24 = call ptr @"??0L2@@QEAA@XZ"(ptr %v45)
  %t25 = call ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %v46, ptr %v45)
  %t26 = load i32, ptr %v40, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v44, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t27, %t31
  %t33 = load i32, ptr %v46, align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = load i32, ptr @"?ran@@3HA", align 4
  %t36 = srem i32 %t35, 100000
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0L2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?ran@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 7
  store i32 %t4, ptr @"?ran@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAUL2@@@L2@@QEAA@AEAU0@@Z" = comdat any

define internal i32 @"?take@@YAHUG1@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

