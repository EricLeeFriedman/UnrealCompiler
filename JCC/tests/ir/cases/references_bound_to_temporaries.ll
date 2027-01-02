target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?g1@@3HA" = comdat any

@"?g1@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El1@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l1@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__El1@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l1@@3V<lambda_1>@0@A" = comdat any

@"?l1@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El2@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?g1@@3HA", ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l2@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

$"??__El2@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l2@@3V<lambda_1>@0@A" = comdat any

@"?l2@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

@"?l3@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?l3@@3V<lambda_1>@0@A" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v48, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v49, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El4@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i8 97, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l4@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

$"??__El4@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l4@@3V<lambda_1>@0@A" = comdat any

@"?l4@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__El5@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 2, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l5@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__El5@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l5@@3V<lambda_1>@0@A" = comdat any

@"?l5@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal double @"lambda.4"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

define linkonce_odr dso_local void @"??__El6@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  store double 0x4000000000000000, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l6@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 8, i1 false)
  ret void
}

$"??__El6@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?l6@@3V<lambda_1>@0@A" = comdat any

@"?l6@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define dso_local i64 @"?c_0@@YA_KXZ"() {
L0:
  %v87 = alloca i64, align 8
  store i64 4867273535672201796, ptr %v87, align 8
  %t0 = load i64, ptr %v87, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_1@@YA_KXZ"() {
L0:
  %v91 = alloca i64, align 8
  store i64 2456866630737693516, ptr %v91, align 8
  %t0 = load i64, ptr %v91, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_2@@YA_KXZ"() {
L0:
  %v95 = alloca i64, align 8
  store i64 9431944528789517044, ptr %v95, align 8
  %t0 = load i64, ptr %v95, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_3@@YA_KXZ"() {
L0:
  %v99 = alloca i64, align 8
  store i64 4867273535672201796, ptr %v99, align 8
  %t0 = load i64, ptr %v99, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_4@@YA_KXZ"() {
L0:
  %v103 = alloca i64, align 8
  store i64 2456866630737693516, ptr %v103, align 8
  %t0 = load i64, ptr %v103, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_5@@YA_KXZ"() {
L0:
  %v107 = alloca i64, align 8
  store i64 9431944528789517044, ptr %v107, align 8
  %t0 = load i64, ptr %v107, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_6@@YA_KXZ"() {
L0:
  %v111 = alloca i64, align 8
  store i64 4867273535672201796, ptr %v111, align 8
  %t0 = load i64, ptr %v111, align 8
  ret i64 %t0
}

define dso_local i64 @"?c_7@@YA_KXZ"() {
L0:
  %v115 = alloca i64, align 8
  store i64 6564, ptr %v115, align 8
  %t0 = load i64, ptr %v115, align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v117 = alloca i64, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v117, align 8
  %t1 = load i64, ptr %v117, align 8
  %t2 = sext i32 31 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = call i64 @"?c_0@@YA_KXZ"()
  %t5 = add i64 %t3, %t4
  store i64 %t5, ptr %v117, align 8
  %t6 = load i64, ptr %v117, align 8
  %t7 = sext i32 31 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = call i64 @"?c_1@@YA_KXZ"()
  %t10 = add i64 %t8, %t9
  store i64 %t10, ptr %v117, align 8
  %t11 = load i64, ptr %v117, align 8
  %t12 = sext i32 31 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = call i64 @"?c_2@@YA_KXZ"()
  %t15 = add i64 %t13, %t14
  store i64 %t15, ptr %v117, align 8
  %t16 = load i64, ptr %v117, align 8
  %t17 = sext i32 31 to i64
  %t18 = mul i64 %t16, %t17
  %t19 = call i64 @"?c_3@@YA_KXZ"()
  %t20 = add i64 %t18, %t19
  store i64 %t20, ptr %v117, align 8
  %t21 = load i64, ptr %v117, align 8
  %t22 = sext i32 31 to i64
  %t23 = mul i64 %t21, %t22
  %t24 = call i64 @"?c_4@@YA_KXZ"()
  %t25 = add i64 %t23, %t24
  store i64 %t25, ptr %v117, align 8
  %t26 = load i64, ptr %v117, align 8
  %t27 = sext i32 31 to i64
  %t28 = mul i64 %t26, %t27
  %t29 = call i64 @"?c_5@@YA_KXZ"()
  %t30 = add i64 %t28, %t29
  store i64 %t30, ptr %v117, align 8
  %t31 = load i64, ptr %v117, align 8
  %t32 = sext i32 31 to i64
  %t33 = mul i64 %t31, %t32
  %t34 = call i64 @"?c_6@@YA_KXZ"()
  %t35 = add i64 %t33, %t34
  store i64 %t35, ptr %v117, align 8
  %t36 = load i64, ptr %v117, align 8
  %t37 = sext i32 31 to i64
  %t38 = mul i64 %t36, %t37
  %t39 = call i64 @"?c_7@@YA_KXZ"()
  %t40 = add i64 %t38, %t39
  store i64 %t40, ptr %v117, align 8
  %t41 = load i64, ptr %v117, align 8
  %t42 = sext i32 100003 to i64
  %t43 = urem i64 %t41, %t42
  %t44 = trunc i64 %t43 to i32
  ret i32 %t44
}

@llvm.global_ctors = appending global [5 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__El1@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l1@@3V<lambda_1>@0@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__El2@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l2@@3V<lambda_1>@0@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__El4@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l4@@3V<lambda_1>@0@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__El5@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l5@@3V<lambda_1>@0@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__El6@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?l6@@3V<lambda_1>@0@A" }]

@llvm.used = appending global [5 x ptr] [ptr @"?l1@@3V<lambda_1>@0@A", ptr @"?l2@@3V<lambda_1>@0@A", ptr @"?l4@@3V<lambda_1>@0@A", ptr @"?l5@@3V<lambda_1>@0@A", ptr @"?l6@@3V<lambda_1>@0@A"], section "llvm.metadata"

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

