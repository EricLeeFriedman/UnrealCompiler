target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of@@YAHHUEx@@@Z"(i32 %a0, i8 %a1) {
L0:
  %v132 = alloca i32, align 4
  %v133 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v132, align 4
  store i8 %a1, ptr %v133, align 1
  ret i32 1
}

define dso_local i32 @"?of@@YAHFUIm@@@Z"(i16 %a0, i8 %a1) {
L0:
  %v135 = alloca i16, align 2
  %v136 = alloca [1 x i8], align 1
  store i16 %a0, ptr %v135, align 2
  store i8 %a1, ptr %v136, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v156 = alloca i32, align 4
  %v157 = alloca [6 x i32], align 4
  %v158 = alloca i32, align 4
  %t0 = call i32 @"??$made@UOne@@$$V@@YAHXZ"()
  %t1 = call i32 @"??$made@UOne@@HH@@YAHHH@Z"(i32 1, i32 2)
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$made@UOne@@H@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$made@UOne@@PEAH@@YAHPEAH@Z"(ptr %v156)
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v156, align 4
  %t10 = load i32, ptr %v156, align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = call i32 @"??$listed@U?$Pick@H$02@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 1, i32 0)
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"??$listed@U?$Pick@H$00@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 1, i32 0)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$listed@UPlain@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 1, i32 0)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"??$listed@UPlain@@_JW4Kind@@@@YAH_JW4Kind@@@Z"(i64 1, i32 0)
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v156, align 4
  %t20 = load i32, ptr %v156, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"??$from_void@UAny@@X@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"??$from_void@XX@@YAHXZ"()
  %t25 = mul nsw i32 2, %t24
  %t26 = add nsw i32 %t23, %t25
  %t27 = call i32 @"??$from_void@UAny@@H@@YAHXZ"()
  %t28 = mul nsw i32 4, %t27
  %t29 = add nsw i32 %t26, %t28
  store i32 %t29, ptr %v156, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t30 = call i32 @"??$asked@UDbl@@@@YAHAEBUDbl@@@Z"(ptr %m0)
  store i32 %t30, ptr %v157, align 4
  %t31 = getelementptr inbounds i8, ptr %v157, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t32 = call i32 @"??$asked@UHalf@@@@YAHAEBUHalf@@@Z"(ptr %m1)
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v157, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t34 = call i32 @"??$asked@UBoth@@@@YAHAEBUBoth@@@Z"(ptr %m2)
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v157, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 1, ptr %m3, align 4
  %t36 = call i32 @"??$asked@UNum@@@@YAHAEBUNum@@@Z"(ptr %m3)
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v157, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 1, ptr %m4, align 4
  %t38 = call i32 @"??$asked@UTruth@@@@YAHAEBUTruth@@@Z"(ptr %m4)
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v157, i64 20
  %t40 = call i32 @"??$asked@UNone@@@@YAHAEBUNone@@@Z"(ptr %m5)
  store i32 %t40, ptr %t39, align 4
  store ptr %v157, ptr %m6, align 8
  %t41 = getelementptr inbounds i8, ptr %v157, i64 24
  store ptr %t41, ptr %m7, align 8
  br label %L1
L1:
  %t42 = load ptr, ptr %m6, align 8
  %t43 = load ptr, ptr %m7, align 8
  %t44 = icmp ne ptr %t42, %t43
  br i1 %t44, label %L2, label %L4
L2:
  %t45 = load ptr, ptr %m6, align 8
  %t46 = load i32, ptr %t45, align 4
  store i32 %t46, ptr %v158, align 4
  %t47 = load i32, ptr %v156, align 4
  %t48 = mul nsw i32 %t47, 7
  %t49 = load i32, ptr %v158, align 4
  %t50 = add nsw i32 %t48, %t49
  store i32 %t50, ptr %v156, align 4
  br label %L3
L3:
  %t51 = load ptr, ptr %m6, align 8
  %t52 = getelementptr inbounds i8, ptr %t51, i64 4
  store ptr %t52, ptr %m6, align 8
  br label %L1
L4:
  %t53 = load i32, ptr %v156, align 4
  %t54 = srem i32 %t53, 100000
  %t55 = call i32 @"??$ranked@H@@YAHXZ"()
  %t56 = add nsw i32 %t54, %t55
  store i32 %t56, ptr %v156, align 4
  %t57 = load i32, ptr %v156, align 4
  ret i32 %t57
}

define linkonce_odr dso_local i32 @"??$made@UOne@@$$V@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$made@UOne@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UOne@@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  ret i32 0
}

