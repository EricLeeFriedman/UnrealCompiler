target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gb@n1@@3UB@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?gT@n1@@3UTBR@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?gpv@n1@@3PEAXEA" = dso_local global ptr null, align 8

@"?gi@n1@@3PEAHEA" = dso_local global ptr null, align 8

define dso_local i32 @"?h@n0@@YAH$$QEAY03$$CBN@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  ret i32 2
}

define dso_local i32 @"?h@n0@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  ret i32 3
}

define dso_local i32 @"?o@n0@@YAHAEAY03$$CBH@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 2
}

define dso_local i32 @"?o@n0@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  ret i32 3
}

define dso_local i32 @"?f@n0@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

define dso_local i32 @"?f@n0@@YAHP6AXXZ@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 2
}

define dso_local i32 @"?q@n0@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

define dso_local i32 @"?q@n0@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

define dso_local i32 @"?r@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v32 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v32, align 1
  ret i32 1
}

define dso_local i32 @"?r@n0@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 2
}

define dso_local i32 @"?u@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v37 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v37, align 1
  ret i32 1
}

define dso_local i32 @"?u@n0@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 2
}

define dso_local i32 @"?x@n0@@YAHAEBQ6AHH@Z@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 1
}

define dso_local i32 @"?x@n0@@YAH$$QEAP6AHH@Z@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  ret i32 2
}

define dso_local i32 @"?y@n0@@YAHAEBQ6AHH@Z@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  ret i32 1
}

define dso_local i32 @"?y@n0@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  ret i32 2
}

define dso_local i32 @"?fh@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?fh@n0@@YAHD@Z"(i8 %a0) {
L0:
  %v59 = alloca i8, align 1
  store i8 %a0, ptr %v59, align 1
  ret i32 9
}

define dso_local i32 @"?fr@n0@@YAHA6AHH@Z@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?fr@n0@@YAH$$Q6AHD@ZH@Z"(ptr %a0, i32 %a1) {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 %a1, ptr %v66, align 4
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call i32 %t0(i8 97)
  ret i32 %t1
}

define dso_local i32 @"?m2@n0@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  ret i32 3
}

define dso_local ptr @"??BTBR@n1@@QEAAAEAUB@1@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gb@n1@@3UB@1@A"
}

define dso_local i32 @"?a@n1@@YAH$$QEAPEBX@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  ret i32 2
}

define dso_local i32 @"?b@n1@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  ret i32 1
}

define dso_local i32 @"?b@n1@@YAH$$QEAPEBX@Z"(ptr %a0) {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  ret i32 2
}

define dso_local i32 @"?c@n1@@YAH$$QEAPEBH@Z"(ptr %a0) {
L0:
  %v101 = alloca ptr, align 8
  store ptr %a0, ptr %v101, align 8
  ret i32 2
}

define dso_local i32 @"?d@n1@@YAH$$QEAUB@1@@Z"(ptr %a0) {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  ret i32 1
}

define dso_local i32 @"?d@n1@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v105 = alloca ptr, align 8
  store ptr %a0, ptr %v105, align 8
  ret i32 2
}

define dso_local i32 @"?e@n1@@YAH$$QEAUB@1@@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  ret i32 1
}

define dso_local i32 @"?e@n1@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  ret i32 2
}

