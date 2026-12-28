target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pool@rvalues@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?pool@pointers@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?pool@not_to_void@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

define dso_local i32 @"?inc@changed@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?dbl@changed@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?gl@rvalues@@YAHH@Z"(i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  ret i32 %t0
}

define dso_local i32 @"?gl@rvalues@@YAHN@Z"(double %a0) {
L0:
  %v88 = alloca double, align 8
  store double %a0, ptr %v88, align 8
  ret i32 2
}

define dso_local i32 @"?gl@rvalues@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  ret i32 3
}

define dso_local i32 @"?gl@rvalues@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v92 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v92, align 1
  ret i32 4
}

define dso_local i32 @"?gs@rvalues@@YAHH@Z"(i32 %a0) {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  ret i32 1
}

define dso_local i32 @"?gs@rvalues@@YAHN@Z"(double %a0) {
L0:
  %v96 = alloca double, align 8
  store double %a0, ptr %v96, align 8
  ret i32 2
}

define dso_local i32 @"?gp@rvalues@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v98, align 8
  ret i32 3
}

define dso_local i32 @"?gp@rvalues@@YAHN@Z"(double %a0) {
L0:
  %v100 = alloca double, align 8
  store double %a0, ptr %v100, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?all@changed@@YAHXZ"()
  %t1 = call i32 @"?all@rvalues@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?all@pointers@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?all@not_to_void@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?all@changed@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@changed@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@changed@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@changed@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@changed@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t4@changed@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t5@changed@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t6@changed@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?t8@changed@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?t10@changed@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 9
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?t11@changed@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?t13@changed@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?t14@changed@@YAHXZ"()
  %t33 = mul nsw i32 %t32, 12
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?t15@changed@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 13
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define internal i32 @"?all@rvalues@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t1@rvalues@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t2@rvalues@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t3@rvalues@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t4@rvalues@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t5@rvalues@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t6@rvalues@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t7@rvalues@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define internal i32 @"?all@pointers@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@pointers@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@pointers@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@pointers@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@pointers@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t4@pointers@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t5@pointers@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define internal i32 @"?all@not_to_void@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@not_to_void@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@not_to_void@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@not_to_void@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@not_to_void@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t5@not_to_void@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t6@not_to_void@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t7@not_to_void@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define internal i32 @"?t0@changed@@YAHXZ"() {
L0:
  %v53 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BFc@changed@@QEBAP6AHH@ZXZ"(ptr %v53)
  %t1 = call i32 %t0(i32 5)
  ret i32 %t1
}

define internal i32 @"?t1@changed@@YAHXZ"() {
L0:
  %v55 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BFc@changed@@QEBAP6AHH@ZXZ"(ptr %v55)
  %t1 = icmp eq ptr %t0, @"?inc@changed@@YAHH@Z"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define internal i32 @"?t2@changed@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BFc@changed@@QEBAP6AHH@ZXZ"(ptr %v57)
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define internal i32 @"?t3@changed@@YAHXZ"() {
L0:
  %v59 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BFo@changed@@QEBAP6AHH@ZXZ"(ptr %v59)
  %t1 = call i32 %t0(i32 5)
  %t2 = call ptr @"??BFo@changed@@QEBAP6AHH@ZXZ"(ptr %v59)
  %t3 = icmp eq ptr %t2, @"?dbl@changed@@YAHH@Z"
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t1, %t5
  %t7 = call ptr @"??BFo@changed@@QEBAP6AHH@ZXZ"(ptr %v59)
  %t8 = icmp ne ptr %t7, @"?inc@changed@@YAHH@Z"
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t6, %t10
  %t12 = call ptr @"??BFo@changed@@QEBAP6AHH@ZXZ"(ptr %v59)
  %t13 = call i32 %t12(i32 3)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define internal i32 @"?t4@changed@@YAHXZ"() {
L0:
  %v61 = alloca [4 x i8], align 4
  store i32 9, ptr %v61, align 4
  %t0 = call ptr @"??BMR@changed@@QEAAAEAHXZ"(ptr %v61)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %v61, align 4
  ret i32 %t3
}

define internal i32 @"?t5@changed@@YAHXZ"() {
L0:
  %v63 = alloca [4 x i8], align 4
  store i32 9, ptr %v63, align 4
  %t0 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v63)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v63)
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v63, align 4
  ret i32 %t6
}

