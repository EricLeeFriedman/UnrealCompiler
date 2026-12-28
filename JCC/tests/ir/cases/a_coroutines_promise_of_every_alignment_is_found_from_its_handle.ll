target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?trace_hash@@3_KA" = comdat any

@"?trace_hash@@3_KA" = linkonce_odr dso_local global i64 1469598103934665603, comdat, align 8

$"?alive@@3HA" = comdat any

@"?alive@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$go@$03@@YAXXZ"()
  call void @"??$go@$07@@YAXXZ"()
  call void @"??$go@$0BA@@@YAXXZ"()
  call void @"??$go@$0CA@@@YAXXZ"()
  call void @"??$go@$0EA@@@YAXXZ"()
  call void @"??$go@$0IA@@@YAXXZ"()
  %t0 = call i32 @"?finish@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$go@$03@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$03@@YA?AU?$P@$03@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAAEAUpromise_type@?$P@$03@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@SA?AU12@AEAUpromise_type@?$P@$03@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAAEAUpromise_type@?$P@$03@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$03@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@$07@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$07@@YA?AU?$P@$07@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAAEAUpromise_type@?$P@$07@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@SA?AU12@AEAUpromise_type@?$P@$07@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAAEAUpromise_type@?$P@$07@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$07@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@$0BA@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAAEAUpromise_type@?$P@$0BA@@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0BA@@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAAEAUpromise_type@?$P@$0BA@@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$0BA@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@$0CA@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAAEAUpromise_type@?$P@$0CA@@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0CA@@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAAEAUpromise_type@?$P@$0CA@@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$0CA@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@$0EA@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAAEAUpromise_type@?$P@$0EA@@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0EA@@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAAEAUpromise_type@?$P@$0EA@@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$0EA@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$go@$0IA@@@YAXXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v122 = alloca [8 x i8], align 8
  %v123 = alloca ptr, align 8
  %t0 = call i64 @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z"(i32 5)
  store i64 %t0, ptr %v122, align 8
  br label %L1
L1:
  %t1 = call zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBA_NXZ"(ptr %v122)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAAEAUpromise_type@?$P@$0IA@@@XZ"(ptr %v122)
  store ptr %t3, ptr %v123, align 8
  %t4 = load ptr, ptr %v123, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  call void @"?note@@YAX_K@Z"(i64 %t9)
  %t10 = load ptr, ptr %v123, align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  call void @"?note@@YAX_K@Z"(i64 %t15)
  %t16 = load ptr, ptr %v123, align 8
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  call void @"?note@@YAX_K@Z"(i64 %t21)
  %t22 = load ptr, ptr %v123, align 8
  %t23 = load ptr, ptr %v122, align 8
  %t24 = ptrtoint ptr %t22 to i64
  %t25 = ptrtoint ptr %t23 to i64
  %t26 = sub i64 %t24, %t25
  call void @"?note@@YAX_K@Z"(i64 %t26)
  %t27 = load ptr, ptr %v123, align 8
  %t28 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0IA@@@@Z"(ptr %t27)
  store i64 %t28, ptr %m0, align 8
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %v122, align 8
  %t31 = icmp eq ptr %t29, %t30
  %t32 = zext i1 %t31 to i64
  call void @"?note@@YAX_K@Z"(i64 %t32)
  %t33 = call ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAPEAXXZ"(ptr %v122)
  %t34 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %t33)
  store i64 %t34, ptr %m1, align 8
  call void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %m1)
  br label %L1
L3:
  %t35 = call ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAAEAUpromise_type@?$P@$0IA@@@XZ"(ptr %v122)
  %t36 = sext i32 2 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = sext i32 %t39 to i64
  call void @"?note@@YAX_K@Z"(i64 %t40)
  call void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAXXZ"(ptr %v122)
  ret void
}

$"??$go@$0IA@@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?finish@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  call void @"?note@@YAX_K@Z"(i64 %t1)
  %t2 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t3 = sext i32 1073741823 to i64
  %t4 = and i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"?finish@@YAHXZ" = comdat any

define private void @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$03@@YA?AU?$P@$03@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$03@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$03@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$03@@YA?AU?$P@$03@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$03@@YA?AU?$P@$03@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAAEAUpromise_type@?$P@$03@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 4, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAAEAUpromise_type@?$P@$03@@XZ" = comdat any

define linkonce_odr dso_local void @"?note@@YAX_K@Z"(i64 %a0) comdat {
L0:
  %v62 = alloca i64, align 8
  store i64 %a0, ptr %v62, align 8
  %t0 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t1 = load i64, ptr %v62, align 8
  %t2 = xor i64 %t0, %t1
  %t3 = mul i64 %t2, 1099511628211
  store i64 %t3, ptr @"?trace_hash@@3_KA", align 8
  %t4 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t5 = sext i32 29 to i64
  %t6 = lshr i64 %t4, %t5
  %t7 = load i64, ptr @"?trace_hash@@3_KA", align 8
  %t8 = xor i64 %t7, %t6
  store i64 %t8, ptr @"?trace_hash@@3_KA", align 8
  ret void
}

