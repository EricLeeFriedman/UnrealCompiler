target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ran@@3HA" = internal global i32 0, align 4

@"?cells@@3PAHA" = internal global [2 x i32] [i32 40, i32 50], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca i8, align 1
  %v44 = alloca i32, align 4
  %v45 = alloca double, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store i32 0, ptr @"?ran@@3HA", align 4
  %t0 = call ptr @"??0C1@@QEAA@XZ"(ptr %v40)
  %t1 = call ptr @"??0C1@@QEAA@XZ"(ptr %v41)
  %t2 = call ptr @"??0C1@@QEAA@XZ"(ptr %v42)
  %t3 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v40)
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %v43, align 1
  %t5 = call i32 @"??$?BH@C1@@QEBAHXZ"(ptr %v42)
  store i32 %t5, ptr %v44, align 4
  %t6 = call double @"??$?BN@C1@@QEBANXZ"(ptr %v41)
  store double %t6, ptr %v45, align 8
  %t7 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v40)
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  store i32 %t8, ptr %v46, align 4
  br i1 false, label %L4, label %L5
L4:
  %t9 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v40)
  br label %L6
L5:
  br label %L6
L6:
  %t10 = phi i1 [ %t9, %L4 ], [ true, %L5 ]
  %t11 = zext i1 %t10 to i32
  store i32 %t11, ptr %v47, align 4
  br i1 false, label %L7, label %L8
L7:
  %t12 = call zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %v42)
  br label %L9
L8:
  br label %L9
L9:
  %t13 = phi i1 [ %t12, %L7 ], [ false, %L8 ]
  %t14 = zext i1 %t13 to i32
  store i32 %t14, ptr %v48, align 4
  store ptr %v40, ptr %v49, align 8
  %t15 = load ptr, ptr %v49, align 8
  %t16 = call i32 @"??$?BJ@C0@@QEBAJXZ"(ptr %t15)
  store i32 %t16, ptr %v50, align 4
  %t17 = call i32 @"??$?BH@P0@@QEBAHXZ"(ptr %v51)
  store i32 %t17, ptr %v52, align 4
  %t18 = call ptr @"??$?BH@P1@@QEBAPEAHXZ"(ptr %v51)
  store ptr %t18, ptr %v53, align 8
  %t19 = load i8, ptr %v43, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = load i32, ptr %v44, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = zext i1 %t20 to i32
  %t24 = add nsw i32 %t23, %t22
  %t25 = load double, ptr %v45, align 8
  %t26 = fptosi double %t25 to i32
  %t27 = mul nsw i32 %t26, 4
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v46, align 4
  %t30 = mul nsw i32 %t29, 8
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v47, align 4
  %t33 = mul nsw i32 %t32, 16
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v48, align 4
  %t36 = mul nsw i32 %t35, 32
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v50, align 4
  %t39 = mul nsw i32 %t38, 64
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr %v52, align 4
  %t42 = mul nsw i32 %t41, 128
  %t43 = add nsw i32 %t40, %t42
  %t44 = load ptr, ptr %v53, align 8
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 1024
  %t50 = add nsw i32 %t43, %t49
  store i32 %t50, ptr %v54, align 4
  %t51 = load i32, ptr %v54, align 4
  %t52 = mul nsw i32 %t51, 7
  %t53 = load i32, ptr @"?ran@@3HA", align 4
  %t54 = srem i32 %t53, 100000
  %t55 = add nsw i32 %t52, %t54
  ret i32 %t55
}

define linkonce_odr dso_local ptr @"??0C1@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0C0@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@C1@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  %t3 = icmp ne i32 1, 0
  ret i1 %t3
}

$"??$?B_N@C1@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@C1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  ret i32 1
}

$"??$?BH@C1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local double @"??$?BN@C1@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?ran@@3HA", align 4
  %t3 = sitofp i32 1 to double
  ret double %t3
}

$"??$?BN@C1@@QEBANXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BJ@C0@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ran@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ran@@3HA", align 4
  ret i32 0
}

$"??$?BJ@C0@@QEBAJXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@P0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??$?BH@P0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@P1@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?cells@@3PAHA"
}

$"??$?BH@P1@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C0@@QEAA@XZ" = comdat any

