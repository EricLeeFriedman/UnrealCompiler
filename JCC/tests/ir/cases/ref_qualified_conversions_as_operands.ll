target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?takes@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  ret i32 1
}

define dso_local i32 @"?takes@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 2
}

define dso_local i32 @"?bound@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?same@@YAH_N0@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %v85 = alloca i8, align 1
  %v86 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v85, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v86, align 1
  %t2 = load i8, ptr %v85, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = load i8, ptr %v86, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t3 to i32
  %t7 = zext i1 %t5 to i32
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t9
}

define dso_local i32 @"?asked@@YAHXZ"() {
L0:
  %v89 = alloca i32, align 4
  store i32 0, ptr %v89, align 4
  %t0 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr %v89, align 4
  %t8 = add nsw i32 %t7, %t6
  store i32 %t8, ptr %v89, align 4
  %t9 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t10 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v89, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v89, align 4
  %t18 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t19 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v89, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v89, align 4
  %t27 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t28 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr %v89, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v89, align 4
  %t34 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t35 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t36 = add nsw i32 %t34, %t35
  %t37 = load i32, ptr %v89, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v89, align 4
  %t39 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t40 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t41 = add nsw i32 %t39, %t40
  %t42 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t43 = add nsw i32 %t41, %t42
  %t44 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t45 = add nsw i32 %t43, %t44
  %t46 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t47 = add nsw i32 %t45, %t46
  %t48 = load i32, ptr %v89, align 4
  %t49 = add nsw i32 %t48, %t47
  store i32 %t49, ptr %v89, align 4
  %t50 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t51 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t52 = add nsw i32 %t50, %t51
  %t53 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t54 = add nsw i32 %t52, %t53
  %t55 = load i32, ptr %v89, align 4
  %t56 = add nsw i32 %t55, %t54
  store i32 %t56, ptr %v89, align 4
  %t57 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t58 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t59 = add nsw i32 %t57, %t58
  %t60 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t61 = add nsw i32 %t59, %t60
  %t62 = call i32 @"?same@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t63 = add nsw i32 %t61, %t62
  %t64 = load i32, ptr %v89, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v89, align 4
  %t66 = load i32, ptr %v89, align 4
  ret i32 %t66
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v91 = alloca [1 x i8], align 1
  %v92 = alloca [1 x i8], align 1
  %v93 = alloca i32, align 4
  %v94 = alloca [8 x i8], align 8
  %v95 = alloca [4 x i32], align 4
  %v96 = alloca [8 x i8], align 8
  %v97 = alloca i32, align 4
  %v98 = alloca [8 x i8], align 8
  %v99 = alloca [8 x i8], align 8
  %t0 = call i32 @"?asked@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 29
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"??BByCategory@@QEGAAHXZ"(ptr %v91)
  %t3 = add nsw i32 %t2, 10
  %t4 = icmp ne i32 %t3, 11
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"??BByCategory@@QEGBAHXZ"(ptr %v92)
  %t6 = add nsw i32 %t5, 10
  %t7 = icmp ne i32 %t6, 12
  br label %L4
L4:
  %t8 = phi i1 [ true, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L6, label %L5
L5:
  %t9 = call i32 @"??BByCategory@@QEHAAHXZ"(ptr %m0)
  %t10 = add nsw i32 %t9, 10
  %t11 = icmp ne i32 %t10, 13
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = call i32 @"??BByCategory@@QEHBAHXZ"(ptr %v92)
  %t14 = add nsw i32 %t13, 10
  %t15 = icmp ne i32 %t14, 14
  br label %L8
L8:
  %t16 = phi i1 [ true, %L6 ], [ %t15, %L7 ]
  br i1 %t16, label %L9, label %L10
L9:
  ret i32 2
L10:
  store i32 7, ptr %v93, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v94, i8 0, i64 8, i1 false)
  store ptr %v93, ptr %v94, align 8
  %t17 = call ptr @"??BPlace@@QEGAAAEAHXZ"(ptr %v94)
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 3
  store i32 %t19, ptr %t17, align 4
  %t20 = call ptr @"??BPlace@@QEGAAAEAHXZ"(ptr %v94)
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %t20, align 4
  %t23 = load i32, ptr %v93, align 4
  %t24 = icmp ne i32 %t23, 11
  br i1 %t24, label %L11, label %L12
L11:
  ret i32 3
L12:
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 16, i1 false)
  store i32 1, ptr %v95, align 4
  %t25 = getelementptr inbounds i8, ptr %v95, i64 4
  store i32 2, ptr %t25, align 4
  %t26 = getelementptr inbounds i8, ptr %v95, i64 8
  store i32 3, ptr %t26, align 4
  %t27 = getelementptr inbounds i8, ptr %v95, i64 12
  store i32 4, ptr %t27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v96, i8 0, i64 8, i1 false)
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v95, i64 %t29
  store ptr %t30, ptr %v96, align 8
  %t31 = call ptr @"??BPointer@@QEGBAPEAHXZ"(ptr %v96)
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp ne i32 %t32, 2
  br i1 %t33, label %L14, label %L13
L13:
  %t34 = call ptr @"??BPointer@@QEGBAPEAHXZ"(ptr %v96)
  %t35 = sext i32 2 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp ne i32 %t38, 4
  br label %L14
L14:
  %t40 = phi i1 [ true, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L16, label %L15
L15:
  %t41 = call ptr @"??BPointer@@QEGBAPEAHXZ"(ptr %v96)
  %t42 = icmp ne ptr %t41, null
  %t43 = xor i1 %t42, true
  br label %L16
L16:
  %t44 = phi i1 [ true, %L14 ], [ %t43, %L15 ]
  br i1 %t44, label %L17, label %L18
L17:
  ret i32 4
L18:
  store i32 9, ptr %v97, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v98, i8 0, i64 8, i1 false)
  store ptr %v97, ptr %v98, align 8
  %t45 = call ptr @"??BLongTwice@@QEBAAEBJXZ"(ptr %v98)
  %t46 = load i32, ptr %t45, align 4
  store i32 %t46, ptr %m1, align 4
  %t47 = call i32 @"?bound@@YAHAEBH@Z"(ptr %m1)
  %t48 = icmp ne i32 %t47, 9
  br i1 %t48, label %L19, label %L20
L19:
  ret i32 5
L20:
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 8, i1 false)
  store ptr %v93, ptr %v99, align 8
  %t49 = call ptr @"??BIntOrBool@@QEAAAEAHXZ"(ptr %v99)
  %t50 = load i32, ptr %t49, align 4
  %t51 = sitofp i32 %t50 to double
  store double %t51, ptr %m2, align 8
  %t52 = call i32 @"?takes@@YAHAEBN@Z"(ptr %m2)
  %t53 = icmp ne i32 %t52, 2
  br i1 %t53, label %L21, label %L22
L21:
  ret i32 6
L22:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??BByCategory@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BByCategory@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BByCategory@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??BByCategory@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BByCategory@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BByCategory@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BByCategory@@QEHBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??BByCategory@@QEHBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPlace@@QEGAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BPlace@@QEGAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPointer@@QEGBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BPointer@@QEGBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BLongTwice@@QEBAAEBJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BLongTwice@@QEBAAEBJXZ" = comdat any

define linkonce_odr dso_local ptr @"??BIntOrBool@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BIntOrBool@@QEAAAEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

