target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@deduced@@3PAY01HA" = dso_local global [24 x i8] zeroinitializer, align 16

@"?y@deduced@@3QAY01$$CBHA" = internal global [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

@"?z@deduced@@3PAY123HA" = dso_local global [96 x i8] zeroinitializer, align 16

@"?c@deduced@@3QAY04$$CBDA" = internal global [10 x i8] c"\00\00\00\00\00\00\00\00\00\00", align 1

define dso_local i32 @"?f@judged@@YAHAEAY01$$CBUP@1@@Z"(ptr %a0) {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  ret i32 5
}

define dso_local i32 @"?g@judged@@YAHUZg@1@D@Z"(i8 %a0, i8 %a1) {
L0:
  %v99 = alloca [1 x i8], align 1
  %v100 = alloca i8, align 1
  store i8 %a0, ptr %v99, align 1
  store i8 %a1, ptr %v100, align 1
  ret i32 7
}

define dso_local i32 @"?h@judged@@YAHUZh@1@D@Z"(i8 %a0, i8 %a1) {
L0:
  %v114 = alloca [1 x i8], align 1
  %v115 = alloca i8, align 1
  store i8 %a0, ptr %v114, align 1
  store i8 %a1, ptr %v115, align 1
  ret i32 7
}

define dso_local i32 @"?k@judged@@YAHUZk@1@D@Z"(i8 %a0, i8 %a1) {
L0:
  %v129 = alloca [1 x i8], align 1
  %v130 = alloca i8, align 1
  store i8 %a0, ptr %v129, align 1
  store i8 %a1, ptr %v130, align 1
  ret i32 7
}

define dso_local i32 @"?q@judged@@YAHUZq@1@D@Z"(i8 %a0, i8 %a1) {
L0:
  %v148 = alloca [1 x i8], align 1
  %v149 = alloca i8, align 1
  store i8 %a0, ptr %v148, align 1
  store i8 %a1, ptr %v149, align 1
  ret i32 7
}

define dso_local i32 @"?a7@judged@@YAHAEAY112$$CBD@Z"(ptr %a0) {
L0:
  %v157 = alloca ptr, align 8
  store ptr %a0, ptr %v157, align 8
  ret i32 1
}

define dso_local i32 @"?a7@judged@@YAHAEAY01QEBD@Z"(ptr %a0) {
L0:
  %v159 = alloca ptr, align 8
  store ptr %a0, ptr %v159, align 8
  ret i32 2
}

define dso_local i32 @"?a8@judged@@YAHAEAY01$$CBJ@Z"(ptr %a0) {
L0:
  %v161 = alloca ptr, align 8
  store ptr %a0, ptr %v161, align 8
  ret i32 1
}

define dso_local i32 @"?a8@judged@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v163 = alloca ptr, align 8
  store ptr %a0, ptr %v163, align 8
  ret i32 2
}

define dso_local i32 @"?f@constructors@@YAHAEBUM@1@@Z"(ptr %a0) {
L0:
  %v209 = alloca ptr, align 8
  store ptr %a0, ptr %v209, align 8
  %t0 = load ptr, ptr %v209, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@constructors@@YAHH@Z"(i32 %a0) {
L0:
  %v211 = alloca i32, align 4
  store i32 %a0, ptr %v211, align 4
  ret i32 1
}

define dso_local i32 @"?g@constructors@@YAHAEAY111$$CBH@Z"(ptr %a0) {
L0:
  %v213 = alloca ptr, align 8
  store ptr %a0, ptr %v213, align 8
  %t0 = load ptr, ptr %v213, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?f@through_a_parameter@@YAHAEBUM@1@@Z"(ptr %a0) {
L0:
  %v260 = alloca ptr, align 8
  store ptr %a0, ptr %v260, align 8
  %t0 = load ptr, ptr %v260, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?h@through_a_parameter@@YAHAEBUN@1@@Z"(ptr %a0) {
L0:
  %v262 = alloca ptr, align 8
  store ptr %a0, ptr %v262, align 8
  %t0 = load ptr, ptr %v262, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?k@through_a_parameter@@YAHAEBUK@1@@Z"(ptr %a0) {
L0:
  %v264 = alloca ptr, align 8
  store ptr %a0, ptr %v264, align 8
  %t0 = load ptr, ptr %v264, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?o@through_a_parameter@@YAHAEBUM@1@@Z"(ptr %a0) {
L0:
  %v266 = alloca ptr, align 8
  store ptr %a0, ptr %v266, align 8
  %t0 = load ptr, ptr %v266, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?o@through_a_parameter@@YAHH@Z"(i32 %a0) {
L0:
  %v268 = alloca i32, align 4
  store i32 %a0, ptr %v268, align 4
  ret i32 1
}

