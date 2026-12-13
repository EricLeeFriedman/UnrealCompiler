target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?GetStaticType@?$Shader@UPolicyA@@@@SAAEAUMeta@@XZ"() {
L0:
  ret ptr @"static.35.2"
}

define dso_local ptr @"?GetStaticType@?$Shader@UPolicyB@@@@SAAEAUMeta@@XZ"() {
L0:
  ret ptr @"static.38.3"
}

define dso_local ptr @"?GetStaticType@?$Shader@UPolicyC@@@@SAAEAUMeta@@XZ"() {
L0:
  ret ptr @"static.40.4"
}

define dso_local i32 @"?Twice@?$Shader@UPolicyC@@@@SAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul nsw i32 %t0, 20
  ret i32 %t1
}

define dso_local i32 @"?Member@?$Shader@UPolicyB@@@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %t0 = call ptr @"?GetStaticType@?$Shader@UPolicyA@@@@SAAEAUMeta@@XZ"()
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"?GetStaticType@?$Shader@UPolicyB@@@@SAAEAUMeta@@XZ"()
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 10, %t5
  %t7 = add nsw i32 %t2, %t6
  %t8 = call ptr @"?GetStaticType@?$Shader@UPolicyC@@@@SAAEAUMeta@@XZ"()
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t7, %t11
  %t13 = call ptr @"?GetStaticType@?$Shader@UPolicyA@@@@SAAEAUMeta@@XZ"()
  %t14 = load ptr, ptr %t13, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 2
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i16, ptr %t17, align 2
  %t19 = zext i16 %t18 to i32
  %t20 = add nsw i32 %t12, %t19
  %t21 = call ptr @"?GetStaticType@?$Shader@UPolicyC@@@@SAAEAUMeta@@XZ"()
  %t22 = load ptr, ptr %t21, align 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 2
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i16, ptr %t25, align 2
  %t27 = zext i16 %t26 to i32
  %t28 = add nsw i32 %t20, %t27
  %t29 = call i32 @"?Twice@?$Shader@UPolicyA@@@@SAHH@Z"(i32 1)
  %t30 = call i32 @"?Twice@?$Shader@UPolicyC@@@@SAHH@Z"(i32 1)
  %t31 = add nsw i32 %t29, %t30
  %t32 = mul nsw i32 1000, %t31
  %t33 = add nsw i32 %t28, %t32
  %t34 = call i32 @"?Member@?$Shader@UPolicyA@@@@QEBAHH@Z"(ptr %v46, i32 1)
  %t35 = call i32 @"?Member@?$Shader@UPolicyB@@@@QEBAHH@Z"(ptr %v47, i32 1)
  %t36 = add nsw i32 %t34, %t35
  %t37 = mul nsw i32 100000, %t36
  %t38 = add nsw i32 %t33, %t37
  ret i32 %t38
}

define linkonce_odr dso_local i32 @"?Twice@?$Shader@UPolicyA@@@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?Twice@?$Shader@UPolicyA@@@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Member@?$Shader@UPolicyA@@@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Member@?$Shader@UPolicyA@@@@QEBAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i16] [i16 65, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 66, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i16] [i16 67, i16 0], align 2

@"static.35.2" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"static.38.3" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"static.40.4" = internal global <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

