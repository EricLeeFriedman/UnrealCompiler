target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"?begin@@YAPEAHAEAUFree@@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

define dso_local ptr @"?end@@YAPEAHAEAUFree@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

define dso_local ptr @"?begin@@YAPEAH$$QEAUFree@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

define dso_local ptr @"?end@@YAPEAH$$QEAUFree@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

define dso_local ptr @"?begin@@YAPEAHAEAUOnly@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

define dso_local ptr @"?end@@YAPEAHAEAUOnly@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"?begin@@YAPEAHAEAUFree@@@Z"(ptr %m0)
  store ptr %t2, ptr %m1, align 8
  %t3 = call ptr @"?end@@YAPEAHAEAUFree@@@Z"(ptr %m0)
  store ptr %t3, ptr %m2, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m1, align 8
  %t5 = load ptr, ptr %m2, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m1, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v40, align 4
  %t9 = load i32, ptr %v39, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v40, align 4
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v39, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m1, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  store ptr %t14, ptr %m1, align 8
  br label %L1
L4:
  call void @"??1Free@@QEAA@XZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 4, ptr %m3, align 4
  %t15 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 5, ptr %t15, align 4
  %t16 = call ptr @"?begin@@YAPEAHAEAUOnly@@@Z"(ptr %m3)
  store ptr %t16, ptr %m4, align 8
  %t17 = call ptr @"?end@@YAPEAHAEAUOnly@@@Z"(ptr %m3)
  store ptr %t17, ptr %m5, align 8
  br label %L5
L5:
  %t18 = load ptr, ptr %m4, align 8
  %t19 = load ptr, ptr %m5, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L6, label %L8
L6:
  %t21 = load ptr, ptr %m4, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v41, align 4
  %t23 = load i32, ptr %v39, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load i32, ptr %v41, align 4
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v39, align 4
  br label %L7
L7:
  %t27 = load ptr, ptr %m4, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store ptr %t28, ptr %m4, align 8
  br label %L5
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 8, i1 false)
  store i32 6, ptr %m6, align 4
  %t29 = getelementptr inbounds i8, ptr %m6, i64 4
  store i32 7, ptr %t29, align 4
  %t30 = call ptr @"?begin@Member@@QEGAAPEAHXZ"(ptr %m6)
  store ptr %t30, ptr %m7, align 8
  %t31 = call ptr @"?end@Member@@QEGAAPEAHXZ"(ptr %m6)
  store ptr %t31, ptr %m8, align 8
  br label %L9
L9:
  %t32 = load ptr, ptr %m7, align 8
  %t33 = load ptr, ptr %m8, align 8
  %t34 = icmp ne ptr %t32, %t33
  br i1 %t34, label %L10, label %L12
L10:
  %t35 = load ptr, ptr %m7, align 8
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %v42, align 4
  %t37 = load i32, ptr %v39, align 4
  %t38 = mul nsw i32 %t37, 10
  %t39 = load i32, ptr %v42, align 4
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v39, align 4
  br label %L11
L11:
  %t41 = load ptr, ptr %m7, align 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 4
  store ptr %t42, ptr %m7, align 8
  br label %L9
L12:
  %t43 = load i32, ptr %v39, align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = load i32, ptr @"?gone@@3HA", align 4
  %t46 = add nsw i32 %t44, %t45
  ret i32 %t46
}

define linkonce_odr dso_local void @"??1Free@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Free@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Member@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@Member@@QEGAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Member@@QEGAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@Member@@QEGAAPEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

