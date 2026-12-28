target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\02", comdat, align 1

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
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 3, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 4, ptr %v73, align 4
  %t0 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %v74, ptr %v72)
  store i32 0, ptr %v75, align 4
  %t1 = load i32, ptr %v75, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v75, align 4
  %t3 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %m0, ptr %v72)
  %t4 = load i32, ptr %v74, align 4
  %t5 = load i32, ptr %m0, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t7 = load i8, ptr %m1, align 1
  %t8 = icmp ne i8 %t7, 0
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = load i32, ptr %v75, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v75, align 4
  %t13 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %m2, ptr %v72)
  %t14 = load i32, ptr %m2, align 4
  %t15 = load i32, ptr %v74, align 4
  %t16 = icmp eq i32 %t14, %t15
  br i1 %t16, label %L6, label %L4
L6:
  store i8 1, ptr %m3, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m3, align 1
  br label %L5
  br label %L5
L5:
  %t17 = load i8, ptr %m3, align 1
  %t18 = icmp ne i8 %t17, 0
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 4
  %t21 = load i32, ptr %v75, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v75, align 4
  %t23 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %m4, ptr %v73)
  %t24 = load i32, ptr %m4, align 4
  %t25 = load i32, ptr %v74, align 4
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L9, label %L7
L9:
  store i8 1, ptr %m5, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m5, align 1
  br label %L8
  br label %L8
L8:
  %t27 = load i8, ptr %m5, align 1
  %t28 = icmp ne i8 %t27, 0
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 8
  %t31 = load i32, ptr %v75, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v75, align 4
  %t33 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %m6, ptr %v73)
  %t34 = load i32, ptr %v74, align 4
  %t35 = load i32, ptr %m6, align 4
  %t36 = icmp eq i32 %t34, %t35
  br i1 %t36, label %L12, label %L10
L12:
  store i8 1, ptr %m7, align 1
  br label %L11
  br label %L10
L10:
  store i8 0, ptr %m7, align 1
  br label %L11
  br label %L11
L11:
  %t37 = load i8, ptr %m7, align 1
  %t38 = icmp eq i8 %t37, 0
  %t39 = zext i1 %t38 to i32
  %t40 = mul nsw i32 %t39, 16
  %t41 = load i32, ptr %v75, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v75, align 4
  %t43 = call ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %m8, ptr %v73)
  %t44 = load i32, ptr %m8, align 4
  %t45 = load i32, ptr %v74, align 4
  %t46 = icmp eq i32 %t44, %t45
  br i1 %t46, label %L15, label %L13
L15:
  store i8 1, ptr %m9, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m9, align 1
  br label %L14
  br label %L14
L14:
  %t47 = load i8, ptr %m9, align 1
  %t48 = icmp eq i8 %t47, 0
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 32
  %t51 = load i32, ptr %v75, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 5, ptr %v76, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 5, ptr %v77, align 4
  %t53 = load i32, ptr %v76, align 4
  %t54 = load i32, ptr %v77, align 4
  %t55 = icmp eq i32 %t53, %t54
  br i1 %t55, label %L18, label %L16
L18:
  store i8 1, ptr %m10, align 1
  br label %L17
  br label %L16
L16:
  store i8 0, ptr %m10, align 1
  br label %L17
  br label %L17
L17:
  %t56 = load i8, ptr %m10, align 1
  %t57 = icmp ne i8 %t56, 0
  %t58 = zext i1 %t57 to i32
  %t59 = mul nsw i32 %t58, 64
  %t60 = load i32, ptr %v75, align 4
  %t61 = add nsw i32 %t60, %t59
  store i32 %t61, ptr %v75, align 4
  %t62 = load i32, ptr %v75, align 4
  ret i32 %t62
}

define linkonce_odr dso_local ptr @"??0Val@@QEAA@AEBURef@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Val@@QEAA@AEBURef@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

