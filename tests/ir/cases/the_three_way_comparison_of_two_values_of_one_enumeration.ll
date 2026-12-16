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
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %v78 = alloca i32, align 4
  store i32 0, ptr %v78, align 4
  %t0 = icmp slt i32 13, 42
  %t1 = icmp sgt i32 13, 42
  %t2 = zext i1 %t0 to i8
  %t3 = zext i1 %t1 to i8
  %t4 = sub i8 %t3, %t2
  store i8 %t4, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t5 = load i8, ptr %m0, align 1
  %t6 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t5, i32 0)
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i32, ptr %v78, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v78, align 4
  br label %L2
L2:
  %t9 = icmp slt i32 42, 13
  %t10 = icmp sgt i32 42, 13
  %t11 = zext i1 %t9 to i8
  %t12 = zext i1 %t10 to i8
  %t13 = sub i8 %t12, %t11
  store i8 %t13, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t14 = load i8, ptr %m2, align 1
  %t15 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t14, i32 0)
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load i32, ptr %v78, align 4
  %t17 = add nsw i32 %t16, 2
  store i32 %t17, ptr %v78, align 4
  br label %L4
L4:
  %t18 = icmp slt i32 13, 13
  %t19 = icmp sgt i32 13, 13
  %t20 = zext i1 %t18 to i8
  %t21 = zext i1 %t19 to i8
  %t22 = sub i8 %t21, %t20
  store i8 %t22, ptr %m5, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t23 = load i8, ptr %m4, align 1
  %t24 = call zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %t23, i32 0)
  br i1 %t24, label %L5, label %L6
L5:
  %t25 = load i32, ptr %v78, align 4
  %t26 = add nsw i32 %t25, 4
  store i32 %t26, ptr %v78, align 4
  br label %L6
L6:
  %t27 = icmp slt i32 5, 7
  %t28 = icmp sgt i32 5, 7
  %t29 = zext i1 %t27 to i8
  %t30 = zext i1 %t28 to i8
  %t31 = sub i8 %t30, %t29
  store i8 %t31, ptr %m7, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %m7, i64 1, i1 false)
  %t32 = load i8, ptr %m6, align 1
  %t33 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t32, i32 0)
  br i1 %t33, label %L7, label %L8
L7:
  %t34 = load i32, ptr %v78, align 4
  %t35 = add nsw i32 %t34, 8
  store i32 %t35, ptr %v78, align 4
  br label %L8
L8:
  %t36 = icmp slt i32 7, 5
  %t37 = icmp sgt i32 7, 5
  %t38 = zext i1 %t36 to i8
  %t39 = zext i1 %t37 to i8
  %t40 = sub i8 %t39, %t38
  store i8 %t40, ptr %m9, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %m9, i64 1, i1 false)
  %t41 = load i8, ptr %m8, align 1
  %t42 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t41, i32 0)
  %t43 = xor i1 %t42, true
  br i1 %t43, label %L9, label %L10
L9:
  %t44 = load i32, ptr %v78, align 4
  %t45 = add nsw i32 %t44, 16
  store i32 %t45, ptr %v78, align 4
  br label %L10
L10:
  %t46 = load i32, ptr %v78, align 4
  ret i32 %t46
}

define linkonce_odr dso_local zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  store i8 %a0, ptr %v55, align 1
  store i32 %a1, ptr %v56, align 4
  %t0 = load i8, ptr %v55, align 1
  %t1 = sub nsw i32 0, 1
  %t2 = sext i8 %t0 to i32
  %t3 = icmp eq i32 %t2, %t1
  ret i1 %t3
}

$"??Mstd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca i32, align 4
  store i8 %a0, ptr %v58, align 1
  store i32 %a1, ptr %v59, align 4
  %t0 = load i8, ptr %v58, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

$"??Ostd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  store i8 %a0, ptr %v52, align 1
  store i32 %a1, ptr %v53, align 4
  %t0 = load i8, ptr %v52, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??8std@@YA_NUstrong_ordering@0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

