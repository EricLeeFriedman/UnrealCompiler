target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v35 = alloca [3 x [4 x i8]], align 4
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v35, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  store ptr %v35, ptr %v36, align 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 3, ptr %t2, align 4
  store i32 0, ptr %v37, align 4
  call void @"?begin@View@@QEBA?AUDIt@@XZ"(ptr %v36, ptr sret([16 x i8]) align 8 %m0)
  call void @"?end@View@@QEBA?AUDIt@@XZ"(ptr %v36, ptr sret([16 x i8]) align 8 %m1)
  br label %L1
L1:
  %t3 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %m0)
  %t4 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %m1)
  %t5 = xor i1 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??DDIt@@QEBAAEAUH@@XZ"(ptr %m0)
  store ptr %t6, ptr %v38, align 8
  %t7 = load ptr, ptr %v38, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v37, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v37, align 4
  %t11 = load ptr, ptr %v38, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 2
  store i32 %t13, ptr %t11, align 4
  br label %L3
L3:
  %t14 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m0)
  br label %L1
L4:
  call void @"?begin@View@@QEBA?AUDIt@@XZ"(ptr %v36, ptr sret([16 x i8]) align 8 %m2)
  call void @"?end@View@@QEBA?AUDIt@@XZ"(ptr %v36, ptr sret([16 x i8]) align 8 %m3)
  br label %L5
L5:
  %t15 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %m2)
  %t16 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %m3)
  %t17 = xor i1 %t15, %t16
  br i1 %t17, label %L6, label %L8
L6:
  %t18 = call ptr @"??DDIt@@QEBAAEAUH@@XZ"(ptr %m2)
  store ptr %t18, ptr %v39, align 8
  %t19 = load ptr, ptr %v39, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v37, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v37, align 4
  br label %L7
L7:
  %t24 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m2)
  br label %L5
L8:
  %t25 = load i32, ptr %v37, align 4
  ret i32 %t25
}

define linkonce_odr dso_local void @"?begin@View@@QEBA?AUDIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v32, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t3, i64 %t8
  %t10 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %t9, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v32, i64 16, i1 false)
  ret void
}

$"?begin@View@@QEBA?AUDIt@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@View@@QEBA?AUDIt@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store ptr %t7, ptr %v33, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t9, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr %t15, ptr %t16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v33, i64 16, i1 false)
  ret void
}

$"?end@View@@QEBA?AUDIt@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t1, %t4
  ret i1 %t5
}

$"??BIt@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??DDIt@@QEBAAEAUH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??DDIt@@QEBAAEAUH@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