define internal i32 @"?t6@changed@@YAHXZ"() {
L0:
  %v65 = alloca [4 x i8], align 4
  store i32 9, ptr %v65, align 4
  %t0 = call ptr @"??BMR@changed@@QEAAAEAHXZ"(ptr %v65)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??BMR@changed@@QEAAAEAHXZ"(ptr %v65)
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, -1
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v65, align 4
  ret i32 %t6
}

define internal i32 @"?t8@changed@@YAHXZ"() {
L0:
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca ptr, align 8
  store i32 8, ptr %v67, align 4
  %t0 = call ptr @"??BRI@changed@@QEBAAEBHXZ"(ptr %v67)
  store ptr %t0, ptr %v68, align 8
  %t1 = load ptr, ptr %v68, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"?t10@changed@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca ptr, align 8
  store i32 8, ptr %v70, align 4
  %t0 = call ptr @"??BRJ@changed@@QEBAAEBHXZ"(ptr %v70)
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to double
  store double %t2, ptr %m0, align 8
  store ptr %m0, ptr %v71, align 8
  %t3 = load ptr, ptr %v71, align 8
  %t4 = load double, ptr %t3, align 8
  %t5 = sitofp i32 10 to double
  %t6 = fmul double %t4, %t5
  %t7 = fptosi double %t6 to i32
  ret i32 %t7
}

define internal i32 @"?t11@changed@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca ptr, align 8
  store i32 8, ptr %v73, align 4
  %t0 = call ptr @"??BRJ@changed@@QEBAAEBHXZ"(ptr %v73)
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  store ptr %m0, ptr %v74, align 8
  %t2 = load ptr, ptr %v74, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define internal i32 @"?t13@changed@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca ptr, align 8
  store i32 9, ptr %v76, align 4
  %t0 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v76)
  store ptr %t0, ptr %v77, align 8
  %t1 = load ptr, ptr %v77, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load i32, ptr %v76, align 4
  ret i32 %t2
}

define internal i32 @"?t14@changed@@YAHXZ"() {
L0:
  %v79 = alloca [4 x i8], align 4
  store i32 9, ptr %v79, align 4
  %t0 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v79)
  %t1 = load i32, ptr %t0, align 4
  %t2 = shl i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v79)
  %t4 = load i32, ptr %t3, align 4
  %t5 = or i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v79, align 4
  ret i32 %t6
}

define internal i32 @"?t15@changed@@YAHXZ"() {
L0:
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca i32, align 4
  store i32 9, ptr %v81, align 4
  %t0 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v81)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = call ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %v81)
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 %t5, 3
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %t4, align 4
  %t8 = add nsw i32 %t3, %t7
  store i32 %t8, ptr %v82, align 4
  %t9 = load i32, ptr %v82, align 4
  %t10 = load i32, ptr %v81, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"?t1@rvalues@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call double @"??BK42@rvalues@@QEAANXZ"(ptr %m0)
  %t1 = call i32 @"?gl@rvalues@@YAHN@Z"(double %t0)
  ret i32 %t1
}

define internal i32 @"?t2@rvalues@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call double @"??BK1@rvalues@@QEBANXZ"(ptr %m0)
  %t1 = call i32 @"?gs@rvalues@@YAHN@Z"(double %t0)
  ret i32 %t1
}

define internal i32 @"?t3@rvalues@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK53@rvalues@@QEBAPEBXXZ"(ptr %m0)
  %t1 = call i32 @"?gp@rvalues@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t4@rvalues@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BK3@rvalues@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?gs@rvalues@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define internal i32 @"?t5@rvalues@@YAHXZ"() {
