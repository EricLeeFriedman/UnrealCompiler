target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v26 = alloca [4 x i32], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 16, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 12
  store i32 4, ptr %t2, align 4
  store i32 0, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v26, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = sext i32 4 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v26, i64 %t5
  store ptr %t6, ptr %t3, align 8
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %m0, ptr sret([16 x i8]) align 8 %m1)
  %t7 = call ptr @"?end@Range@@QEBAPEBHXZ"(ptr %m0)
  store ptr %t7, ptr %m2, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m2, align 8
  %t9 = call zeroext i1 @"??9It@@QEBA_NPEBH@Z"(ptr %m1, ptr %t8)
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = call i32 @"??DIt@@QEBAHXZ"(ptr %m1)
  store i32 %t10, ptr %v28, align 4
  %t11 = load i32, ptr %v28, align 4
  %t12 = load i32, ptr %v27, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v27, align 4
  br label %L3
L3:
  call void @"??EIt@@QEAAXXZ"(ptr %m1)
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v26, i64 %t15
  store ptr %t16, ptr %m3, align 8
  %t17 = getelementptr inbounds i8, ptr %m3, i64 8
  %t18 = sext i32 2 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v26, i64 %t19
  store ptr %t20, ptr %t17, align 8
  call void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %m3, ptr sret([16 x i8]) align 8 %m4)
  %t21 = call ptr @"?end@Range@@QEBAPEBHXZ"(ptr %m3)
  store ptr %t21, ptr %m5, align 8
  br label %L5
L5:
  %t22 = load ptr, ptr %m5, align 8
  %t23 = call zeroext i1 @"??9It@@QEBA_NPEBH@Z"(ptr %m4, ptr %t22)
  br i1 %t23, label %L6, label %L8
L6:
  %t24 = call i32 @"??DIt@@QEBAHXZ"(ptr %m4)
  store i32 %t24, ptr %v29, align 4
  %t25 = load i32, ptr %v29, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = load i32, ptr %v27, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v27, align 4
  br label %L7
L7:
  call void @"??EIt@@QEAAXXZ"(ptr %m4)
  br label %L5
L8:
  %t29 = load i32, ptr %v27, align 4
  ret i32 %t29
}

define linkonce_odr dso_local void @"?begin@Range@@QEBA?AUIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %ret, align 8
  %t2 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 0, ptr %t2, align 4
  ret void
}

$"?begin@Range@@QEBA?AUIt@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Range@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@Range@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NPEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = icmp ne ptr %t1, %t2
  ret i1 %t3
}

$"??9It@@QEBA_NPEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t2, %t6
  ret i32 %t7
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??EIt@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"??EIt@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

