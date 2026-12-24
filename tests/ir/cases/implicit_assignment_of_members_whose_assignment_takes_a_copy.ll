target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?moves@@3HA" = dso_local global i32 0, align 4

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?copied@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v47, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  %t1 = call ptr @"??0M@@QEAA@H@Z"(ptr %v48, i32 6)
  %t2 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v47)
  %t3 = call ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %v48, ptr %m0)
  %t4 = call ptr @"??0D@@QEAA@H@Z"(ptr %v49, i32 3)
  %t5 = call ptr @"??0D@@QEAA@H@Z"(ptr %v50, i32 4)
  %t6 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v49)
  %t7 = call ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %v50, ptr %m1)
  %t8 = getelementptr inbounds i8, ptr %v50, i64 4
  %t9 = getelementptr inbounds i8, ptr %v49, i64 4
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  %t11 = call ptr @"??0M@@QEAA@H@Z"(ptr %v51, i32 1)
  %t12 = getelementptr inbounds i8, ptr %v51, i64 4
  %t13 = call ptr @"??0M@@QEAA@H@Z"(ptr %t12, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  %t14 = call ptr @"??0M@@QEAA@H@Z"(ptr %v52, i32 3)
  %t15 = getelementptr inbounds i8, ptr %v52, i64 4
  %t16 = call ptr @"??0M@@QEAA@H@Z"(ptr %t15, i32 4)
  %t17 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %m2, ptr %v51)
  %t18 = call ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %v52, ptr %m2)
  %t19 = getelementptr inbounds i8, ptr %v52, i64 4
  %t20 = getelementptr inbounds i8, ptr %v51, i64 4
  %t21 = call ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t20)
  %t22 = call ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %t19, ptr %m3)
  %t23 = load i32, ptr %v47, align 4
  %t24 = load i32, ptr %v48, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v50, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v49, align 4
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t29, %t31
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %v52, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 10000
  %t38 = add nsw i32 %t32, %t37
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %v52, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 100000
  %t44 = add nsw i32 %t38, %t43
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v51, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t44, %t48
  %t50 = getelementptr inbounds i8, ptr %v52, i64 4
  call void @"??1M@@QEAA@XZ"(ptr %t50)
  call void @"??1M@@QEAA@XZ"(ptr %v52)
  %t51 = getelementptr inbounds i8, ptr %v51, i64 4
  call void @"??1M@@QEAA@XZ"(ptr %t51)
  call void @"??1M@@QEAA@XZ"(ptr %v51)
  call void @"??1M@@QEAA@XZ"(ptr %v50)
  call void @"??1M@@QEAA@XZ"(ptr %v49)
  call void @"??1M@@QEAA@XZ"(ptr %v48)
  call void @"??1M@@QEAA@XZ"(ptr %v47)
  ret i32 %t49
}

define dso_local i32 @"?moved@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v54, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  %t1 = call ptr @"??0M@@QEAA@H@Z"(ptr %v55, i32 6)
  %t2 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v54)
  %t3 = call ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %v55, ptr %m0)
  %t4 = load i32, ptr %v54, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v55, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"??1M@@QEAA@XZ"(ptr %v55)
  call void @"??1M@@QEAA@XZ"(ptr %v54)
  ret i32 %t7
}

define dso_local i32 @"?small@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 4, i1 false)
  store i32 1, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 3, ptr %v58, align 4
  %t1 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = load i32, ptr %v57, align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = call ptr @"??4V@@QEAAAEAU0@U0@@Z"(ptr %v58, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %v58, i64 4
  %t6 = getelementptr inbounds i8, ptr %v57, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr %v58, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = getelementptr inbounds i8, ptr %v58, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v60 = alloca i32, align 4
  %t0 = call i32 @"?copied@@YAHXZ"()
  store i32 %t0, ptr %v60, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = call i32 @"?moved@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v60, align 4
  %t5 = load i32, ptr %v60, align 4
  %t6 = mul nsw i32 %t5, 7
  %t7 = call i32 @"?small@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v60, align 4
  %t9 = load i32, ptr %v60, align 4
  %t10 = mul nsw i32 %t9, 31
  %t11 = load i32, ptr @"?copies@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 31
  %t14 = load i32, ptr @"?moves@@3HA", align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = mul nsw i32 %t15, 31
  %t17 = load i32, ptr @"?ended@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M@@QEAAAEAU0@U0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v23, align 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??1M@@QEAA@XZ"(ptr %a0)
  ret ptr %t4
}

$"??4M@@QEAAAEAU0@U0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0M@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v32, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v21, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load i32, ptr @"?moves@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?moves@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0M@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4V@@QEAAAEAU0@U0@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 1
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4V@@QEAAAEAU0@U0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

