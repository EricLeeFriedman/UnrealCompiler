target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count_two@@3HA" = dso_local global i32 4, align 4

@"?count_one@@3HA" = dso_local global i32 1, align 4

@"?sizes@@3HA" = dso_local global i32 4, align 4

@"?values@@3HA" = dso_local global i32 4, align 4

@"?after@@3HA" = dso_local global i32 4, align 4

@"?made@@3HA" = dso_local global i32 3, align 4

@"?made_none@@3HA" = dso_local global i32 1, align 4

@"?member@@3HA" = dso_local global i32 4, align 4

@"?given@@3HA" = dso_local global i32 8, align 4

@"?defaulted@@3HA" = dso_local global i32 1, align 4

@"?bound_ref@@3HA" = dso_local global i32 4, align 4

@"?bound_fixed@@3HA" = dso_local global i32 8, align 4

@"?bound_held@@3HA" = dso_local global i32 1, align 4

@"?sized@@3HA" = dso_local global i32 4, align 4

@"?const_sized@@3HA" = dso_local global i32 4, align 4

@"?not_sized@@3HA" = dso_local global i32 1, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v128 = alloca [4 x i8], align 4
  %v129 = alloca [2 x i8], align 2
  %v130 = alloca i32, align 4
  %v131 = alloca i32, align 4
  store i32 0, ptr %v128, align 4
  store i16 0, ptr %v129, align 2
  %t0 = load i32, ptr @"?count_two@@3HA", align 4
  %t1 = load i32, ptr @"?count_one@@3HA", align 4
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?sizes@@3HA", align 4
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?values@@3HA", align 4
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?after@@3HA", align 4
  %t11 = mul nsw i32 10000, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?made@@3HA", align 4
  %t14 = mul nsw i32 100000, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr @"?made_none@@3HA", align 4
  %t17 = mul nsw i32 1000000, %t16
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v130, align 4
  %t19 = load i32, ptr @"?member@@3HA", align 4
  %t20 = load i32, ptr @"?given@@3HA", align 4
  %t21 = mul nsw i32 10, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr @"?defaulted@@3HA", align 4
  %t24 = mul nsw i32 100, %t23
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr @"?bound_ref@@3HA", align 4
  %t27 = mul nsw i32 1000, %t26
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr @"?bound_fixed@@3HA", align 4
  %t30 = mul nsw i32 10000, %t29
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr @"?bound_held@@3HA", align 4
  %t33 = mul nsw i32 100000, %t32
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr @"?sized@@3HA", align 4
  %t36 = load i32, ptr @"?const_sized@@3HA", align 4
  %t37 = add nsw i32 %t35, %t36
  %t38 = load i32, ptr @"?not_sized@@3HA", align 4
  %t39 = add nsw i32 %t37, %t38
  %t40 = mul nsw i32 1000000, %t39
  %t41 = add nsw i32 %t34, %t40
  store i32 %t41, ptr %v131, align 4
  %t42 = load i32, ptr %v130, align 4
  %t43 = load i32, ptr %v131, align 4
  %t44 = mul nsw i32 3, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = call i32 @"??$ask@UHeld@@@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  %t48 = call i64 @"?size@?$View@H@@QEAA@XZ"(ptr %v128)
  %t49 = call i64 @"?size@?$View@F@@QEBA@XZ"(ptr %v129)
  %t50 = add i64 %t48, %t49
  %t51 = trunc i64 %t50 to i32
  %t52 = add nsw i32 %t47, %t51
  %t53 = sext i32 %t52 to i64
  %t54 = add i64 %t53, 4
  %t55 = trunc i64 %t54 to i32
  ret i32 %t55
}

define linkonce_odr dso_local i32 @"??$ask@UHeld@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$ask@UHeld@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$View@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"??$call@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z"(ptr @"?pass@?$View@H@@2V<lambda_1>@01@B", ptr %t0)
  ret i64 %t1
}

$"?size@?$View@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$View@F@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"??$call@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z"(ptr @"?pass@?$View@F@@2V<lambda_1>@01@B", ptr %t0)
  ret i64 %t1
}

$"?size@?$View@F@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$call@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  store ptr %a1, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = load ptr, ptr %v94, align 8
  %t2 = call i64 @"??$call_impl@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z"(ptr %t1, ptr %t0)
  ret i64 %t2
}

$"??$call@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$call@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v94, align 8
  store ptr %a1, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = load ptr, ptr %v94, align 8
  %t2 = call i64 @"??$call_impl@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z"(ptr %t1, ptr %t0)
  ret i64 %t2
}

$"??$call@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z" = comdat any

define internal i64 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = add i64 4, 0
  ret i64 %t0
}

define internal i64 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i64 @"lambda.3"(ptr @"?size_of@?$View@H@@2V<lambda_1>@01@B", ptr %t0)
  ret i64 %t1
}

define linkonce_odr dso_local i64 @"??$call_impl@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load ptr, ptr %v89, align 8
  %t2 = call i64 @"lambda.1"(ptr %t0, ptr %t1)
  ret i64 %t2
}

$"??$call_impl@AEBV<lambda_1>@pass@?$View@H@@H@@YA_KAEBV<lambda_1>@pass@?$View@H@@AEAH@Z" = comdat any

define internal i64 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = add i64 2, 0
  ret i64 %t0
}

define internal i64 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i64 @"lambda.7"(ptr @"?size_of@?$View@F@@2V<lambda_1>@01@B", ptr %t0)
  ret i64 %t1
}

define linkonce_odr dso_local i64 @"??$call_impl@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load ptr, ptr %v89, align 8
  %t2 = call i64 @"lambda.5"(ptr %t0, ptr %t1)
  ret i64 %t2
}

$"??$call_impl@AEBV<lambda_1>@pass@?$View@F@@$$CBF@@YA_KAEBV<lambda_1>@pass@?$View@F@@AEBF@Z" = comdat any

@"?pass@?$View@H@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?pass@?$View@H@@2V<lambda_1>@01@B" = comdat any

@"?pass@?$View@F@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?pass@?$View@F@@2V<lambda_1>@01@B" = comdat any

@"?size_of@?$View@H@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?size_of@?$View@H@@2V<lambda_1>@01@B" = comdat any

@"?size_of@?$View@F@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?size_of@?$View@F@@2V<lambda_1>@01@B" = comdat any

