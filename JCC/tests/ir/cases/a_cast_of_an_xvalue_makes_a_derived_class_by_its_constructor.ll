target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v38, i32 1)
  %t1 = call ptr @"??0M@@QEAA@H@Z"(ptr %v39, i32 2)
  %t2 = call ptr @"??0X@@QEAA@H@Z"(ptr %v40, i32 3)
  %t3 = getelementptr inbounds i8, ptr %v38, i64 4
  store ptr %t3, ptr %v41, align 8
  store ptr %v39, ptr %v42, align 8
  store ptr %v40, ptr %v43, align 8
  %t4 = load ptr, ptr %v41, align 8
  %t5 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t4)
  %t6 = call ptr @"??0D@@QEAA@AEBUB@@@Z"(ptr %m0, ptr %t5)
  %t7 = load i32, ptr %m0, align 4
  store i32 %t7, ptr %v44, align 4
  %t8 = load i32, ptr %v44, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = load ptr, ptr %v41, align 8
  %t11 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t10)
  %t12 = call ptr @"??0D@@QEAA@AEBUB@@@Z"(ptr %m1, ptr %t11)
  %t13 = load i32, ptr %m1, align 4
  %t14 = add nsw i32 %t9, %t13
  store i32 %t14, ptr %v44, align 4
  %t15 = load i32, ptr %v44, align 4
  %t16 = mul nsw i32 %t15, 3
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  %t17 = call ptr @"??0D@@QEAA@AEBUB@@@Z"(ptr %m2, ptr %m3)
  %t18 = load i32, ptr %m2, align 4
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v44, align 4
  %t20 = load i32, ptr %v44, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = load ptr, ptr %v42, align 8
  %t23 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t22)
  %t24 = call ptr @"??0M@@QEAA@$$QEAUB@@@Z"(ptr %m4, ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %m4, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t21, %t26
  store i32 %t27, ptr %v44, align 4
  %t28 = load i32, ptr %v44, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = load ptr, ptr %v41, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 -4
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t29, %t32
  %t34 = load ptr, ptr %v42, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 -0
  %t36 = getelementptr inbounds i8, ptr %t35, i64 4
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t33, %t37
  store i32 %t38, ptr %v44, align 4
  %t39 = load i32, ptr %v44, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = load ptr, ptr %v41, align 8
  %t42 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t41)
  %t43 = getelementptr inbounds i8, ptr %t42, i64 -4
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t40, %t44
  %t46 = load ptr, ptr %v41, align 8
  %t47 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t46)
  %t48 = getelementptr inbounds i8, ptr %t47, i64 -4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t45, %t49
  store i32 %t50, ptr %v44, align 4
  %t51 = load ptr, ptr %v41, align 8
  %t52 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t51)
  %t53 = call ptr @"??0D@@QEAA@AEBUB@@@Z"(ptr %m5, ptr %t52)
  store ptr %m5, ptr %v45, align 8
  %t54 = load i32, ptr %v44, align 4
  %t55 = mul nsw i32 %t54, 3
  %t56 = load ptr, ptr %v45, align 8
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t55, %t57
  %t59 = load ptr, ptr %v45, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 4
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t58, %t61
  store i32 %t62, ptr %v44, align 4
  %t63 = load i32, ptr %v44, align 4
  %t64 = mul nsw i32 %t63, 3
  %t65 = load ptr, ptr %v43, align 8
  %t66 = call ptr @"?moved@@YA$$QEAUB@@AEAU1@@Z"(ptr %t65)
  %t67 = load ptr, ptr %v43, align 8
  %t68 = icmp eq ptr %t66, %t67
  %t69 = zext i1 %t68 to i32
  %t70 = add nsw i32 %t64, %t69
  store i32 %t70, ptr %v44, align 4
  %t71 = load i32, ptr %v44, align 4
  ret i32 %t71
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v19, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v19, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v25, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v25, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v31, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v31, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0X@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 77, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@AEBUB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@$$QEAUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 99, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M@@QEAA@$$QEAUB@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