define dso_local i32 @"?o2@through_a_parameter@@YAHAEBUN@1@@Z"(ptr %a0) {
L0:
  %v270 = alloca ptr, align 8
  store ptr %a0, ptr %v270, align 8
  %t0 = load ptr, ptr %v270, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?o2@through_a_parameter@@YAHH@Z"(i32 %a0) {
L0:
  %v272 = alloca i32, align 4
  store i32 %a0, ptr %v272, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?all@deduced@@YAHXZ"()
  %t1 = call i32 @"?all@judged@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?all@constructors@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?all@through_a_parameter@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?all@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@deduced@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@deduced@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@deduced@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@deduced@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t4@deduced@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t5@deduced@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t6@deduced@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?t7@deduced@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?t8@deduced@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 9
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?t9@deduced@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?t10@deduced@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

define internal i32 @"?all@judged@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@judged@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@judged@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t3@judged@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t5@judged@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t6@judged@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t7@judged@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t9@judged@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?t10@judged@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?t11@judged@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 9
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?t13@judged@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?t14@judged@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?t15@judged@@YAHXZ"()
  %t33 = mul nsw i32 %t32, 12
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?t16@judged@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 13
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"?t17@judged@@YAHXZ"()
  %t39 = mul nsw i32 %t38, 14
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

define internal i32 @"?all@constructors@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@constructors@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@constructors@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@constructors@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@constructors@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t5@constructors@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?t6@constructors@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 6
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?t7@constructors@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?t8@constructors@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?t9@constructors@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 9
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?t10@constructors@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = call i32 @"?t12@constructors@@YAHXZ"()
  %t30 = mul nsw i32 %t29, 11
  %t31 = add nsw i32 %t28, %t30
  %t32 = call i32 @"?t13@constructors@@YAHXZ"()
  %t33 = mul nsw i32 %t32, 12
  %t34 = add nsw i32 %t31, %t33
  %t35 = call i32 @"?t14@constructors@@YAHXZ"()
  %t36 = mul nsw i32 %t35, 13
  %t37 = add nsw i32 %t34, %t36
  %t38 = call i32 @"?t15@constructors@@YAHXZ"()
  %t39 = mul nsw i32 %t38, 14
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

define internal i32 @"?all@through_a_parameter@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@through_a_parameter@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1
  %t2 = call i32 @"?t1@through_a_parameter@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?t2@through_a_parameter@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?t3@through_a_parameter@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?t4@through_a_parameter@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 5
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define internal i32 @"?t0@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$02@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?x@deduced@@3PAY01HA")
  ret i32 %t0
}

define internal i32 @"?t1@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H$02@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?y@deduced@@3QAY01$$CBHA")
  ret i32 %t0
}

define internal i32 @"?t2@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@H$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?x@deduced@@3PAY01HA")
  ret i32 %t0
}

define internal i32 @"?t3@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@H$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?y@deduced@@3QAY01$$CBHA")
  ret i32 %t0
}

define internal i32 @"?t4@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@$$BY01H$02@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?x@deduced@@3PAY01HA")
  ret i32 %t0
}

define internal i32 @"?t5@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@H$02$01@deduced@@YAHAEAY121H@Z"(ptr @"?x@deduced@@3PAY01HA")
  %t1 = call i32 @"??$k@$$CBH$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr @"?y@deduced@@3QAY01$$CBHA")
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?t6@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@H$01@deduced@@YAHPEAY01$$CBH@Z"(ptr @"?y@deduced@@3QAY01$$CBHA")
  ret i32 %t0
}

define internal i32 @"?t7@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@H$02$01@deduced@@YAH$$QEAY121H@Z"(ptr @"?x@deduced@@3PAY01HA")
  ret i32 %t0
}

define internal i32 @"?t8@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@H$01$02$03@deduced@@YAHAEAY2123$$CBH@Z"(ptr @"?z@deduced@@3PAY123HA")
  ret i32 %t0
}

define internal i32 @"?t9@deduced@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@D$01$04@deduced@@YAHAEAY114$$CBD@Z"(ptr @"?c@deduced@@3QAY04$$CBDA")
  ret i32 %t0
}

