target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@n0@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?take@n0@@YAHUAny@1@@Z"(i32 %a0) {
L0:
  %v34 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_ref@n0@@YAHAEBUAny@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?by_two@n0@@YAHUTwo@1@@Z"(i32 %a0) {
L0:
  %v39 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  ret i32 %t0
}

define dso_local i32 @"?pick@n0@@YAHUAny@1@@Z"(i32 %a0) {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  ret i32 1
}

define dso_local i32 @"?pick@n0@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?pick2@n0@@YAHUAny@1@@Z"(i32 %a0) {
L0:
  %v44 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 1
}

define dso_local i32 @"?pick2@n0@@YAHUTwo@1@@Z"(i32 %a0) {
L0:
  %v46 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 2
}

define dso_local void @"?make@n0@@YA?AUAny@1@UP@1@@Z"(ptr sret([4 x i8]) align 4 %ret, i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v48, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v48, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %ret, i64 %t0)
  ret void
}

define dso_local i32 @"?taken@n0@@YAHUCounted@1@@Z"(ptr %a0) {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v105 = alloca i32, align 4
  store i32 7, ptr %v105, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v105, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v105, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v105, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v105, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v105, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v105, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v105, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v105, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v105, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v105, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v105, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v105, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v105, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v105, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v105, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v105, align 4
  %t24 = call i32 @"?t11@n0@@YAHXZ"()
  %t25 = load i32, ptr %v105, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v105, align 4
  %t27 = call i32 @"?t12@n0@@YAHXZ"()
  %t28 = load i32, ptr %v105, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v105, align 4
  %t30 = call i32 @"?t13@n0@@YAHXZ"()
  %t31 = load i32, ptr %v105, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v105, align 4
  %t33 = call i32 @"?t14@n0@@YAHXZ"()
  %t34 = load i32, ptr %v105, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v105, align 4
  %t36 = call i32 @"?t15@n0@@YAHXZ"()
  %t37 = load i32, ptr %v105, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v105, align 4
  %t39 = call i32 @"?t16@n0@@YAHXZ"()
  %t40 = load i32, ptr %v105, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v105, align 4
  %t42 = call i32 @"?t17@n0@@YAHXZ"()
  %t43 = load i32, ptr %v105, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v105, align 4
  %t45 = call i32 @"?t18@n0@@YAHXZ"()
  %t46 = load i32, ptr %v105, align 4
  %t47 = call i32 @"?add@@YAIIH@Z"(i32 %t46, i32 %t45)
  store i32 %t47, ptr %v105, align 4
  %t48 = call i32 @"?t19@n0@@YAHXZ"()
  %t49 = load i32, ptr %v105, align 4
  %t50 = call i32 @"?add@@YAIIH@Z"(i32 %t49, i32 %t48)
  store i32 %t50, ptr %v105, align 4
  %t51 = load i32, ptr %v105, align 4
  %t52 = and i32 %t51, 2147483647
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0Any@n0@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?log@n0@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?log@n0@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Any@n0@@QEAA@ZZ" = comdat any

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  store i32 1, ptr %v51, align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v51, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m0, i64 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?take@n0@@YAHUAny@1@@Z"(i32 %t3)
  ret i32 %t4
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  store i32 %a1, ptr %v102, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v102, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 1, ptr %v53, align 4
  %t0 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v53, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m0, i64 %t1)
  %t3 = call i32 @"?by_ref@n0@@YAHAEBUAny@1@H@Z"(ptr %m0, i32 3)
  ret i32 %t3
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m0, i32 5)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?take@n0@@YAHUAny@1@@Z"(i32 %t1)
  %t3 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m1, ptr @.str.0)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"?take@n0@@YAHUAny@1@@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v56 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  store i32 1, ptr %v56, align 4
  %t0 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v56, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  call void @"?make@n0@@YA?AUAny@1@UP@1@@Z"(ptr sret([4 x i8]) align 4 %m1, i64 %t1)
  %t2 = load i32, ptr %m1, align 4
  ret i32 %t2
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  store i32 1, ptr %v58, align 4
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v58, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr (ptr, ...) @"??0Two@n0@@QEAA@ZZ"(ptr %m0, i64 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?by_two@n0@@YAHUTwo@1@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr @"??0Two@n0@@QEAA@H@Z"(ptr %m2, i32 4)
  %t7 = load i32, ptr %m2, align 4
  %t8 = call i32 @"?by_two@n0@@YAHUTwo@1@@Z"(i32 %t7)
  %t9 = add nsw i32 %t5, %t8
  %t10 = sext i8 99 to i32
  %t11 = call ptr @"??0Two@n0@@QEAA@H@Z"(ptr %m3, i32 %t10)
  %t12 = load i32, ptr %m3, align 4
  %t13 = call i32 @"?by_two@n0@@YAHUTwo@1@@Z"(i32 %t12)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v60 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v60, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m0, i64 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?pick@n0@@YAHUAny@1@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %m2, i32 3)
  %t7 = load i32, ptr %m2, align 4
  %t8 = call i32 @"?pick@n0@@YAHUAny@1@@Z"(i32 %t7)
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v62 = alloca [8 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v62, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Any@n0@@QEAA@ZZ"(ptr %v63, i64 %t0)
  %t2 = load i32, ptr %v63, align 4
  ret i32 %t2
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"?t11@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 4, i1 false)
  store i32 1, ptr %v82, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v82, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %v83, i32 %t0)
  %t2 = load i32, ptr %v83, align 4
  ret i32 %t2
}

define internal i32 @"?t12@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  store i32 1, ptr %v85, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v85, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %v86, i32 %t0)
  %t2 = load i32, ptr %v86, align 4
  ret i32 %t2
}

define internal i32 @"?t13@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  store i32 1, ptr %v88, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v88, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %m0, i32 %t0)
  %t2 = call i32 @"?taken@n0@@YAHUCounted@1@@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %v90 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %v90, i32 5)
  %t1 = load i32, ptr %v90, align 4
  ret i32 %t1
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  %v92 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %v92, i32 5)
  %t1 = load i32, ptr %v92, align 4
  ret i32 %t1
}

define internal i32 @"?t16@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %m0, i32 5)
  %t1 = call i32 @"?taken@n0@@YAHUCounted@1@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t17@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 1, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v95, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %v96, i32 %t0)
  %t2 = load i32, ptr %v96, align 4
  ret i32 %t2
}

define internal i32 @"?t18@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 1, ptr %v98, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v98, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define internal i32 @"?t19@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v100 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  store i32 1, ptr %v100, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v100, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr (ptr, ...) @"??0Counted@n0@@QEAA@ZZ"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0Two@n0@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Two@n0@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Two@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Two@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@n0@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Counted@n0@@QEAA@ZZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

