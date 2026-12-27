target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?made@@3HA" = dso_local global i32 0, align 4

@"?asked@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v38, i32 3)
  store i32 3, ptr %v39, align 4
  store i32 4, ptr %v40, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = call ptr @"??0M@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = load i32, ptr %v38, align 4
  %t4 = load i32, ptr %m0, align 4
  %t5 = icmp eq i32 %t3, %t4
  br i1 %t5, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t6 = load i8, ptr %m1, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t9 = load i32, ptr %v40, align 4
  %t10 = call ptr @"??0M@@QEAA@H@Z"(ptr %m2, i32 %t9)
  %t11 = load i32, ptr %v38, align 4
  %t12 = load i32, ptr %m2, align 4
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L9, label %L7
L9:
  store i8 1, ptr %m3, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m3, align 1
  br label %L8
  br label %L8
L8:
  %t14 = load i8, ptr %m3, align 1
  %t15 = icmp ne i8 %t14, 0
  br i1 %t15, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t16 = phi i32 [ 2, %L10 ], [ 0, %L11 ]
  %t17 = add nsw i32 %t8, %t16
  %t18 = load i32, ptr %v39, align 4
  %t19 = call ptr @"??0M@@QEAA@H@Z"(ptr %m4, i32 %t18)
  %t20 = load i32, ptr %m4, align 4
  %t21 = load i32, ptr %v38, align 4
  %t22 = icmp eq i32 %t20, %t21
  br i1 %t22, label %L15, label %L13
L15:
  store i8 1, ptr %m5, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m5, align 1
  br label %L14
  br label %L14
L14:
  %t23 = load i8, ptr %m5, align 1
  %t24 = icmp ne i8 %t23, 0
  br i1 %t24, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t25 = phi i32 [ 4, %L16 ], [ 0, %L17 ]
  %t26 = add nsw i32 %t17, %t25
  %t27 = load i32, ptr %v40, align 4
  %t28 = call ptr @"??0M@@QEAA@H@Z"(ptr %m6, i32 %t27)
  %t29 = load i32, ptr %m6, align 4
  %t30 = load i32, ptr %v38, align 4
  %t31 = icmp eq i32 %t29, %t30
  br i1 %t31, label %L21, label %L19
L21:
  store i8 1, ptr %m7, align 1
  br label %L20
  br label %L19
L19:
  store i8 0, ptr %m7, align 1
  br label %L20
  br label %L20
L20:
  %t32 = load i8, ptr %m7, align 1
  %t33 = icmp eq i8 %t32, 0
  br i1 %t33, label %L22, label %L23
L22:
  br label %L24
L23:
  br label %L24
L24:
  %t34 = phi i32 [ 8, %L22 ], [ 0, %L23 ]
  %t35 = add nsw i32 %t26, %t34
  %t36 = load i32, ptr %v39, align 4
  %t37 = call ptr @"??0M@@QEAA@H@Z"(ptr %m8, i32 %t36)
  %t38 = load i32, ptr %v38, align 4
  %t39 = load i32, ptr %m8, align 4
  %t40 = icmp eq i32 %t38, %t39
  br i1 %t40, label %L27, label %L25
L27:
  store i8 1, ptr %m9, align 1
  br label %L26
  br label %L25
L25:
  store i8 0, ptr %m9, align 1
  br label %L26
  br label %L26
L26:
  %t41 = load i8, ptr %m9, align 1
  %t42 = icmp eq i8 %t41, 0
  br i1 %t42, label %L28, label %L29
L28:
  br label %L30
L29:
  br label %L30
L30:
  %t43 = phi i32 [ 16, %L28 ], [ 0, %L29 ]
  %t44 = add nsw i32 %t35, %t43
  %t45 = load i32, ptr %v38, align 4
  %t46 = load i32, ptr %v38, align 4
  %t47 = icmp eq i32 %t45, %t46
  br i1 %t47, label %L33, label %L31
L33:
  store i8 1, ptr %m10, align 1
  br label %L32
  br label %L31
L31:
  store i8 0, ptr %m10, align 1
  br label %L32
  br label %L32
L32:
  %t48 = load i8, ptr %m10, align 1
  %t49 = icmp ne i8 %t48, 0
  br i1 %t49, label %L34, label %L35
L34:
  br label %L36
L35:
  br label %L36
L36:
  %t50 = phi i32 [ 32, %L34 ], [ 0, %L35 ]
  %t51 = add nsw i32 %t44, %t50
  store i32 %t51, ptr %v41, align 4
  %t52 = load i32, ptr %v41, align 4
  %t53 = load i32, ptr @"?made@@3HA", align 4
  %t54 = mul nsw i32 %t53, 100
  %t55 = add nsw i32 %t52, %t54
  %t56 = load i32, ptr @"?asked@@3HA", align 4
  %t57 = mul nsw i32 %t56, 1000
  %t58 = add nsw i32 %t55, %t57
  ret i32 %t58
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@H@Z" = comdat any