define internal i32 @"?t10@deduced@@YAHXZ"() {
L0:
  %v67 = alloca ptr, align 8
  store ptr @"?x@deduced@@3PAY01HA", ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call i32 @"??$g@H$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t0@judged@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call i32 @"??$f@H$01$01@judged@@YAHAEAY111$$CBH@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = call i32 @"??$f@H$02@judged@@YAHAEAY02$$CBH@Z"(ptr %m1)
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define internal i32 @"?t1@judged@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 6, ptr %t4, align 4
  %t5 = call i32 @"??$g@H$02$01@judged@@YAHAEAY121$$CBH@Z"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"?t3@judged@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call i32 @"??$h@H$02@judged@@YAHAEAY121$$CBHH@Z"(ptr %m0, i32 1)
  ret i32 %t3
}

define internal i32 @"?t5@judged@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 8, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = call i32 @"??$k@UP@judged@@$01@judged@@YAHAEAY01$$CBUP@0@U10@@Z"(ptr %m1, i64 %t1)
  ret i32 %t4
}

define internal i32 @"?t6@judged@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  %t3 = sitofp i32 3 to double
  store double %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = sitofp i32 4 to double
  store double %t5, ptr %t4, align 8
  %t6 = call i32 @"??$m@$01$01@judged@@YAHAEAY111$$CBN@Z"(ptr %m0)
  ret i32 %t6
}

define internal i32 @"?t7@judged@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 5, ptr %t4, align 4
  %t5 = call i32 @"??$q@H$02@judged@@YAHAEAY112$$CBH@Z"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"?t9@judged@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 5, ptr %t4, align 4
  %t5 = call i32 @"??$r@H$01$02@judged@@YAH$$QEAY112H@Z"(ptr %m0)
  ret i32 %t5
}

define internal i32 @"?t10@judged@@YAHXZ"() {
L0:
  %m0 = alloca [6 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 6, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  store i8 97, ptr %m0, align 1
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 3
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 3, i1 false)
  store i8 99, ptr %t1, align 1
  %t2 = call i32 @"?a7@judged@@YAHAEAY112$$CBD@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t11@judged@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?a8@judged@@YAHAEAY111$$CBH@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t13@judged@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = sext i8 97 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = call i32 @"??$g@H$01$01@judged@@YAHAEAY111$$CBH@Z"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"?t14@judged@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 3, ptr %t0, align 4
  %t1 = call i32 @"?a8@judged@@YAHAEAY111$$CBH@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t15@judged@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"??$f@H$01$00@judged@@YAHAEAY110$$CBH@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t16@judged@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = trunc i32 0 to i8
  %t1 = call ptr @"??$?0PEBDPEBD@Zg@judged@@QEAA@PEBD0@Z"(ptr %m0, ptr @.str.0, ptr @.str.1)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?g@judged@@YAHUZg@1@D@Z"(i8 %t2, i8 %t0)
  ret i32 %t3
}

define internal i32 @"?t17@judged@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = sitofp i32 4 to double
  store double %t6, ptr %t5, align 8
  %t7 = call i32 @"??$m@$01$01@judged@@YAHAEAY111$$CBN@Z"(ptr %m0)
  ret i32 %t7
}

define internal i32 @"?t0@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v216 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %v216, ptr %m0)
  %t4 = load i32, ptr %v216, align 4
  ret i32 %t4
}

define internal i32 @"?t1@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %v218 = alloca double, align 8
  %v219 = alloca [4 x i8], align 4
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v218, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = load double, ptr %v218, align 8
  store double %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load double, ptr %v218, align 8
  store double %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 16, i1 false)
  %t5 = load double, ptr %v218, align 8
  store double %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  %t7 = load double, ptr %v218, align 8
  store double %t7, ptr %t6, align 8
  %t8 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBN@Z"(ptr %v219, ptr %m0)
  %t9 = load i32, ptr %v219, align 4
  ret i32 %t9
}

define internal i32 @"?t2@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  %v221 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0P@constructors@@QEAA@AEAY121$$CBH@Z"(ptr %v221, ptr %m0)
  %t4 = load i32, ptr %v221, align 4
  ret i32 %t4
}

define internal i32 @"?t3@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 4
  %v223 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0P@constructors@@QEAA@AEAY112$$CBH@Z"(ptr %v223, ptr %m0)
  %t4 = load i32, ptr %v223, align 4
  ret i32 %t4
}

define internal i32 @"?t5@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v225 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??0Q@constructors@@QEAA@$$QEAY111H@Z"(ptr %v225, ptr %m0)
  %t3 = load i32, ptr %v225, align 4
  ret i32 %t3
}