$"?note@@YAX_K@Z" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@SA?AU12@AEAUpromise_type@?$P@$03@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 4, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@SA?AU12@AEAUpromise_type@?$P@$03@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v24, align 8
  store ptr null, ptr %v30, align 8
  %t0 = load ptr, ptr %v24, align 8
  store ptr %t0, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v30, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"?resume@?$coroutine_handle@X@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.resume(ptr %t1)
  ret void
}

$"?resume@?$coroutine_handle@X@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@QEBAXXZ" = comdat any

define private void @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$07@@YA?AU?$P@$07@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$07@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$07@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$07@@YA?AU?$P@$07@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$07@@YA?AU?$P@$07@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAAEAUpromise_type@?$P@$07@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 8, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAAEAUpromise_type@?$P@$07@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@SA?AU12@AEAUpromise_type@?$P@$07@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 8, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@SA?AU12@AEAUpromise_type@?$P@$07@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@QEBAXXZ" = comdat any

define private void @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$0BA@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$0BA@@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$0BA@@@YA?AU?$P@$0BA@@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAAEAUpromise_type@?$P@$0BA@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 16, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAAEAUpromise_type@?$P@$0BA@@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0BA@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 16, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0BA@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@QEBAXXZ" = comdat any

define private void @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [32 x i8], align 32
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$0CA@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$0CA@@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$0CA@@@YA?AU?$P@$0CA@@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAAEAUpromise_type@?$P@$0CA@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 32, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAAEAUpromise_type@?$P@$0CA@@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0CA@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 32, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0CA@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@QEBAXXZ" = comdat any

define private void @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [64 x i8], align 64
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$0EA@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$0EA@@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$0EA@@@YA?AU?$P@$0EA@@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAAEAUpromise_type@?$P@$0EA@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 64, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAAEAUpromise_type@?$P@$0EA@@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0EA@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 64, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0EA@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@QEBAXXZ" = comdat any

define private void @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__0"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__1"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define private void @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__2"(ptr %coro.awaiter, ptr %coro.frame) alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %t0 = call i64 @"?from_address@?$coroutine_handle@X@std@@SA?AU12@PEAX@Z"(ptr %coro.frame)
  store i64 %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  call void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %coro.awaiter, i64 %t1)
  ret void
}

define linkonce_odr dso_local i64 @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z"(i32 %a0) presplitcoroutine comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [128 x i8], align 128
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v115 = alloca i32, align 4
  %v118 = alloca [3 x i8], align 1
  store i32 %a0, ptr %v115, align 4
  %coro.id = call token @llvm.coro.id(i32 16, ptr %m1, ptr null, ptr null)
  %coro.alloc = call i1 @llvm.coro.alloc(token %coro.id)
  br i1 %coro.alloc, label %L4, label %L5
L4:
  %coro.size = call i64 @llvm.coro.size.i64()
  %coro.new = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 %coro.size)
  br label %L5
L5:
  %coro.memory = phi ptr [ null, %L0 ], [ %coro.new, %L4 ]
  %coro.frame = call ptr @llvm.coro.begin(token %coro.id, ptr %coro.memory)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?get_return_object@promise_type@?$P@$0IA@@@QEAA?AU2@XZ"(ptr %m1, ptr sret([8 x i8]) align 8 %m0)
  call void @"?initial_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m2)
  %t2 = call zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %m2)
  br i1 %t2, label %L7, label %L6
L6:
  %t3 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m2, ptr %coro.frame, ptr @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__0") nounwind
  %t4 = call i8 @llvm.coro.suspend(token %t3, i1 false)
  switch i8 %t4, label %L3 [
    i8 0, label %L7
    i8 1, label %L8
  ]
L8:
  br label %L2
L7:
  call void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 1 %v118, i8 0, i64 3, i1 false)
  %t5 = trunc i32 1 to i8
  store i8 %t5, ptr %v118, align 1
  %t6 = getelementptr inbounds i8, ptr %v118, i64 1
  %t7 = trunc i32 2 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v118, i64 2
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  br label %L9
L9:
  %t10 = load i32, ptr %v115, align 4
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %L10, label %L11
L10:
  %t12 = load i32, ptr %v115, align 4
  %t13 = add nsw i32 %t12, -1
  store i32 %t13, ptr %v115, align 4
  call void @"?yield_value@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %m1, ptr sret([1 x i8]) align 1 %m3, i32 %t12)
  %t14 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m3)
  br i1 %t14, label %L13, label %L12
L12:
  %t15 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m3, ptr %coro.frame, ptr @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__1") nounwind
  %t16 = call i8 @llvm.coro.suspend(token %t15, i1 false)
  switch i8 %t16, label %L3 [
    i8 0, label %L13
    i8 1, label %L14
  ]
L14:
  br label %L2
L13:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m3)
  %t17 = load i32, ptr %v115, align 4
  %t18 = srem i32 %t17, 3
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %v118, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = add i8 %t21, 1
  store i8 %t22, ptr %t20, align 1
  %t23 = sext i8 %t21 to i64
  call void @"?note@@YAX_K@Z"(i64 %t23)
  br label %L9
