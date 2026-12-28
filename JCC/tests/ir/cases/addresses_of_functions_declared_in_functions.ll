target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?h@A@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?calls@@3HA", align 4
  ret void
}

define dso_local void @"?h@@YAXXZ"() {
L0:
  store i32 0, ptr @"?calls@@3HA", align 4
  ret void
}

define dso_local void @"?h2@A@@YAXXZ"() {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?calls@@3HA", align 4
  ret void
}

define dso_local i32 @"?over@@YAHH@Z"(i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  ret i32 1
}

define dso_local i32 @"?over@@YAHJ@Z"(i32 %a0) {
L0:
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v61 = alloca i32, align 4
  %v62 = alloca [9 x i8], align 1
  %v63 = alloca i8, align 1
  call void @"?h@A@@YAXXZ"()
  call void @"?r@?$V@$1?h@A@@YAXXZ@A@@SAXXZ"()
  call void @"?r@?$V@$1?h@A@@YAXXZ@A@@SAXXZ"()
  call void @"?r@?$V@$1?h2@A@@YAXXZ@A@@SAXXZ"()
  %t0 = call ptr @"?f@A@@YAP6AXXZXZ"()
  call void %t0()
  %t1 = call ptr @"??$t@D@A@@YAP6AXXZXZ"()
  call void %t1()
  store i32 0, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v62, i8 0, i64 9, i1 false)
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %v62, align 1
  %t3 = getelementptr inbounds i8, ptr %v62, i64 1
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v62, i64 2
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v62, i64 3
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v62, i64 4
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v62, i64 5
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v62, i64 6
  %t14 = call ptr @"?ov@@YA@XZ"()
  %t15 = icmp eq ptr %t14, @"?over@@YAHJ@Z"
  %t16 = zext i1 %t15 to i8
  store i8 %t16, ptr %t13, align 1
  %t17 = getelementptr inbounds i8, ptr %v62, i64 7
  %t18 = call ptr @"?ov2@@YA@XZ"()
  %t19 = icmp eq ptr %t18, @"?over@@YAHH@Z"
  %t20 = zext i1 %t19 to i8
  store i8 %t20, ptr %t17, align 1
  %t21 = getelementptr inbounds i8, ptr %v62, i64 8
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  store ptr %v62, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %v62, i64 9
  store ptr %t23, ptr %m1, align 8
  br label %L1
L1:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = load ptr, ptr %m1, align 8
  %t26 = icmp ne ptr %t24, %t25
  br i1 %t26, label %L2, label %L4
L2:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = load i8, ptr %t27, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i8
  store i8 %t30, ptr %v63, align 1
  %t31 = load i32, ptr %v61, align 4
  %t32 = mul nsw i32 %t31, 2
  %t33 = load i8, ptr %v63, align 1
  %t34 = trunc i8 %t33 to i1
  %t35 = zext i1 %t34 to i32
  %t36 = add nsw i32 %t32, %t35
  store i32 %t36, ptr %v61, align 4
  br label %L3
L3:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 1
  store ptr %t38, ptr %m0, align 8
  br label %L1
L4:
  %t39 = load i32, ptr @"?calls@@3HA", align 4
  %t40 = srem i32 %t39, 10007
  %t41 = mul nsw i32 %t40, 1000
  %t42 = load i32, ptr %v61, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t41, %t43
  %t45 = call ptr @"?ov@@YA@XZ"()
  %t46 = call i32 %t45(i32 1)
  %t47 = mul nsw i32 %t46, 10
  %t48 = add nsw i32 %t44, %t47
  %t49 = call ptr @"?ov2@@YA@XZ"()
  %t50 = call i32 %t49(i32 1)
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

define linkonce_odr dso_local void @"?r@?$V@$1?h@A@@YAXXZ@A@@SAXXZ"() comdat {
L0:
  call void @"?h@A@@YAXXZ"()
  ret void
}

$"?r@?$V@$1?h@A@@YAXXZ@A@@SAXXZ" = comdat any

define linkonce_odr dso_local void @"?r@?$V@$1?h2@A@@YAXXZ@A@@SAXXZ"() comdat {
L0:
  call void @"?h2@A@@YAXXZ"()
  ret void
}

$"?r@?$V@$1?h2@A@@YAXXZ@A@@SAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?f@A@@YAP6AXXZXZ"() comdat {
L0:
  ret ptr @"?h@A@@YAXXZ"
}

$"?f@A@@YAP6AXXZXZ" = comdat any

define linkonce_odr dso_local ptr @"??$t@D@A@@YAP6AXXZXZ"() comdat {
L0:
  ret ptr @"?h@A@@YAXXZ"
}

$"??$t@D@A@@YAP6AXXZXZ" = comdat any

define linkonce_odr dso_local ptr @"?ov@@YA@XZ"() comdat {
L0:
  ret ptr @"?over@@YAHJ@Z"
}

$"?ov@@YA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?ov2@@YA@XZ"() comdat {
L0:
  ret ptr @"?over@@YAHH@Z"
}

$"?ov2@@YA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

