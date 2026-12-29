target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?mk@@YA?AU?$vec@Uany@@@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0any@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0any@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = call ptr @"??0any@@QEAA@H@Z"(ptr %t3, i32 3)
  %t5 = getelementptr inbounds i8, ptr %m1, i64 12
  %t6 = call ptr @"??0any@@QEAA@H@Z"(ptr %t5, i32 4)
  store ptr %m1, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 4, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t8 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %ret, ptr %m2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca [8 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [12 x i8], align 4
  %v65 = alloca [2 x [4 x i8]], align 4
  %v66 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0any@@QEAA@H@Z"(ptr %m4, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m4, i64 4
  %t2 = call ptr @"??0any@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m4, i64 8
  %t4 = call ptr @"??0any@@QEAA@H@Z"(ptr %t3, i32 3)
  store ptr %m4, ptr %m3, align 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 3, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t6 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %m2, ptr %m5)
  %t7 = call ptr @"??$?0U?$vec@Uany@@@@@any@@QEAA@AEBU?$vec@Uany@@@@@Z"(ptr %m1, ptr %m2)
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %v60, ptr %m6)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  store i32 1, ptr %v61, align 4
  %t10 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %v62, i32 5)
  %t12 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %v63, i32 6)
  %t13 = call ptr @"??0W@@QEAA@XZ"(ptr %v64)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  %t14 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %v65, i32 1)
  %t15 = getelementptr inbounds i8, ptr %v65, i64 4
  %t16 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %t15, i32 2)
  call void @"?mk@@YA?AU?$vec@Uany@@@@XZ"(ptr sret([8 x i8]) align 4 %m9)
  %t17 = call ptr @"??$?0U?$vec@Uany@@@@@any@@QEAA@AEBU?$vec@Uany@@@@@Z"(ptr %m8, ptr %m9)
  store ptr %m8, ptr %m7, align 8
  %t18 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 1, ptr %t18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m7, i64 16, i1 false)
  %t19 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %v66, ptr %m10)
  %t20 = load i32, ptr %v60, align 4
  %t21 = getelementptr inbounds i8, ptr %v60, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 3, %t22
  %t24 = add nsw i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr %v61, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 5, %t26
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v62, align 4
  %t30 = mul nsw i32 7, %t29
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v63, align 4
  %t33 = mul nsw i32 11, %t32
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v64, align 4
  %t36 = mul nsw i32 13, %t35
  %t37 = add nsw i32 %t34, %t36
  %t38 = getelementptr inbounds i8, ptr %v64, i64 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 17, %t39
  %t41 = add nsw i32 %t37, %t40
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v65, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 19, %t45
  %t47 = add nsw i32 %t41, %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v65, i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = mul nsw i32 23, %t51
  %t53 = add nsw i32 %t47, %t52
  %t54 = load i32, ptr %v66, align 4
  %t55 = srem i32 %t54, 251
  %t56 = mul nsw i32 29, %t55
  %t57 = add nsw i32 %t53, %t56
  ret i32 %t57
}

define linkonce_odr dso_local ptr @"??0any@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0any@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = call i64 @"?size@?$initializer_list@Uany@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call ptr @"?begin@?$initializer_list@Uany@@@std@@QEBAPEBUany@@XZ"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$vec@Uany@@@@@any@@QEAA@AEBU?$vec@Uany@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0U?$vec@Uany@@@@@any@@QEAA@AEBU?$vec@Uany@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Nc@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Nc@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0any@@QEAA@H@Z"(ptr %m4, i32 1)
  %t3 = getelementptr inbounds i8, ptr %m4, i64 4
  %t4 = call ptr @"??0any@@QEAA@H@Z"(ptr %t3, i32 2)
  store ptr %m4, ptr %m3, align 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t6 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %m2, ptr %m5)
  %t7 = call ptr @"??$?0U?$vec@Uany@@@@@any@@QEAA@AEBU?$vec@Uany@@@@@Z"(ptr %m1, ptr %m2)
  store ptr %m1, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %t1, ptr %m6)
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %t10, i32 4)
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@Uany@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@Uany@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@Uany@@@std@@QEBAPEBUany@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@Uany@@@std@@QEBAPEBUany@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