define dso_local i32 @"?e@n1@@YAH$$QEAPEBX@Z"(ptr %a0) {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca i32, align 4
  store i32 7, ptr %v121, align 4
  %t0 = call i32 @"?t2@n0@@YAHXZ"()
  %t1 = load i32, ptr %v121, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v121, align 4
  %t3 = call i32 @"?t7@n0@@YAHXZ"()
  %t4 = load i32, ptr %v121, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v121, align 4
  %t6 = call i32 @"?t8@n0@@YAHXZ"()
  %t7 = load i32, ptr %v121, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v121, align 4
  %t9 = call i32 @"?t9@n0@@YAHXZ"()
  %t10 = load i32, ptr %v121, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v121, align 4
  %t12 = call i32 @"?t10@n0@@YAHXZ"()
  %t13 = load i32, ptr %v121, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v121, align 4
  %t15 = call i32 @"?t11@n0@@YAHXZ"()
  %t16 = load i32, ptr %v121, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v121, align 4
  %t18 = call i32 @"?t13@n0@@YAHXZ"()
  %t19 = load i32, ptr %v121, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v121, align 4
  %t21 = call i32 @"?t14@n0@@YAHXZ"()
  %t22 = load i32, ptr %v121, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v121, align 4
  %t24 = call i32 @"?t15@n0@@YAHXZ"()
  %t25 = load i32, ptr %v121, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v121, align 4
  %t27 = call i32 @"?t16@n0@@YAHXZ"()
  %t28 = load i32, ptr %v121, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v121, align 4
  %t30 = call i32 @"?t1@n1@@YAHXZ"()
  %t31 = load i32, ptr %v121, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v121, align 4
  %t33 = call i32 @"?t3@n1@@YAHXZ"()
  %t34 = load i32, ptr %v121, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v121, align 4
  %t36 = call i32 @"?t4@n1@@YAHXZ"()
  %t37 = load i32, ptr %v121, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v121, align 4
  %t39 = call i32 @"?t5@n1@@YAHXZ"()
  %t40 = load i32, ptr %v121, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v121, align 4
  %t42 = load i32, ptr %v121, align 4
  %t43 = and i32 %t42, 2147483647
  ret i32 %t43
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = call i32 @"?h@n0@@YAH$$QEAY03$$CBN@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v117 = alloca i32, align 4
  %v118 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  store i32 %a1, ptr %v118, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v118, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?o@n0@@YAH$$QEAH@Z"(ptr %m0)
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@n0@@YAHP6AXXZ@Z"(ptr @"lambda.0.invoke")
  ret i32 %t0
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?q@n0@@YAHPEBX@Z"(ptr @"lambda.1.invoke")
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?q@n0@@YAHP6AHXZ@Z"(ptr @"lambda.2.invoke")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?r@n0@@YAH_N@Z"(i1 zeroext true)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?r@n0@@YAHP6AHXZ@Z"(ptr @"lambda.4.invoke")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?u@n0@@YAHPEAX@Z"(ptr @"lambda.5.invoke")
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  ret i32 %t0
}

define internal i32 @"?t13@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  store ptr @"lambda.6.invoke", ptr %m1, align 8
  %t0 = call i32 @"?x@n0@@YAH$$QEAP6AHH@Z@Z"(ptr %m1)
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  ret i32 %t0
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  store ptr @"lambda.7.invoke", ptr %m1, align 8
  %t0 = call i32 @"?y@n0@@YAHAEBQ6AHH@Z@Z"(ptr %m1)
  ret i32 %t0
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?fr@n0@@YAHA6AHH@Z@Z"(ptr @"?fh@n0@@YAHH@Z")
  ret i32 %t0
}

define internal i32 @"?t16@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = call i32 @"?m2@n0@@YAHAEBN@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?gpv@n1@@3PEAXEA", align 8
  %t1 = call i32 @"??$a@X@n1@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?gi@n1@@3PEAHEA", align 8
  %t1 = call i32 @"??$c@H@n1@@YAHPEBH@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BTBR@n1@@QEAAAEAUB@1@XZ"(ptr @"?gT@n1@@3UTBR@1@A")
  %t1 = call i32 @"?d@n1@@YAHAEAUB@1@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BTBR@n1@@QEAAAEAUB@1@XZ"(ptr @"?gT@n1@@3UTBR@1@A")
  %t1 = call i32 @"?e@n1@@YAHAEAUB@1@@Z"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$a@X@n1@@YAHPEBX@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  ret i32 1
}

$"??$a@X@n1@@YAHPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@H@n1@@YAHPEBH@Z"(ptr %a0) comdat {
L0:
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  ret i32 1
}

$"??$c@H@n1@@YAHPEBH@Z" = comdat any

define internal void @"lambda.0.invoke"() {
L0:
  call void @"lambda.0"(ptr null)
  ret void
}

define internal void @"lambda.1.invoke"() {
L0:
  call void @"lambda.1"(ptr null)
  ret void
}

define internal i32 @"lambda.2.invoke"() {
L0:
  %r = call i32 @"lambda.2"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"() {
L0:
  %r = call i32 @"lambda.4"(ptr null)
  ret i32 %r
}

define internal void @"lambda.5.invoke"() {
L0:
  call void @"lambda.5"(ptr null)
  ret void
}

define internal i32 @"lambda.6.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.6"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.7.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.7"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

