target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?back@@YA?AUWritten@@U1@@Z"(ptr sret([8 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = call ptr @"??0L@@QEAA@AEAU0@@Z"(ptr %t2, ptr %t3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  %v57 = alloca [12 x i8], align 4
  %v58 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v52)
  %t1 = getelementptr inbounds i8, ptr %v52, i64 4
  %t2 = call ptr @"??0L@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %v53, ptr %v52)
  %t4 = getelementptr inbounds i8, ptr %v53, i64 4
  %t5 = getelementptr inbounds i8, ptr %v52, i64 4
  %t6 = call ptr @"??0L@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t7 = call ptr @"??0A@@QEAA@XZ"(ptr %m0)
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  %t9 = call ptr @"??0L@@QEAA@XZ"(ptr %t8)
  call void @"?back@@YA?AUWritten@@U1@@Z"(ptr sret([8 x i8]) align 4 %v54, ptr %m0)
  %t10 = call ptr @"??0A@@QEAA@XZ"(ptr %v55)
  %t11 = getelementptr inbounds i8, ptr %v55, i64 4
  %t12 = call ptr @"??0L@@QEAA@XZ"(ptr %t11)
  %t13 = call ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %v56, ptr %v55)
  %t14 = getelementptr inbounds i8, ptr %v56, i64 4
  %t15 = getelementptr inbounds i8, ptr %v55, i64 4
  %t16 = call ptr @"??0L@@QEAA@AEAU0@@Z"(ptr %t14, ptr %t15)
  %t17 = call ptr @"??0L@@QEAA@XZ"(ptr %v57)
  %t18 = getelementptr inbounds i8, ptr %v57, i64 4
  %t19 = call ptr @"??0A@@QEAA@XZ"(ptr %t18)
  %t20 = getelementptr inbounds i8, ptr %t18, i64 4
  %t21 = call ptr @"??0A@@QEAA@XZ"(ptr %t20)
  %t22 = call ptr @"??0L@@QEAA@AEAU0@@Z"(ptr %v58, ptr %v57)
  %t23 = getelementptr inbounds i8, ptr %v58, i64 4
  %t24 = getelementptr inbounds i8, ptr %v57, i64 4
  %t25 = call ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %t23, ptr %t24)
  %t26 = getelementptr inbounds i8, ptr %t23, i64 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 4
  %t28 = call ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %t26, ptr %t27)
  %t29 = load i32, ptr %v53, align 4
  %t30 = load i32, ptr %v54, align 4
  %t31 = mul nsw i32 10, %t30
  %t32 = add nsw i32 %t29, %t31
  %t33 = load i32, ptr %v56, align 4
  %t34 = mul nsw i32 100, %t33
  %t35 = add nsw i32 %t32, %t34
  %t36 = getelementptr inbounds i8, ptr %v58, i64 4
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 1000, %t40
  %t42 = add nsw i32 %t35, %t41
  %t43 = zext i1 true to i32
  %t44 = mul nsw i32 100000, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 200000, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 400000, %t49
  %t51 = add nsw i32 %t48, %t50
  %t52 = zext i1 true to i32
  %t53 = mul nsw i32 800000, %t52
  %t54 = add nsw i32 %t51, %t53
  %t55 = zext i1 false to i32
  %t56 = mul nsw i32 1600000, %t55
  %t57 = add nsw i32 %t54, %t56
  ret i32 %t57
}

define linkonce_odr dso_local ptr @"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUA@@@A@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

