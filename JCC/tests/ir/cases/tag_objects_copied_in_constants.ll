target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@n0@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@n0@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10000
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$g@U?$C@$00@n0@@U?$C@$01@2@@n0@@YAHU?$L@U?$C@$00@n0@@U?$C@$01@2@@0@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i8, ptr %m1, align 1
  %t7 = call i32 @"??$h@U?$C@$02@n0@@@n0@@YAHU?$L@U?$C@$02@n0@@@0@@Z"(i8 %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?c1@n1@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v86 = alloca [1 x i8], align 1
  %v88 = alloca i32, align 4
  %v89 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v86, align 1
  store i32 3, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n1@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n2@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v101 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v101, align 1
  ret i32 1
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n2@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n3@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v116 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v116, align 1
  ret i32 1
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n3@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n4@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v131 = alloca [1 x i8], align 1
  %v133 = alloca i32, align 4
  %v134 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v131, align 1
  store i32 3, ptr %v134, align 4
  %t0 = load i32, ptr %v134, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n4@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n5@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v148 = alloca [1 x i8], align 1
  %v150 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v148, align 1
  store i32 3, ptr %v150, align 4
  %t0 = load i32, ptr %v150, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n5@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n6@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v164 = alloca [1 x i8], align 1
  %v166 = alloca i32, align 4
  %v167 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v164, align 1
  store i32 3, ptr %v167, align 4
  %t0 = load i32, ptr %v167, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n6@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n7@@YAHUE@1@@Z"(i16 %a0) {
L0:
  %v183 = alloca [2 x i8], align 1
  %v185 = alloca i32, align 4
  %v186 = alloca [4 x i8], align 4
  store i16 %a0, ptr %v183, align 1
  store i32 3, ptr %v186, align 4
  %t0 = load i32, ptr %v186, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %m0 = alloca [2 x i8], align 1
  %v188 = alloca [2 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v188, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v188, i64 2, i1 false)
  %t1 = load i16, ptr %m0, align 1
  %t2 = call i32 @"?c1@n7@@YAHUE@1@@Z"(i16 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c1@n8@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v202 = alloca [1 x i8], align 1
  %v204 = alloca i32, align 4
  %v205 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v202, align 1
  store i32 3, ptr %v205, align 4
  %t0 = load i32, ptr %v205, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v207 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v207, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n8@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n9@@YAHUE@1@@Z"(i32 %a0) {
L0:
  %v219 = alloca [4 x i8], align 4
  %v221 = alloca i32, align 4
  %v222 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v219, align 4
  store i32 3, ptr %v222, align 4
  %t0 = load i32, ptr %v222, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v224 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v224, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?c1@n9@@YAHUE@1@@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n10@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v235 = alloca [1 x i8], align 1
  %v237 = alloca [1 x i8], align 1
  %v238 = alloca i32, align 4
  %v239 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v235, align 1
  store i32 3, ptr %v239, align 4
  %t0 = load i32, ptr %v239, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v241 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n10@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n11@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v256 = alloca [1 x i8], align 1
  %v258 = alloca i32, align 4
  %v259 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v256, align 1
  store i32 9, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v261 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n11@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n12@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v277 = alloca [1 x i8], align 1
  %v279 = alloca i32, align 4
  %v280 = alloca [4 x i8], align 4
  %v281 = alloca [4 x i8], align 4
  %v282 = alloca [4 x i8], align 4
  %v283 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v277, align 1
  store i32 16, ptr %v283, align 4
  %t0 = load i32, ptr %v283, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v285 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n12@@YAHUE@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c1@n13@@YAHUE@1@0@Z"(i8 %a0, i8 %a1) {
L0:
  %v300 = alloca [1 x i8], align 1
  %v301 = alloca [1 x i8], align 1
  %v303 = alloca i32, align 4
  %v304 = alloca i32, align 4
  %v305 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v300, align 1
  store i8 %a1, ptr %v301, align 1
  store i32 21, ptr %v305, align 4
  %t0 = load i32, ptr %v305, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v307 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"?c1@n13@@YAHUE@1@0@Z"(i8 %t1, i8 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c1@n14@@YAHUE@1@0@Z"(i8 %a0, i8 %a1) {
L0:
  %v314 = alloca [1 x i8], align 1
  %v315 = alloca [1 x i8], align 1
  %v317 = alloca i8, align 1
  %v318 = alloca i8, align 1
  %v319 = alloca i32, align 4
  store i8 %a0, ptr %v314, align 1
  store i8 %a1, ptr %v315, align 1
  %t0 = call zeroext i1 @"?same@n14@@YA_NAEBUE@1@0@Z"(ptr %v314, ptr %v314)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v317, align 1
  %t2 = call zeroext i1 @"?same@n14@@YA_NAEBUE@1@0@Z"(ptr %v314, ptr %v315)
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v318, align 1
  store i32 0, ptr %v319, align 4
  store i32 1, ptr %v319, align 4
  %t4 = load i8, ptr %v317, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = load i8, ptr %v318, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 %t5 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = load i32, ptr %v319, align 4
  %t13 = mul nsw i32 %t12, 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"?c1@n14@@YAHUE@1@0@Z"(i8 %t1, i8 %t0)
  ret i32 %t2
}

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  %v326 = alloca ptr, align 8
  %v328 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v326, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v328, align 8
  %t0 = load ptr, ptr %v326, align 8
  %t1 = call ptr @"?ad@n15@@YAPEBUE@1@AEBU21@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v326, align 8
  %t3 = icmp eq ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v328, align 8
  %t5 = call ptr @"?ad@n15@@YAPEBUE@1@AEBU21@@Z"(ptr %t4)
  %t6 = load ptr, ptr %v328, align 8
  %t7 = icmp eq ptr %t5, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  ret i1 %t8
}

define dso_local i32 @"?c1@n15@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v326 = alloca [1 x i8], align 1
  %v328 = alloca [1 x i8], align 1
  %v329 = alloca ptr, align 8
  %v330 = alloca ptr, align 8
  %v331 = alloca [16 x i8], align 8
  store i8 %a0, ptr %v326, align 1
  %t0 = call ptr @"?ad@n15@@YAPEBUE@1@AEBU21@@Z"(ptr %v326)
  store ptr %t0, ptr %v329, align 8
  %t1 = call ptr @"?ad@n15@@YAPEBUE@1@AEBU21@@Z"(ptr %v328)
  store ptr %t1, ptr %v330, align 8
  store ptr %v326, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v328, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v331, ptr align 8 %m0, i64 16, i1 false)
  %t3 = load ptr, ptr %v329, align 8
  %t4 = icmp eq ptr %t3, %v326
  %t5 = load ptr, ptr %v330, align 8
  %t6 = icmp eq ptr %t5, %v328
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = zext i1 %t4 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = load ptr, ptr %v329, align 8
  %t12 = load ptr, ptr %v330, align 8
  %t13 = icmp ne ptr %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = call zeroext i1 @"lambda.0"(ptr %v331)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 8
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define dso_local i32 @"?c2@n15@@YAHUE@1@@Z"(i8 %a0) {
L0:
  %v338 = alloca [1 x i8], align 1
  %v340 = alloca [16 x i8], align 8
  %v341 = alloca [16 x i8], align 8
  store i8 %a0, ptr %v338, align 1
  %t0 = call ptr @"??0W@n15@@QEAA@AEBUE@1@@Z"(ptr %v340, ptr %v338)
  %t1 = call ptr @"??0W@n15@@QEAA@AEBUE@1@@Z"(ptr %v341, ptr %v338)
  %t2 = load ptr, ptr %v340, align 8
  %t3 = icmp eq ptr %t2, %v338
  %t4 = load ptr, ptr %v341, align 8
  %t5 = icmp eq ptr %t4, %v338
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i1 %t3 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = getelementptr inbounds i8, ptr %v340, i64 8
  %t11 = icmp ne ptr %t10, %v338
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?c1@n15@@YAHUE@1@@Z"(i8 %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"?c2@n15@@YAHUE@1@@Z"(i8 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c1@n16@@YAHUE@1@0@Z"(i8 %a0, i8 %a1) {
L0:
  %v355 = alloca [1 x i8], align 1
  %v356 = alloca [1 x i8], align 1
  %v358 = alloca i32, align 4
  %v359 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v355, align 1
  store i8 %a1, ptr %v356, align 1
  store i32 7, ptr %v359, align 4
  %t0 = load i32, ptr %v359, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v361 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = load i8, ptr %m1, align 1
  %t2 = call i32 @"?c1@n16@@YAHUE@1@0@Z"(i8 %t1, i8 %t0)
  ret i32 %t2
}

define dso_local i32 @"?run@n17@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v380 = alloca i32, align 4
  store i32 7, ptr %v380, align 4
  %t0 = load i32, ptr %v380, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v380, align 4
  %t4 = load i32, ptr %v380, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v380, align 4
  %t8 = load i32, ptr %v380, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v380, align 4
  %t12 = load i32, ptr %v380, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v380, align 4
  %t16 = load i32, ptr %v380, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v380, align 4
  %t20 = load i32, ptr %v380, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v380, align 4
  %t24 = load i32, ptr %v380, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v380, align 4
  %t28 = load i32, ptr %v380, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v380, align 4
  %t32 = load i32, ptr %v380, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v380, align 4
  %t36 = load i32, ptr %v380, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v380, align 4
  %t40 = load i32, ptr %v380, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v380, align 4
  %t44 = load i32, ptr %v380, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v380, align 4
  %t48 = load i32, ptr %v380, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v380, align 4
  %t52 = load i32, ptr %v380, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v380, align 4
  %t56 = load i32, ptr %v380, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v380, align 4
  %t60 = load i32, ptr %v380, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v380, align 4
  %t64 = load i32, ptr %v380, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v380, align 4
  %t68 = load i32, ptr %v380, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?run@n17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v380, align 4
  %t72 = load i32, ptr %v380, align 4
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"??$g@U?$C@$00@n0@@U?$C@$01@2@@n0@@YAHU?$L@U?$C@$00@n0@@U?$C@$01@2@@0@@Z"(i8 %a0) comdat {
L0:
  %v67 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v67, align 1
  ret i32 2
}

$"??$g@U?$C@$00@n0@@U?$C@$01@2@@n0@@YAHU?$L@U?$C@$00@n0@@U?$C@$01@2@@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@U?$C@$02@n0@@@n0@@YAHU?$L@U?$C@$02@n0@@@0@@Z"(i8 %a0) comdat {
L0:
  %v71 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v71, align 1
  ret i32 1
}

$"??$h@U?$C@$02@n0@@@n0@@YAHU?$L@U?$C@$02@n0@@@0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?same@n14@@YA_NAEBUE@1@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v311 = alloca ptr, align 8
  %v312 = alloca ptr, align 8
  store ptr %a0, ptr %v311, align 8
  store ptr %a1, ptr %v312, align 8
  %t0 = load ptr, ptr %v311, align 8
  %t1 = load ptr, ptr %v312, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"?same@n14@@YA_NAEBUE@1@0@Z" = comdat any

define linkonce_odr dso_local ptr @"?ad@n15@@YAPEBUE@1@AEBU21@@Z"(ptr %a0) comdat {
L0:
  %v324 = alloca ptr, align 8
  store ptr %a0, ptr %v324, align 8
  %t0 = load ptr, ptr %v324, align 8
  ret ptr %t0
}

$"?ad@n15@@YAPEBUE@1@AEBU21@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@n15@@QEAA@AEBUE@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v336 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v336, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v336, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v336, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0W@n15@@QEAA@AEBUE@1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

