target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?b@@3UBits@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  ret i32 1
}

define dso_local i8 @"?number@@YADF@Z"(i16 %a0) {
L0:
  %v54 = alloca i16, align 2
  store i16 %a0, ptr %v54, align 2
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?longs@@YAHH@Z"(i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  ret i32 1
}

define dso_local i8 @"?longs@@YAD_J@Z"(i64 %a0) {
L0:
  %v58 = alloca i64, align 8
  store i64 %a0, ptr %v58, align 8
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?whole@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  ret i32 1
}

define dso_local i8 @"?whole@@YADI@Z"(i32 %a0) {
L0:
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?bound@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  ret i32 1
}

define dso_local i8 @"?bound@@YADAEBF@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?elements@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 1
}

define dso_local i8 @"?elements@@YADAEAY01$$CBF@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?any@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  ret i32 1
}

define dso_local i8 @"?any@@YADF@Z"(i16 %a0) {
L0:
  %v74 = alloca i16, align 2
  store i16 %a0, ptr %v74, align 2
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?beside@@YAHAEAY00$$CBH@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  ret i32 1
}

define dso_local i8 @"?beside@@YADJ@Z"(i32 %a0) {
L0:
  %v78 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v81 = alloca i16, align 2
  %v82 = alloca i32, align 4
  %t0 = load i32, ptr @"?b@@3UBits@@A", align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 5, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr @"?b@@3UBits@@A", align 1
  %t5 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t6 = trunc i8 %t5 to i3
  %t7 = zext i3 %t6 to i32
  %t8 = trunc i32 %t7 to i16
  store i16 %t8, ptr %v81, align 2
  %t9 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t10 = trunc i8 %t9 to i3
  %t11 = zext i3 %t10 to i32
  %t12 = call i32 @"?number@@YAHH@Z"(i32 %t11)
  %t13 = getelementptr inbounds i8, ptr @"?b@@3UBits@@A", i64 8
  %t14 = load i24, ptr %t13, align 1
  %t15 = trunc i24 %t14 to i20
  %t16 = sext i20 %t15 to i32
  %t17 = sext i32 %t16 to i64
  %t18 = call i8 @"?longs@@YAD_J@Z"(i64 %t17)
  %t19 = sext i8 %t18 to i32
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t12, %t20
  %t22 = getelementptr inbounds i8, ptr @"?b@@3UBits@@A", i64 16
  %t23 = load i32, ptr %t22, align 1
  %t24 = call i8 @"?whole@@YADI@Z"(i32 %t23)
  %t25 = sext i8 %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t21, %t26
  %t28 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t29 = trunc i8 %t28 to i3
  %t30 = zext i3 %t29 to i32
  store i32 %t30, ptr %m0, align 4
  %t31 = call i32 @"?bound@@YAHAEBH@Z"(ptr %m0)
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add nsw i32 %t27, %t32
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t34 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t35 = trunc i8 %t34 to i3
  %t36 = zext i3 %t35 to i32
  store i32 %t36, ptr %m1, align 4
  %t37 = call i32 @"?elements@@YAHAEAY01$$CBH@Z"(ptr %m1)
  %t38 = mul nsw i32 %t37, 10000
  %t39 = add nsw i32 %t33, %t38
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t40 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t41 = trunc i8 %t40 to i3
  %t42 = zext i3 %t41 to i32
  store i32 %t42, ptr %m2, align 4
  %t43 = call i32 @"?any@@YAHAEAY0A@$$CBH@Z"(ptr %m2)
  %t44 = mul nsw i32 %t43, 100000
  %t45 = add nsw i32 %t39, %t44
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t46 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t47 = trunc i8 %t46 to i3
  %t48 = zext i3 %t47 to i32
  store i32 %t48, ptr %m3, align 4
  %t49 = call i32 @"?beside@@YAHAEAY00$$CBH@Z"(ptr %m3)
  %t50 = mul nsw i32 %t49, 1000000
  %t51 = add nsw i32 %t45, %t50
  store i32 %t51, ptr %v82, align 4
  %t52 = load i32, ptr %v82, align 4
  %t53 = mul nsw i32 6, 100
  %t54 = add nsw i32 25, %t53
  %t55 = mul nsw i32 10, 10000
  %t56 = add nsw i32 %t54, %t55
  %t57 = load i16, ptr %v81, align 2
  %t58 = sext i16 %t57 to i32
  %t59 = add nsw i32 %t56, %t58
  %t60 = mul nsw i32 %t59, 3
  %t61 = add nsw i32 %t52, %t60
  ret i32 %t61
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