L0:
  %v132 = alloca [1 x i8], align 1
  %t0 = call double @"??BK2@rvalues@@QEBANXZ"(ptr %v132)
  %t1 = call i32 @"?gs@rvalues@@YAHN@Z"(double %t0)
  ret i32 %t1
}

define internal i32 @"?t6@rvalues@@YAHXZ"() {
L0:
  %v134 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK53@rvalues@@QEBAPEBXXZ"(ptr %v134)
  %t1 = call i32 @"?gl@rvalues@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t7@rvalues@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK5@rvalues@@QEBAPEBXXZ"(ptr %m0)
  %t1 = call i32 @"?gl@rvalues@@YAHPEBX@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t0@pointers@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %m0)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t1@pointers@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %m0)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t2@pointers@@YAHXZ"() {
L0:
  %v148 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %v148)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t3@pointers@@YAHXZ"() {
L0:
  %v150 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %v150)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t4@pointers@@YAHXZ"() {
L0:
  %v152 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %v152)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"?t5@pointers@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define internal i32 @"?t0@not_to_void@@YAHXZ"() {
L0:
  %v186 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BA@not_to_void@@QEBAPEBHXZ"(ptr %v186)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t1@not_to_void@@YAHXZ"() {
L0:
  %v188 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@not_to_void@@QEBAPEBHXZ"(ptr %v188)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t2@not_to_void@@YAHXZ"() {
L0:
  %v190 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BC@not_to_void@@QEBAPEBHXZ"(ptr %v190)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t3@not_to_void@@YAHXZ"() {
L0:
  %v192 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BD@not_to_void@@QEBAPEBHXZ"(ptr %v192)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t5@not_to_void@@YAHXZ"() {
L0:
  %v194 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BF@not_to_void@@QEAAPEBHXZ"(ptr %v194)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t6@not_to_void@@YAHXZ"() {
L0:
  %v196 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BG@not_to_void@@QEBAPEBHXZ"(ptr %v196)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?t7@not_to_void@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@not_to_void@@QEBAPEBHXZ"(ptr %m0)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??BFc@changed@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?inc@changed@@YAHH@Z"
}

$"??BFc@changed@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BFo@changed@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?dbl@changed@@YAHH@Z"
}

$"??BFo@changed@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BMR@changed@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BMR@changed@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BMO@changed@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BMO@changed@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRI@changed@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BRI@changed@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRJ@changed@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BRJ@changed@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local double @"??BK42@rvalues@@QEAANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 105 to double
  ret double %t0
}

$"??BK42@rvalues@@QEAANXZ" = comdat any

define linkonce_odr dso_local double @"??BK1@rvalues@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 1 to double
  ret double %t0
}

$"??BK1@rvalues@@QEBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??BK53@rvalues@@QEBAPEBXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?pool@rvalues@@3PAHA"
}

$"??BK53@rvalues@@QEBAPEBXXZ" = comdat any

define linkonce_odr dso_local i32 @"??BK3@rvalues@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 146
}

$"??BK3@rvalues@@QEAAHXZ" = comdat any

define linkonce_odr dso_local double @"??BK2@rvalues@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 1 to double
  ret double %t0
}

$"??BK2@rvalues@@QEBANXZ" = comdat any

define linkonce_odr dso_local ptr @"??BK5@rvalues@@QEBAPEBXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?pool@rvalues@@3PAHA"
}

$"??BK5@rvalues@@QEBAPEBXXZ" = comdat any

define linkonce_odr dso_local ptr @"??BK46@pointers@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@pointers@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BK46@pointers@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@not_to_void@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@not_to_void@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BA@not_to_void@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@not_to_void@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@not_to_void@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BB@not_to_void@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BC@not_to_void@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@not_to_void@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BC@not_to_void@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BD@not_to_void@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@not_to_void@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BD@not_to_void@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BF@not_to_void@@QEAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?pool@not_to_void@@3PAHA"
}

$"??BF@not_to_void@@QEAAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BG@not_to_void@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?pool@not_to_void@@3PAHA", i64 %t1
  ret ptr %t2
}

$"??BG@not_to_void@@QEBAPEBHXZ" = comdat any