$"??$made@UOne@@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made@UOne@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v160 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  %t0 = load i32, ptr %v160, align 4
  %t1 = call ptr @"??0One@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$made@UOne@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$made@UOne@@PEAH@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v160 = alloca ptr, align 8
  store ptr %a0, ptr %v160, align 8
  ret i32 0
}

$"??$made@UOne@@PEAH@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@U?$Pick@H$02@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  ret i32 9
}

$"??$listed@U?$Pick@H$02@@HW4Kind@@@@YAHHW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@U?$Pick@H$00@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  %v94 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  %t0 = load i32, ptr %v160, align 4
  %t1 = load i32, ptr %v161, align 4
  %t2 = call ptr @"??$?0HW4Kind@@@?$Pick@H$00@@QEAA@HW4Kind@@@Z"(ptr %v94, i32 %t0, i32 %t1)
  %t3 = load i32, ptr %v94, align 4
  ret i32 %t3
}

$"??$listed@U?$Pick@H$00@@HW4Kind@@@@YAHHW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@UPlain@@HW4Kind@@@@YAHHW4Kind@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  ret i32 9
}

$"??$listed@UPlain@@HW4Kind@@@@YAHHW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@UPlain@@_JW4Kind@@@@YAH_JW4Kind@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i64, align 8
  %v161 = alloca i32, align 4
  %v94 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v160, align 8
  store i32 %a1, ptr %v161, align 4
  %t0 = load i64, ptr %v160, align 8
  %t1 = load i32, ptr %v161, align 4
  %t2 = call ptr @"??0Plain@@QEAA@_JW4Kind@@@Z"(ptr %v94, i64 %t0, i32 %t1)
  %t3 = load i32, ptr %v94, align 4
  ret i32 %t3
}

$"??$listed@UPlain@@_JW4Kind@@@@YAH_JW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$from_void@UAny@@X@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$from_void@UAny@@X@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_void@XX@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$from_void@XX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_void@UAny@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$from_void@UAny@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UDbl@@@@YAHAEBUDbl@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UDbl@@@@YAHAEBUDbl@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UHalf@@@@YAHAEBUHalf@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 false to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 false to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 false to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UHalf@@@@YAHAEBUHalf@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UBoth@@@@YAHAEBUBoth@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 true to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 true to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UBoth@@@@YAHAEBUBoth@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UNum@@@@YAHAEBUNum@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UNum@@@@YAHAEBUNum@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UTruth@@@@YAHAEBUTruth@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UTruth@@@@YAHAEBUTruth@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@UNone@@@@YAHAEBUNone@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca ptr, align 8
  %v99 = alloca [13 x i8], align 1
  %v108 = alloca i32, align 4
  %v109 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v99, i8 0, i64 13, i1 false)
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v99, align 1
  %t1 = getelementptr inbounds i8, ptr %v99, i64 1
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v99, i64 2
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v99, i64 3
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v99, i64 4
  %t8 = zext i1 true to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v99, i64 5
  %t10 = zext i1 true to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v99, i64 6
  %t12 = zext i1 true to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %v99, i64 7
  %t14 = zext i1 false to i8
  store i8 %t14, ptr %t13, align 1
  %t15 = getelementptr inbounds i8, ptr %v99, i64 8
  %t16 = zext i1 false to i8
  store i8 %t16, ptr %t15, align 1
  %t17 = getelementptr inbounds i8, ptr %v99, i64 9
  %t18 = zext i1 false to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %v99, i64 10
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %t19, align 1
  %t21 = getelementptr inbounds i8, ptr %v99, i64 11
  %t22 = zext i1 false to i8
  store i8 %t22, ptr %t21, align 1
  %t23 = getelementptr inbounds i8, ptr %v99, i64 12
  %t24 = zext i1 false to i8
  store i8 %t24, ptr %t23, align 1
  store i32 0, ptr %v108, align 4
  store ptr %v99, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %v99, i64 13
  store ptr %t25, ptr %m1, align 8
  br label %L1
L1:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = load ptr, ptr %m1, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L2, label %L4
L2:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = zext i1 %t31 to i8
  store i8 %t32, ptr %v109, align 1
  %t33 = load i32, ptr %v108, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i8, ptr %v109, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v108, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 1
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v108, align 4
  ret i32 %t41
}

$"??$asked@UNone@@@@YAHAEBUNone@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ranked@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$ranked@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0One@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0One@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HW4Kind@@@?$Pick@H$00@@QEAA@HW4Kind@@@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0HW4Kind@@@?$Pick@H$00@@QEAA@HW4Kind@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@_JW4Kind@@@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i64, align 8
  %v78 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v77, align 8
  store i32 %a1, ptr %v78, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@_JW4Kind@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