define internal i32 @"?t6@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v227 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = call ptr @"??0Q@constructors@@QEAA@$$QEAY111H@Z"(ptr %v227, ptr %m0)
  %t2 = load i32, ptr %v227, align 4
  ret i32 %t2
}

define internal i32 @"?t7@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v229 = alloca i16, align 2
  %t0 = trunc i32 3 to i16
  store i16 %t0, ptr %v229, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t1 = load i16, ptr %v229, align 2
  %t2 = sext i16 %t1 to i32
  store i32 %t2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = load i16, ptr %v229, align 2
  %t5 = sext i16 %t4 to i32
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %m0, ptr %m1)
  %t9 = call i32 @"?f@constructors@@YAHAEBUM@1@@Z"(ptr %m0)
  ret i32 %t9
}

define internal i32 @"?t8@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v231 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = call ptr @"??0S@constructors@@QEAA@$$QEAY01H@Z"(ptr %v231, ptr %m0)
  %t2 = load i32, ptr %v231, align 4
  ret i32 %t2
}

define internal i32 @"?t9@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v233 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = call ptr @"??0S@constructors@@QEAA@$$QEAY01H@Z"(ptr %v233, ptr %m0)
  %t2 = load i32, ptr %v233, align 4
  ret i32 %t2
}

define internal i32 @"?t10@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v235 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = call ptr @"??0S@constructors@@QEAA@$$QEAY01H@Z"(ptr %v235, ptr %m0)
  %t1 = load i32, ptr %v235, align 4
  ret i32 %t1
}

define internal i32 @"?t12@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v237 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %v237, ptr %m0)
  %t4 = load i32, ptr %v237, align 4
  ret i32 %t4
}

define internal i32 @"?t13@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %v239 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store double 0x400C000000000000, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store double 0x4012000000000000, ptr %t2, align 8
  %t3 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBN@Z"(ptr %v239, ptr %m0)
  %t4 = load i32, ptr %v239, align 4
  ret i32 %t4
}

define internal i32 @"?t14@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %v241 = alloca ptr, align 8
  %v242 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 4, ptr %t3, align 4
  %t4 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %t0, ptr %m0)
  store ptr %t0, ptr %v241, align 8
  %t5 = load ptr, ptr %v241, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v242, align 4
  %t7 = load ptr, ptr %v241, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t7, i64 4)
  br label %L2
L2:
  %t9 = load i32, ptr %v242, align 4
  ret i32 %t9
}

define internal i32 @"?t15@constructors@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = call ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %m0, ptr %m1)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define internal i32 @"?t0@through_a_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = call ptr @"??0M@through_a_parameter@@QEAA@AEAY111$$CBH@Z"(ptr %m0, ptr %m1)
  %t4 = call i32 @"?f@through_a_parameter@@YAHAEBUM@1@@Z"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"?t1@through_a_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0N@through_a_parameter@@QEAA@AEAY01$$CBH@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"?h@through_a_parameter@@YAHAEBUN@1@@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t2@through_a_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 6, ptr %t2, align 4
  %t3 = call ptr @"??0M@through_a_parameter@@QEAA@AEAY111$$CBH@Z"(ptr %m0, ptr %m1)
  %t4 = call i32 @"?o@through_a_parameter@@YAHAEBUM@1@@Z"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"?t3@through_a_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call ptr @"??0N@through_a_parameter@@QEAA@AEAY01$$CBH@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"?o2@through_a_parameter@@YAHAEBUN@1@@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t4@through_a_parameter@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 4
  %v279 = alloca i16, align 2
  %t0 = trunc i32 3 to i16
  store i16 %t0, ptr %v279, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t1 = load i16, ptr %v279, align 2
  %t2 = sext i16 %t1 to i32
  store i32 %t2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = load i16, ptr %v279, align 2
  %t5 = sext i16 %t4 to i32
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 5, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = call ptr @"??0M@through_a_parameter@@QEAA@AEAY111$$CBH@Z"(ptr %m0, ptr %m1)
  %t9 = call i32 @"?f@through_a_parameter@@YAHAEBUM@1@@Z"(ptr %m0)
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$f@H$02@deduced@@YAHAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f@H$02@deduced@@YAHAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$g@H$02$01@deduced@@YAHAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@$$BY01H$02@deduced@@YAHAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$h@$$BY01H$02@deduced@@YAHAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H$02$01@deduced@@YAHAEAY121H@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$k@H$02$01@deduced@@YAHAEAY121H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$CBH$02$01@deduced@@YAHAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$k@$$CBH$02$01@deduced@@YAHAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H$01@deduced@@YAHPEAY01$$CBH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 2
}

