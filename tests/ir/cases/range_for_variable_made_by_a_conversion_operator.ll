target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fixed@@YA?BUFixed@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v60 = alloca [2 x [8 x i8]], align 4
  %v61 = alloca [2 x [8 x i8]], align 4
  %v62 = alloca i32, align 4
  %v63 = alloca [8 x i8], align 4
  %v64 = alloca [8 x i8], align 4
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0V@@QEAA@HI@Z"(ptr %v60, i32 1, i32 2)
  %t1 = getelementptr inbounds i8, ptr %v60, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0V@@QEAA@HI@Z"(ptr %t1, i32 3, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0V@@QEAA@HI@Z"(ptr %v61, i32 5, i32 6)
  %t4 = getelementptr inbounds i8, ptr %v61, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0V@@QEAA@HI@Z"(ptr %t4, i32 7, i32 8)
  store i32 0, ptr %v62, align 4
  store ptr %v60, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %v60, i64 16
  store ptr %t6, ptr %m1, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %m1, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = call ptr @"??BUse@@QEBAAEBUV@@XZ"(ptr %t10)
  %t12 = call ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %v63, ptr %t11)
  %t13 = load i32, ptr %v63, align 4
  %t14 = getelementptr inbounds i8, ptr %v63, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t13, %t15
  %t17 = load i32, ptr %v62, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v62, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v61, ptr %m2, align 8
  %t21 = getelementptr inbounds i8, ptr %v61, i64 16
  store ptr %t21, ptr %m3, align 8
  br label %L5
L5:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = load ptr, ptr %m3, align 8
  %t24 = icmp ne ptr %t22, %t23
  br i1 %t24, label %L6, label %L8
L6:
  %t25 = load ptr, ptr %m2, align 8
  call void @"??BMade@@QEBA?AUV@@XZ"(ptr %t25, ptr sret([8 x i8]) align 4 %v64)
  %t26 = load i32, ptr %v64, align 4
  %t27 = getelementptr inbounds i8, ptr %v64, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t26, %t28
  %t30 = load i32, ptr %v62, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v62, align 4
  br label %L7
L7:
  %t32 = load ptr, ptr %m2, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 8
  store ptr %t33, ptr %m2, align 8
  br label %L5
L8:
  call void @llvm.memset.p0.i64(ptr align 8 %m4, i8 0, i64 16, i1 false)
  store ptr %v60, ptr %m4, align 8
  %t34 = getelementptr inbounds i8, ptr %m4, i64 8
  %t35 = sext i32 2 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr %v60, i64 %t36
  store ptr %t37, ptr %t34, align 8
  %t38 = call ptr @"?begin@Uses@@QEBAPEBUUse@@XZ"(ptr %m4)
  store ptr %t38, ptr %m5, align 8
  %t39 = call ptr @"?end@Uses@@QEBAPEBUUse@@XZ"(ptr %m4)
  store ptr %t39, ptr %m6, align 8
  br label %L9
L9:
  %t40 = load ptr, ptr %m5, align 8
  %t41 = load ptr, ptr %m6, align 8
  %t42 = icmp ne ptr %t40, %t41
  br i1 %t42, label %L10, label %L12
L10:
  %t43 = load ptr, ptr %m5, align 8
  %t44 = call ptr @"??BUse@@QEBAAEBUV@@XZ"(ptr %t43)
  %t45 = call ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %v65, ptr %t44)
  %t46 = load i32, ptr %v65, align 4
  %t47 = load i32, ptr %v62, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v62, align 4
  br label %L11
L11:
  %t49 = load ptr, ptr %m5, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  store ptr %t50, ptr %m5, align 8
  br label %L9
L12:
  %t51 = call i32 @"?fixed@@YA?BUFixed@@XZ"()
  store i32 %t51, ptr %m7, align 4
  store ptr %m7, ptr %v66, align 8
  %t52 = load ptr, ptr %v66, align 8
  call void @"?self@Fixed@@QEBA?BU1@XZ"(ptr %t52, ptr sret([4 x i8]) align 4 %m8)
  store ptr %m8, ptr %v67, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  store i32 1, ptr %v68, align 4
  %t53 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 2, ptr %t53, align 4
  %t54 = load i32, ptr %v62, align 4
  %t55 = load ptr, ptr %v66, align 8
  %t56 = load i32, ptr %t55, align 4
  %t57 = load ptr, ptr %v67, align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t56, %t58
  %t60 = mul nsw i32 1000, %t59
  %t61 = add nsw i32 %t54, %t60
  %t62 = call i32 @"?set@?$Derived@HUBase@@@@QEAAHHH@Z"(ptr %v68, i32 3, i32 4)
  %t63 = mul nsw i32 100000, %t62
  %t64 = add nsw i32 %t61, %t63
  ret i32 %t64
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@HI@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@HI@Z" = comdat any

define linkonce_odr dso_local ptr @"??BUse@@QEBAAEBUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BUse@@QEBAAEBUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v18, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0V@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??BMade@@QEBA?AUV@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??BMade@@QEBA?AUV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Uses@@QEBAPEBUUse@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@Uses@@QEBAPEBUUse@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Uses@@QEBAPEBUUse@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@Uses@@QEBAPEBUUse@@XZ" = comdat any

define linkonce_odr dso_local void @"?self@Fixed@@QEBA?BU1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 4, i1 false)
  ret void
}

$"?self@Fixed@@QEBA?BU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?set@?$Derived@HUBase@@@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v58 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i32, ptr %v55, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t3 = load i32, ptr %v55, align 4
  store i32 %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = load i32, ptr %v56, align 4
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v58, ptr align 4 %m0, i64 8, i1 false)
  br label %L2
L2:
  %t6 = load i32, ptr %v58, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = getelementptr inbounds i8, ptr %v58, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"?set@?$Derived@HUBase@@@@QEAAHHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

