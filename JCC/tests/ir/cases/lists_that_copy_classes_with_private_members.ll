target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHVPV@@@Z"(i64 %a0) {
L0:
  %v24 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v24, align 4
  ret i32 1
}

define dso_local i32 @"?f@@YAHJ@Z"(i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  ret i32 2
}

define dso_local i32 @"?g@@YAHVPV@@@Z"(i64 %a0) {
L0:
  %v33 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v33, align 4
  ret i32 3
}

define dso_local i32 @"?g@@YAHUK@@@Z"(i32 %a0) {
L0:
  %v35 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [12 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [2 x [8 x i8]], align 4
  %v55 = alloca i32, align 4
  store i32 7, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 1, ptr %t0, align 4
  call void @"??BSrc@@QEBA?AVPV@@XZ"(ptr %v47, ptr sret([8 x i8]) align 4 %v48)
  call void @"??BSrc@@QEBA?AVPV@@XZ"(ptr %v47, ptr sret([8 x i8]) align 4 %v49)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v50, ptr align 4 %v48, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %v49, i64 8, i1 false)
  store i32 7, ptr %v52, align 4
  %t1 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v52, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 16, i1 false)
  call void @"??BSrc@@QEBA?AVPV@@XZ"(ptr %v47, ptr sret([8 x i8]) align 4 %v54)
  %t3 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 7, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v48, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v49, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v50, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  %t13 = getelementptr inbounds i8, ptr %v51, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v53, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %v54, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 200
  %t26 = add nsw i32 %t19, %t25
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %v54, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 3000
  %t33 = add nsw i32 %t26, %t32
  store i32 %t33, ptr %v55, align 4
  %t34 = load i32, ptr %v55, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = call i32 @"?f@@YAHJ@Z"(i32 1)
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t35, %t37
  %t39 = call ptr @"??0K@@QEAA@H@Z"(ptr %m0, i32 1)
  %t40 = load i32, ptr %m0, align 4
  %t41 = call i32 @"?g@@YAHUK@@@Z"(i32 %t40)
  %t42 = mul nsw i32 %t41, 10
  %t43 = add nsw i32 %t38, %t42
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t44 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m1, i32 6)
  %t45 = call i32 @"?get@Holder@@QEBAHXZ"(ptr %m1)
  %t46 = add nsw i32 %t43, %t45
  %t47 = call i32 @"?A@PV@@QEBAHXZ"(ptr %v48)
  %t48 = add nsw i32 %t46, %t47
  ret i32 %t48
}

define linkonce_odr dso_local void @"??BSrc@@QEBA?AVPV@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v20, align 4
  %t0 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 5, ptr %t1, align 4
  ret void
}

$"??BSrc@@QEBA?AVPV@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v39, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Holder@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Holder@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?A@PV@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?A@PV@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

