target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [1 x i8], align 1
  store i8 0, ptr %m11, align 1
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  store i8 0, ptr %m13, align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %v23 = alloca i8, align 1
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v23, align 1
  store i32 0, ptr %v24, align 4
  %t3 = load i8, ptr %v23, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  store i8 1, ptr %m2, align 1
  %t5 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 3)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %m1)
  br label %L3
L2:
  store i8 1, ptr %m4, align 1
  %t6 = call ptr @"??0S@@QEAA@H@Z"(ptr %m3, i32 6)
  store i8 1, ptr %m6, align 1
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m5, ptr %m3)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m0, ptr %m5)
  br label %L3
L3:
  store ptr %m0, ptr %v25, align 8
  %t7 = load i8, ptr %m6, align 1
  %t8 = icmp ne i8 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  call void @"??1S@@QEAA@XZ"(ptr %m5)
  store i8 0, ptr %m6, align 1
  br label %L5
L5:
  %t9 = load i8, ptr %m4, align 1
  %t10 = icmp ne i8 %t9, 0
  br i1 %t10, label %L6, label %L7
L6:
  call void @"??1S@@QEAA@XZ"(ptr %m3)
  store i8 0, ptr %m4, align 1
  br label %L7
L7:
  %t11 = load i8, ptr %m2, align 1
  %t12 = icmp ne i8 %t11, 0
  br i1 %t12, label %L8, label %L9
L8:
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L9
L9:
  %t13 = load ptr, ptr %v25, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = load i32, ptr @"?log_@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v24, align 4
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  %t18 = load i8, ptr %v23, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = xor i1 %t19, true
  br i1 %t20, label %L10, label %L11
L10:
  store i8 1, ptr %m9, align 1
  %t21 = call ptr @"??0S@@QEAA@H@Z"(ptr %m8, i32 3)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m7, ptr %m8)
  br label %L12
L11:
  store i8 1, ptr %m11, align 1
  %t22 = call ptr @"??0S@@QEAA@H@Z"(ptr %m10, i32 6)
  store i8 1, ptr %m13, align 1
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m12, ptr %m10)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m7, ptr %m12)
  br label %L12
L12:
  store ptr %m7, ptr %v26, align 8
  %t23 = load i8, ptr %m13, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L13, label %L14
L13:
  call void @"??1S@@QEAA@XZ"(ptr %m12)
  store i8 0, ptr %m13, align 1
  br label %L14
L14:
  %t25 = load i8, ptr %m11, align 1
  %t26 = icmp ne i8 %t25, 0
  br i1 %t26, label %L15, label %L16
L15:
  call void @"??1S@@QEAA@XZ"(ptr %m10)
  store i8 0, ptr %m11, align 1
  br label %L16
L16:
  %t27 = load i8, ptr %m9, align 1
  %t28 = icmp ne i8 %t27, 0
  br i1 %t28, label %L17, label %L18
L17:
  call void @"??1S@@QEAA@XZ"(ptr %m8)
  store i8 0, ptr %m9, align 1
  br label %L18
L18:
  %t29 = load ptr, ptr %v26, align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 100000
  %t32 = load i32, ptr @"?log_@@3HA", align 4
  %t33 = srem i32 %t32, 1000
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t31, %t34
  %t36 = load i32, ptr %v24, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v24, align 4
  call void @"??1S@@QEAA@XZ"(ptr %m7)
  %t38 = call ptr @"??0S@@QEAA@H@Z"(ptr %m14, i32 1)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m15, ptr %m14)
  call void @"?Name@@YA?AUS@@AEBU1@@Z"(ptr sret([4 x i8]) align 4 %m16, ptr %m15)
  store ptr %m16, ptr %v27, align 8
  call void @"??1S@@QEAA@XZ"(ptr %m15)
  call void @"??1S@@QEAA@XZ"(ptr %m14)
  %t39 = load ptr, ptr %v27, align 8
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 1000000
  %t42 = load i32, ptr %v24, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v24, align 4
  call void @"??1S@@QEAA@XZ"(ptr %m16)
  %t44 = load i32, ptr %v24, align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = load i32, ptr @"?log_@@3HA", align 4
  %t47 = srem i32 %t46, 1000000
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log_@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = srem i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr @"?log_@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

