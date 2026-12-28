target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?got@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  store i32 0, ptr @"?got@@3HA", align 4
  store i32 5, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 3, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = call ptr @"??0C@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v26, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = call ptr @"??0C@@QEAA@H@Z"(ptr %m1, i32 %t4)
  %t6 = load i32, ptr %v26, align 4
  %t7 = call ptr @"??0C@@QEAA@H@Z"(ptr %m2, i32 %t6)
  %t8 = load i32, ptr %v26, align 4
  %t9 = add nsw i32 %t8, 1
  %t10 = load i32, ptr %v26, align 4
  %t11 = call ptr @"??0C@@QEAA@H@Z"(ptr %m3, i32 %t10)
  %t12 = load i32, ptr %v26, align 4
  %t13 = call ptr @"??0C@@QEAA@H@Z"(ptr %m4, i32 %t12)
  %t14 = load i32, ptr %v27, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v27, align 4
  %t16 = call ptr @"??0C@@QEAA@XZ"(ptr %v28)
  %t17 = call ptr @"??0C@@QEAA@XZ"(ptr %v29)
  %t18 = load i32, ptr @"?got@@3HA", align 4
  %t19 = mul nsw i32 %t18, 10
  %t20 = trunc i64 4 to i32
  %t21 = add nsw i32 %t19, %t20
  %t22 = trunc i64 4 to i32
  %t23 = mul nsw i32 3, %t22
  %t24 = add nsw i32 %t21, %t23
  store i32 %t24, ptr @"?got@@3HA", align 4
  %t25 = call ptr @"??0C@@QEAA@XZ"(ptr %v30)
  %t26 = load i32, ptr @"?got@@3HA", align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = load ptr, ptr %v31, align 8
  %t29 = icmp eq ptr %t28, null
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t27, %t30
  store i32 %t31, ptr @"?got@@3HA", align 4
  %t32 = call ptr @"??0C@@QEAA@XZ"(ptr %v32)
  %t33 = call ptr @"??0C@@QEAA@XZ"(ptr %v33)
  %t34 = load i32, ptr %v26, align 4
  %t35 = call ptr @"??0C@@QEAA@H@Z"(ptr %m5, i32 %t34)
  %t36 = load i32, ptr %v26, align 4
  %t37 = call i32 @"??$counted@H@@YAHH@Z"(i32 %t36)
  %t38 = load i32, ptr %v26, align 4
  %t39 = call ptr @"??0C@@QEAA@H@Z"(ptr %m6, i32 %t38)
  %t40 = load i32, ptr %v26, align 4
  %t41 = add nsw i32 %t40, 1
  store i32 %t41, ptr %v26, align 4
  br label %L1
L1:
  %t42 = load i32, ptr %v26, align 4
  %t43 = icmp slt i32 %t42, 20
  br i1 %t43, label %L2, label %L4
L2:
  %t44 = load i32, ptr %v26, align 4
  %t45 = add nsw i32 %t44, 100
  store i32 %t45, ptr %v26, align 4
  br label %L3
L3:
  br label %L1
L4:
  %t46 = load i32, ptr %v26, align 4
  %t47 = call ptr @"??0C@@QEAA@H@Z"(ptr %m7, i32 %t46)
  %t48 = load i32, ptr %v26, align 4
  %t49 = icmp sgt i32 %t48, 0
  br i1 %t49, label %L5, label %L6
L5:
  %t50 = load i32, ptr @"?got@@3HA", align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr @"?got@@3HA", align 4
  br label %L6
L6:
  %t52 = call ptr @"??0C@@QEAA@XZ"(ptr %v34)
  %t53 = call ptr @"??0C@@QEAA@XZ"(ptr %v35)
  br i1 true, label %L7, label %L8
L7:
  %t54 = load i32, ptr @"?got@@3HA", align 4
  %t55 = add nsw i32 %t54, 1
  store i32 %t55, ptr @"?got@@3HA", align 4
  br label %L8
L8:
  %t56 = load i32, ptr %v26, align 4
  %t57 = call ptr @"??0C@@QEAA@H@Z"(ptr %m8, i32 %t56)
  %t58 = load i32, ptr %v26, align 4
  %t59 = add nsw i32 %t58, -1
  store i32 %t59, ptr %v26, align 4
  %t60 = load i32, ptr %v26, align 4
  %t61 = add nsw i32 %t60, 2
  store i32 %t61, ptr %v26, align 4
  %t62 = load i32, ptr @"?got@@3HA", align 4
  %t63 = srem i32 %t62, 1000000
  %t64 = mul nsw i32 %t63, 100
  %t65 = load i32, ptr %v26, align 4
  %t66 = add nsw i32 %t64, %t65
  %t67 = load i32, ptr %v27, align 4
  %t68 = add nsw i32 %t66, %t67
  ret i32 %t68
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?got@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr @"?got@@3HA", align 4
  %t5 = load i32, ptr %v15, align 4
  %t6 = mul nsw i32 %t5, 0
  %t7 = load i32, ptr @"?got@@3HA", align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr @"?got@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?got@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?got@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$counted@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr @"?got@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr @"?got@@3HA", align 4
  ret i32 1
}

$"??$counted@H@@YAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