L11:
  call void @"?return_void@promise_type@?$P@$0IA@@@QEAAXXZ"(ptr %m1)
  br label %L1
L1:
  call void @"?final_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %m1, ptr sret([1 x i8]) align 1 %m4)
  %t24 = call zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %m4)
  br i1 %t24, label %L16, label %L15
L15:
  %t25 = call token @llvm.coro.save(ptr null)
  call void @llvm.coro.await.suspend.void(ptr %m4, ptr %coro.frame, ptr @"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z.__await_suspend_wrapper__2") nounwind
  %t26 = call i8 @llvm.coro.suspend(token %t25, i1 true)
  switch i8 %t26, label %L3 [
    i8 0, label %L16
    i8 1, label %L17
  ]
L17:
  br label %L2
L16:
  call void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %m4)
  br label %L2
L2:
  %t27 = call ptr @llvm.coro.free(token %coro.id, ptr %coro.frame)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L18, label %L19
L18:
  %t29 = call i64 @llvm.coro.size.i64()
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 %t29)
  br label %L19
L19:
  br label %L3
L3:
  %coro.end = call i1 @llvm.coro.end(ptr null, i1 false, token none)
  %t30 = load i64, ptr %m0, align 8
  ret i64 %t30
}

$"??$c@$0IA@@@YA?AU?$P@$0IA@@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?done@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i1 @llvm.coro.done(ptr %t1)
  ret i1 %t2
}

$"?done@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAAEAUpromise_type@?$P@$0IA@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @llvm.coro.promise(ptr %t1, i32 128, i1 false)
  ret ptr %t2
}

$"?promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAAEAUpromise_type@?$P@$0IA@@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0IA@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v36, align 8
  store ptr null, ptr %v46, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @llvm.coro.promise(ptr %t0, i32 128, i1 true)
  store ptr %t1, ptr %v46, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

$"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0IA@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?address@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?address@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local void @"?destroy@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @llvm.coro.destroy(ptr %t1)
  ret void
}

$"?destroy@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$03@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$03@@@std@@SA?AU12@AEAUpromise_type@?$P@$03@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$03@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_never@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?await_ready@suspend_never@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v57, align 8
  ret void
}

$"?await_suspend@suspend_never@std@@QEBAXU?$coroutine_handle@X@2@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@suspend_never@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@suspend_never@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?await_ready@suspend_always@std@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?await_ready@suspend_always@std@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v51, align 8
  ret void
}

$"?await_suspend@suspend_always@std@@QEBAXU?$coroutine_handle@X@2@@Z" = comdat any

define linkonce_odr dso_local void @"?await_resume@suspend_always@std@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?await_resume@suspend_always@std@@QEBAXXZ" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$03@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$03@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$03@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$07@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$07@@@std@@SA?AU12@AEAUpromise_type@?$P@$07@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$07@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$07@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$07@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$07@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$0BA@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0BA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0BA@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$0BA@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$0BA@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$0BA@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$0BA@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$0CA@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0CA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0CA@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$0CA@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$0CA@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$0CA@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$0CA@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$0EA@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0EA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0EA@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$0EA@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$0EA@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$0EA@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$0EA@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?get_return_object@promise_type@?$P@$0IA@@@QEAA?AU2@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?from_promise@?$coroutine_handle@Upromise_type@?$P@$0IA@@@@std@@SA?AU12@AEAUpromise_type@?$P@$0IA@@@@Z"(ptr %t0)
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?get_return_object@promise_type@?$P@$0IA@@@QEAA?AU2@XZ" = comdat any

define linkonce_odr dso_local void @"?initial_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_never@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?initial_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_never@std@@XZ" = comdat any

define linkonce_odr dso_local void @"?yield_value@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v109 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 %t0, ptr %t4, align 4
  ret void
}

$"?yield_value@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"?return_void@promise_type@?$P@$0IA@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 77, ptr %t3, align 4
  ret void
}

$"?return_void@promise_type@?$P@$0IA@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?final_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?final_suspend@promise_type@?$P@$0IA@@@QEAA?AUsuspend_always@std@@XZ" = comdat any

declare token @llvm.coro.id(i32, ptr readnone, ptr nocapture readonly, ptr)

declare i1 @llvm.coro.alloc(token)

declare i64 @llvm.coro.size.i64()

declare ptr @llvm.coro.begin(token, ptr writeonly)

declare token @llvm.coro.save(ptr)

declare i8 @llvm.coro.suspend(token, i1)

declare ptr @llvm.coro.free(token, ptr nocapture readonly)

declare i1 @llvm.coro.end(ptr, i1, token)

declare void @llvm.coro.await.suspend.void(ptr, ptr, ptr)

declare i1 @llvm.coro.done(ptr)

declare ptr @llvm.coro.promise(ptr, i32, i1)

declare void @llvm.coro.resume(ptr)

declare void @llvm.coro.destroy(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

