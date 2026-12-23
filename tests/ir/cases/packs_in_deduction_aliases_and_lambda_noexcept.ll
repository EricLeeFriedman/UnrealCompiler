target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sum_as_common@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?deref@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?deref_t@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?own_constant@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i8, align 1
  store ptr %a0, ptr %v82, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v83, align 1
  ret i32 1
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i8, align 1
  store ptr %a0, ptr %v82, align 8
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v83, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v112 = alloca i32, align 4
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca i32, align 4
  %v118 = alloca [1 x i8], align 1
  store i32 1, ptr %v112, align 4
  store i32 2, ptr %v113, align 4
  store i32 0, ptr %v114, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v114, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v114, align 4
  br label %L2
L2:
  br i1 true, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v114, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v114, align 4
  br label %L4
L4:
  store i8 99, ptr %m0, align 1
  store i32 2, ptr %m1, align 4
  %t4 = call i32 @"??$made_from_pack@AEAHJD@@YAHAEAH$$QEAJ$$QEAD@Z"(ptr %v112, ptr %m1, ptr %m0)
  %t5 = mul nsw i32 %t4, 4
  %t6 = load i32, ptr %v114, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v114, align 4
  br i1 true, label %L5, label %L6
L5:
  %t8 = load i32, ptr %v114, align 4
  %t9 = add nsw i32 %t8, 16
  store i32 %t9, ptr %v114, align 4
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v114, align 4
  %t11 = add nsw i32 %t10, 32
  store i32 %t11, ptr %v114, align 4
  br label %L8
L8:
  %t12 = xor i1 false, true
  br i1 %t12, label %L9, label %L10
L9:
  %t13 = load i32, ptr %v114, align 4
  %t14 = add nsw i32 %t13, 64
  store i32 %t14, ptr %v114, align 4
  br label %L10
L10:
  br i1 true, label %L11, label %L12
L11:
  %t15 = xor i1 false, true
  br label %L12
L12:
  %t16 = phi i1 [ false, %L10 ], [ %t15, %L11 ]
  br i1 %t16, label %L13, label %L14
L13:
  %t17 = load i32, ptr %v114, align 4
  %t18 = add nsw i32 %t17, 128
  store i32 %t18, ptr %v114, align 4
  br label %L14
L14:
  %t19 = call zeroext i1 (...) @"??$has_common@UA@@UB@@@@YA_NZZ"(ptr null)
  %t20 = xor i1 %t19, true
  br i1 %t20, label %L15, label %L16
L15:
  %t21 = load i32, ptr %v114, align 4
  %t22 = add nsw i32 %t21, 256
  store i32 %t22, ptr %v114, align 4
  br label %L16
L16:
  store i32 0, ptr %v117, align 4
  %t23 = call i32 @"lambda.1"(ptr @"?own_constant@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v112)
  %t24 = mul nsw i32 %t23, 512
  %t25 = call i32 @"lambda.2"(ptr @"?own_constant@@3V<lambda_1>@0?A0x74C3D617@@B", ptr %v117)
  %t26 = mul nsw i32 %t25, 1024
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v114, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v114, align 4
  %t30 = call i32 @"?use@?$Holder@H@@QEBAHXZ"(ptr %v118)
  %t31 = mul nsw i32 %t30, 4096
  %t32 = load i32, ptr %v114, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v114, align 4
  br i1 true, label %L17, label %L18
L17:
  %t34 = load i32, ptr %v114, align 4
  %t35 = add nsw i32 %t34, 3
  store i32 %t35, ptr %v114, align 4
  br label %L18
L18:
  %t36 = call zeroext i1 @"??$quiet_pair@HH@@YA_NHH@Z"(i32 1, i32 2)
  br i1 %t36, label %L19, label %L20
L19:
  %t37 = call zeroext i1 @"??$loud_pair@HH@@YA_NHH@Z"(i32 1, i32 2)
  %t38 = xor i1 %t37, true
  br label %L20
L20:
  %t39 = phi i1 [ false, %L18 ], [ %t38, %L19 ]
  br i1 %t39, label %L21, label %L22
L21:
  %t40 = load i32, ptr %v114, align 4
  %t41 = add nsw i32 %t40, 5
  store i32 %t41, ptr %v114, align 4
  br label %L22
L22:
  %t42 = load i32, ptr %v114, align 4
  %t43 = srem i32 %t42, 251
  ret i32 %t43
}

define linkonce_odr dso_local i32 @"??$made_from_pack@AEAHJD@@YAHAEAH$$QEAJ$$QEAD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v120 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v120, align 8
  store ptr %a1, ptr %v121, align 8
  store ptr %a2, ptr %v122, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v122, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = call ptr @"??0?$Vals@HJD@@QEAA@HJD@Z"(ptr %v42, i32 %t1, i32 %t3, i8 %t5)
  %t7 = load i32, ptr %v42, align 4
  ret i32 %t7
}

$"??$made_from_pack@AEAHJD@@YAHAEAH$$QEAJ$$QEAD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$has_common@UA@@UB@@@@YA_NZZ"(...) comdat {
L0:
  ret i1 false
}

$"??$has_common@UA@@UB@@@@YA_NZZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  store i32 %a1, ptr %v90, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = load i32, ptr %v90, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?use@?$Holder@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.3"(ptr @"?add@?$Holder@H@@2V<lambda_1>@01@B", i32 3, i32 4)
  ret i32 %t0
}

$"?use@?$Holder@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$quiet_pair@HH@@YA_NHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v120, align 4
  store i32 %a1, ptr %v121, align 4
  ret i1 true
}

$"??$quiet_pair@HH@@YA_NHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$loud_pair@HH@@YA_NHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v120, align 4
  store i32 %a1, ptr %v121, align 4
  ret i1 false
}

$"??$loud_pair@HH@@YA_NHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vals@HJD@@QEAA@HJD@Z"(ptr %this, i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v120, align 4
  store i32 %a1, ptr %v121, align 4
  store i8 %a2, ptr %v122, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 3 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Vals@HJD@@QEAA@HJD@Z" = comdat any

@"?add@?$Holder@H@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?add@?$Holder@H@@2V<lambda_1>@01@B" = comdat any

