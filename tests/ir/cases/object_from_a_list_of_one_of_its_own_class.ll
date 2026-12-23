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
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v60 = alloca [8 x i8], align 4
  %v61 = alloca [8 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [12 x i8], align 4
  %v65 = alloca [2 x [4 x i8]], align 4
  %v66 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0any@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0any@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = call ptr @"??0any@@QEAA@H@Z"(ptr %t3, i32 3)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %v60, ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  store i32 1, ptr %v61, align 4
  %t7 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %v62, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 6, ptr %v63, align 4
  %t9 = call ptr @"??0W@@QEAA@XZ"(ptr %v64)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 4, i1 false)
  store i32 1, ptr %v65, align 4
  %t10 = getelementptr inbounds i8, ptr %v65, i64 4
  %t11 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %t10, i32 2)
  call void @"?mk@@YA?AU?$vec@Uany@@@@XZ"(ptr sret([8 x i8]) align 4 %v66)
  %t12 = load i32, ptr %v60, align 4
  %t13 = getelementptr inbounds i8, ptr %v60, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 3, %t14
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v61, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 5, %t18
  %t20 = add nsw i32 %t16, %t19
  %t21 = load i32, ptr %v62, align 4
  %t22 = mul nsw i32 7, %t21
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr %v63, align 4
  %t25 = mul nsw i32 11, %t24
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v64, align 4
  %t28 = mul nsw i32 13, %t27
  %t29 = add nsw i32 %t26, %t28
  %t30 = getelementptr inbounds i8, ptr %v64, i64 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 17, %t31
  %t33 = add nsw i32 %t29, %t32
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %v65, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = mul nsw i32 19, %t37
  %t39 = add nsw i32 %t33, %t38
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %v65, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 23, %t43
  %t45 = add nsw i32 %t39, %t44
  %t46 = load i32, ptr %v66, align 4
  %t47 = srem i32 %t46, 251
  %t48 = mul nsw i32 29, %t47
  %t49 = add nsw i32 %t45, %t48
  ret i32 %t49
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
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0any@@QEAA@H@Z"(ptr %m1, i32 1)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = call ptr @"??0any@@QEAA@H@Z"(ptr %t3, i32 2)
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0?$vec@Uany@@@@QEAA@U?$initializer_list@Uany@@@std@@@Z"(ptr %t1, ptr %m2)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  %t8 = call ptr @"??0Nc@@QEAA@H@Z"(ptr %t7, i32 4)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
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

