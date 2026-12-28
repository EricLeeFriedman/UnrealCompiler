target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t4@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t5@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t6@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?t7@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?t8@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 9
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?t9@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?t10@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?t11@@YAHXZ"()
  %t33 = mul nsw i32 %t32, 12
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?t12@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 13
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"?t14@@YAHXZ"()
  %t39 = mul nsw i32 %t38, 14
  %t40 = add nsw i32 %t37, %t39
  %t41 = call i32 @"?t15@@YAHXZ"()
  %t42 = mul nsw i32 %t41, 15
  %t43 = add nsw i32 %t40, %t42
  %t44 = call i32 @"?t16@@YAHXZ"()
  %t45 = mul nsw i32 %t44, 16
  %t46 = add nsw i32 %t43, %t45
  %t47 = call i32 @"?t17@@YAHXZ"()
  %t48 = mul nsw i32 %t47, 17
  %t49 = add nsw i32 %t46, %t48
  ret i32 %t49
}

define internal i32 @"?t0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f0@@YAJXZ"()
  ret i32 %t0
}

define internal i32 @"?t1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f2@@YAHUCI@@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"?t3@@YAHXZ"() {
L0:
  %t0 = call double @"?f3@@YANXZ"()
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define internal i32 @"?t4@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f4@@YAPEBDXZ"()
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?f5@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal i32 @"?t6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"?f6@@YA?AUB@@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"?t7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?f7@@YA?AUZ@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal i32 @"?t8@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?f8@@YA_NXZ"()
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define internal i32 @"?t9@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f9@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"?t10@@YAHXZ"() {
L0:
  %t0 = call ptr @"?f10@@YAAEBHXZ"()
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f11@@YAH$$QEAUCI@@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"?f12@@YA?AUB@@$$QEAUCB@@@Z"(ptr %m0)
  store i32 %t0, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  ret i32 %t1
}

define internal i32 @"?t14@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f14@@YAJXZ"()
  ret i32 %t0
}

define internal i32 @"?t15@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i16 @"?f15@@YAFUCI@@@Z"(i8 %t0)
  %t2 = sext i16 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call double @"?f16@@YANUCR@@@Z"(i32 %t0)
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t17@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"?f17@@YAPEBXUCP@@@Z"(i8 %t0)
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  ret i32 %t3
}

define internal i32 @"?f0@@YAJXZ"() {
L0:
  %v54 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BCI@@QEGBAHXZ"(ptr %v54)
  ret i32 %t0
}

define internal i32 @"?f1@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BCI@@QEGBAHXZ"(ptr %v57)
  ret i32 %t0
}

define internal i32 @"?f2@@YAHUCI@@@Z"(i8 %a0) {
L0:
  %v59 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v59, align 1
  %t0 = call i32 @"??BCI@@QEGBAHXZ"(ptr %v59)
  ret i32 %t0
}

define internal double @"?f3@@YANXZ"() {
L0:
  %v63 = alloca [1 x i8], align 1
  %t0 = call double @"??BCD@@QEGBANXZ"(ptr %v63)
  ret double %t0
}

define internal ptr @"?f4@@YAPEBDXZ"() {
L0:
  %v66 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BCP@@QEGBAPEBDXZ"(ptr %v66)
  ret ptr %t0
}

define internal void @"?f5@@YA?AUW@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v69 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0W@@QEAA@$$QEAUCI@@@Z"(ptr %ret, ptr %v69)
  ret void
}

define internal i32 @"?f6@@YA?AUB@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v72 = alloca [1 x i8], align 1
  call void @"??BCB@@QEHAA?AUB@@XZ"(ptr %v72, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define internal void @"?f7@@YA?AUZ@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %v75 = alloca [1 x i8], align 1
  call void @"??BCZ@@QEHAA?AUZ@@XZ"(ptr %v75, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

define internal zeroext i1 @"?f8@@YA_NXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BCI@@QEGBAHXZ"(ptr %v78)
  %t1 = icmp eq i32 %t0, 6
  ret i1 %t1
}

define internal i32 @"?f9@@YAHXZ"() {
L0:
  %v81 = alloca [4 x i8], align 4
  %t0 = call ptr @"??BCR@@QEGBAAEBHXZ"(ptr %v81)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal ptr @"?f10@@YAAEBHXZ"() {
L0:
  %t0 = call ptr @"??BCR@@QEGBAAEBHXZ"(ptr @"static.84.0")
  ret ptr %t0
}

define internal i32 @"?f11@@YAH$$QEAUCI@@@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = call i32 @"??BCI@@QEGBAHXZ"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?f12@@YA?AUB@@$$QEAUCB@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  call void @"??BCB@@QEHAA?AUB@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"?f14@@YAJXZ"() {
L0:
  %v100 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BMB@@QEGAAHXZ"(ptr %v100)
  ret i32 %t0
}

define internal i16 @"?f15@@YAFUCI@@@Z"(i8 %a0) {
L0:
  %v102 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v102, align 1
  %t0 = call i32 @"??BCI@@QEGBAHXZ"(ptr %v102)
  %t1 = trunc i32 %t0 to i16
  ret i16 %t1
}

define internal double @"?f16@@YANUCR@@@Z"(i32 %a0) {
L0:
  %v105 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v105, align 4
  %t0 = call ptr @"??BCR@@QEGBAAEBHXZ"(ptr %v105)
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to double
  ret double %t2
}

define internal ptr @"?f17@@YAPEBXUCP@@@Z"(i8 %a0) {
L0:
  %v108 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v108, align 1
  %t0 = call ptr @"??BCP@@QEGBAPEBDXZ"(ptr %v108)
  ret ptr %t0
}

define linkonce_odr dso_local i32 @"??BCI@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BCI@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local double @"??BCD@@QEGBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 5 to double
  ret double %t0
}

$"??BCD@@QEGBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??BCP@@QEGBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.0
}

$"??BCP@@QEGBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@$$QEAUCI@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0W@@QEAA@$$QEAUCI@@@Z" = comdat any

define linkonce_odr dso_local void @"??BCB@@QEHAA?AUB@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 8, ptr %ret, align 4
  ret void
}

$"??BCB@@QEHAA?AUB@@XZ" = comdat any

define linkonce_odr dso_local void @"??BCZ@@QEHAA?AUZ@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Z@@QEAA@H@Z"(ptr %ret, i32 2)
  ret void
}

$"??BCZ@@QEHAA?AUZ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BCR@@QEGBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?a@?1???BCR@@QEGBAAEBHXZ@4HA"
}

$"??BCR@@QEGBAAEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BMB@@QEGAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BMB@@QEGAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Z@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Z@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@"static.84.0" = internal global [4 x i8] zeroinitializer, align 4

$"?a@?1???BCR@@QEGBAAEBHXZ@4HA" = comdat any

@"?a@?1???BCR@@QEGBAAEBHXZ@4HA" = linkonce_odr dso_local global i32 5, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

