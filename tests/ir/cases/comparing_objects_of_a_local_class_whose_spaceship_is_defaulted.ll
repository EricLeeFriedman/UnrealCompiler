target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v82 = alloca [2 x [4 x i8]], align 4
  %v83 = alloca [2 x [4 x i8]], align 4
  %v84 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0S@?1??run@@YAHXZ@QEAA@H@Z"(ptr %v82, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v82, i64 4
  %t2 = call ptr @"??0S@?1??run@@YAHXZ@QEAA@H@Z"(ptr %t1, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v83, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0S@?1??run@@YAHXZ@QEAA@H@Z"(ptr %v83, i32 1)
  %t4 = getelementptr inbounds i8, ptr %v83, i64 4
  %t5 = call ptr @"??0S@?1??run@@YAHXZ@QEAA@H@Z"(ptr %t4, i32 3)
  store i32 0, ptr %v84, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v82, i64 %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v83, i64 %t10
  %t12 = load i32, ptr %t8, align 4
  %t13 = load i32, ptr %t11, align 4
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L3, label %L1
L3:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t15 = load i8, ptr %m0, align 1
  %t16 = icmp ne i8 %t15, 0
  br i1 %t16, label %L4, label %L5
L4:
  %t17 = load i32, ptr %v84, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v84, align 4
  br label %L5
L5:
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v82, i64 %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v83, i64 %t23
  %t25 = load i32, ptr %t21, align 4
  %t26 = load i32, ptr %t24, align 4
  %t27 = icmp eq i32 %t25, %t26
  br i1 %t27, label %L8, label %L6
L8:
  store i8 1, ptr %m1, align 1
  br label %L7
  br label %L6
L6:
  store i8 0, ptr %m1, align 1
  br label %L7
  br label %L7
L7:
  %t28 = load i8, ptr %m1, align 1
  %t29 = icmp eq i8 %t28, 0
  br i1 %t29, label %L9, label %L10
L9:
  %t30 = load i32, ptr %v84, align 4
  %t31 = add nsw i32 %t30, 2
  store i32 %t31, ptr %v84, align 4
  br label %L10
L10:
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %v82, i64 %t33
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %v83, i64 %t36
  call void @"??__MS@?1??run@@YAHXZ@QEBA@AEBU0?1??1@YAHXZ@@Z"(ptr %t34, ptr sret([1 x i8]) align 1 %m2, ptr %t37)
  %t39 = load i8, ptr %m2, align 1
  %t38 = icmp eq i8 %t39, -1
  br i1 %t38, label %L11, label %L12
L11:
  %t40 = load i32, ptr %v84, align 4
  %t41 = add nsw i32 %t40, 4
  store i32 %t41, ptr %v84, align 4
  br label %L12
L12:
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %v82, i64 %t43
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v83, i64 %t46
  call void @"??__MS@?1??run@@YAHXZ@QEBA@AEBU0?1??1@YAHXZ@@Z"(ptr %t44, ptr sret([1 x i8]) align 1 %m3, ptr %t47)
  %t49 = load i8, ptr %m3, align 1
  %t50 = add i8 %t49, 0
  %t48 = icmp ult i8 %t50, 2
  %t51 = xor i1 %t48, true
  br i1 %t51, label %L13, label %L14
L13:
  %t52 = load i32, ptr %v84, align 4
  %t53 = add nsw i32 %t52, 8
  store i32 %t53, ptr %v84, align 4
  br label %L14
L14:
  %t54 = load i32, ptr %v84, align 4
  ret i32 %t54
}

define linkonce_odr dso_local ptr @"??0S@?1??run@@YAHXZ@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v76, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@?1??run@@YAHXZ@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MS@?1??run@@YAHXZ@QEBA@AEBU0?1??1@YAHXZ@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MS@?1??run@@YAHXZ@QEBA@AEBU0?1??1@YAHXZ@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