$"??$m@H$01@deduced@@YAHPEAY01$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@H$02$01@deduced@@YAH$$QEAY121H@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$r@H$02$01@deduced@@YAH$$QEAY121H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$01$02$03@deduced@@YAHAEAY2123$$CBH@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = mul nsw i32 2, 100
  %t1 = mul nsw i32 3, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 4
  ret i32 %t3
}

$"??$q@H$01$02$03@deduced@@YAHAEAY2123$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D$01$04@deduced@@YAHAEAY114$$CBD@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$g@D$01$04@deduced@@YAHAEAY114$$CBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$01$01@judged@@YAHAEAY111$$CBH@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 1000, %t0
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??$f@H$01$01@judged@@YAHAEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$02@judged@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f@H$02@judged@@YAHAEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H$02$01@judged@@YAHAEAY121$$CBH@Z"(ptr %a0) comdat {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$g@H$02$01@judged@@YAHAEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H$02@judged@@YAHAEAY121$$CBHH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v104 = alloca ptr, align 8
  %v105 = alloca i32, align 4
  store ptr %a0, ptr %v104, align 8
  store i32 %a1, ptr %v105, align 4
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$h@H$02@judged@@YAHAEAY121$$CBHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UP@judged@@$01@judged@@YAHAEAY01$$CBUP@0@U10@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v119 = alloca ptr, align 8
  %v120 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v119, align 8
  store i64 %a1, ptr %v120, align 4
  %t0 = mul nsw i32 2, 10
  %t1 = getelementptr inbounds i8, ptr %v120, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$k@UP@judged@@$01@judged@@YAHAEAY01$$CBUP@0@U10@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@$01$01@judged@@YAHAEAY111$$CBN@Z"(ptr %a0) comdat {
L0:
  %v134 = alloca ptr, align 8
  store ptr %a0, ptr %v134, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  %t2 = load ptr, ptr %v134, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fptosi double %t9 to i32
  %t11 = add nsw i32 %t1, %t10
  ret i32 %t11
}

$"??$m@$01$01@judged@@YAHAEAY111$$CBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$02@judged@@YAHAEAY112$$CBH@Z"(ptr %a0) comdat {
L0:
  %v139 = alloca ptr, align 8
  store ptr %a0, ptr %v139, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$q@H$02@judged@@YAHAEAY112$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@H$01$02@judged@@YAH$$QEAY112H@Z"(ptr %a0) comdat {
L0:
  %v154 = alloca ptr, align 8
  store ptr %a0, ptr %v154, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 3
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$r@H$01$02@judged@@YAH$$QEAY112H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H$01$01@judged@@YAHAEAY111$$CBH@Z"(ptr %a0) comdat {
L0:
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$g@H$01$01@judged@@YAHAEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H$01$00@judged@@YAHAEAY110$$CBH@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 1000, %t0
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$f@H$01$00@judged@@YAHAEAY110$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEBDPEBD@Zg@judged@@QEAA@PEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v283 = alloca ptr, align 8
  %v284 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v283, align 8
  store ptr %a1, ptr %v284, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0PEBDPEBD@Zg@judged@@QEAA@PEBD0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@constructors@@QEAA@AEAY111$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v184 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v184, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v184, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 10
  store i32 %t10, ptr %t1, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0M@constructors@@QEAA@AEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@constructors@@QEAA@AEAY111$$CBN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v186 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v186, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v186, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = fptosi double %t9 to i32
  %t11 = add nsw i32 %t10, 20
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0M@constructors@@QEAA@AEAY111$$CBN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@constructors@@QEAA@AEAY121$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v193 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v193, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@constructors@@QEAA@AEAY121$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@constructors@@QEAA@AEAY112$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v195 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v195, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0P@constructors@@QEAA@AEAY112$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Q@constructors@@QEAA@$$QEAY111H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v200 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v200, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v200, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Q@constructors@@QEAA@$$QEAY111H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@constructors@@QEAA@$$QEAY01H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v207 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v207, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v207, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@constructors@@QEAA@$$QEAY01H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@through_a_parameter@@QEAA@AEAY111$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v249 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v249, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v249, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 10
  store i32 %t10, ptr %t1, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0M@through_a_parameter@@QEAA@AEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@through_a_parameter@@QEAA@AEAY01$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v258 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v258, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v258, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 10
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0N@through_a_parameter@@QEAA@AEAY01$$CBH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

