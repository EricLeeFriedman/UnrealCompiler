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
  %t0 = trunc i32 5 to i8
  %t1 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr @"?b@@3UBits@@A", align 1
  %t6 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t7 = trunc i8 %t6 to i3
  %t8 = zext i3 %t7 to i32
  %t9 = trunc i32 %t8 to i16
  store i16 %t9, ptr %v81, align 2
  %t10 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t11 = trunc i8 %t10 to i3
  %t12 = zext i3 %t11 to i32
  %t13 = call i32 @"?number@@YAHH@Z"(i32 %t12)
  %t14 = getelementptr inbounds i8, ptr @"?b@@3UBits@@A", i64 8
  %t15 = load i24, ptr %t14, align 1
  %t16 = trunc i24 %t15 to i20
  %t17 = sext i20 %t16 to i32
  %t18 = sext i32 %t17 to i64
  %t19 = call i8 @"?longs@@YAD_J@Z"(i64 %t18)
  %t20 = sext i8 %t19 to i32
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t13, %t21
  %t23 = getelementptr inbounds i8, ptr @"?b@@3UBits@@A", i64 16
  %t24 = load i32, ptr %t23, align 1
  %t25 = call i8 @"?whole@@YADI@Z"(i32 %t24)
  %t26 = sext i8 %t25 to i32
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t22, %t27
  %t29 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t30 = trunc i8 %t29 to i3
  %t31 = zext i3 %t30 to i32
  store i32 %t31, ptr %m0, align 4
  %t32 = call i32 @"?bound@@YAHAEBH@Z"(ptr %m0)
  %t33 = mul nsw i32 %t32, 1000
  %t34 = add nsw i32 %t28, %t33
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t35 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t36 = trunc i8 %t35 to i3
  %t37 = zext i3 %t36 to i32
  store i32 %t37, ptr %m1, align 4
  %t38 = call i32 @"?elements@@YAHAEAY01$$CBH@Z"(ptr %m1)
  %t39 = mul nsw i32 %t38, 10000
  %t40 = add nsw i32 %t34, %t39
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t41 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t42 = trunc i8 %t41 to i3
  %t43 = zext i3 %t42 to i32
  store i32 %t43, ptr %m2, align 4
  %t44 = call i32 @"?any@@YAHAEAY0A@$$CBH@Z"(ptr %m2)
  %t45 = mul nsw i32 %t44, 100000
  %t46 = add nsw i32 %t40, %t45
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t47 = load i8, ptr @"?b@@3UBits@@A", align 1
  %t48 = trunc i8 %t47 to i3
  %t49 = zext i3 %t48 to i32
  store i32 %t49, ptr %m3, align 4
  %t50 = call i32 @"?beside@@YAHAEAY00$$CBH@Z"(ptr %m3)
  %t51 = mul nsw i32 %t50, 1000000
  %t52 = add nsw i32 %t46, %t51
  store i32 %t52, ptr %v82, align 4
  %t53 = load i32, ptr %v82, align 4
  %t54 = mul nsw i32 6, 100
  %t55 = add nsw i32 25, %t54
  %t56 = mul nsw i32 10, 10000
  %t57 = add nsw i32 %t55, %t56
  %t58 = load i16, ptr %v81, align 2
  %t59 = sext i16 %t58 to i32
  %t60 = add nsw i32 %t57, %t59
  %t61 = mul nsw i32 %t60, 3
  %t62 = add nsw i32 %t53, %t61
  ret i32 %t62
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

