target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$n@HH$02@@YAH$$QEAY02$$CBU?$pr@$$CBHH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_1@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$n1@HH$02@@YAHAEAY02$$CBU?$pr@$$CBHH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$n2@HH$02@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 7, ptr %t2, align 4
  %t3 = call i32 @"??$n2@$$CBHH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = call i32 @"??$n2@$$CBHH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 7, ptr %t2, align 4
  %t3 = call i32 @"??$n1@HH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$m@H@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"?m1@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_8@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$m2@$02@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_9@@YAHXZ"() {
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
  store i32 7, ptr %t4, align 4
  %t5 = call i32 @"??$m2@$02@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %m0)
  ret i32 %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %m1 = alloca [16 x i8], align 4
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
  %t3 = call i32 @"??$r@H$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@H@Z"(ptr %m0, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 4, ptr %t6, align 4
  %t7 = call i32 @"??$r@H$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@H@Z"(ptr %m1, i32 5)
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v71, align 4
  %t4 = load i32, ptr %v71, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v71, align 4
  %t8 = load i32, ptr %v71, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v71, align 4
  %t12 = load i32, ptr %v71, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v71, align 4
  %t16 = load i32, ptr %v71, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v71, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  %t24 = load i32, ptr %v71, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v71, align 4
  %t28 = load i32, ptr %v71, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v71, align 4
  %t32 = load i32, ptr %v71, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v71, align 4
  %t36 = load i32, ptr %v71, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v71, align 4
  %t40 = load i32, ptr %v71, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v71, align 4
  %t44 = load i32, ptr %v71, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"??$n@HH$02@@YAH$$QEAY02$$CBU?$pr@$$CBHH@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = load ptr, ptr %v28, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 3, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t1, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

$"??$n@HH$02@@YAH$$QEAY02$$CBU?$pr@$$CBHH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n1@HH$02@@YAHAEAY02$$CBU?$pr@$$CBHH@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = load ptr, ptr %v34, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 3, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t1, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

$"??$n1@HH$02@@YAHAEAY02$$CBU?$pr@$$CBHH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n2@HH$02@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = load ptr, ptr %v40, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 3, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t1, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

$"??$n2@HH$02@@YAHAEAY02$$CBU?$pr@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n2@$$CBHH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load ptr, ptr %v40, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 2, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t1, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

$"??$n2@$$CBHH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n1@HH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load ptr, ptr %v34, align 8
  %t3 = sext i32 1 to i64
  %t4 = sub i64 2, %t3
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t1, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

$"??$n1@HH$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %a0) comdat {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$m@H@@YAHAEAY02$$CBU?$pr@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?m1@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?m1@@YAHAEAY02$$CBU?$pr@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m2@$02@@YAHAEAY02$$CBU?$pr@HH@@@Z"(ptr %a0) comdat {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$m2@$02@@YAHAEAY02$$CBU?$pr@HH@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@H$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %a0, ptr %v65, align 8
  store i32 %a1, ptr %v66, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load ptr, ptr %v65, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = add i64 %t1, %t8
  %t10 = load i32, ptr %v66, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = add i64 %t9, %t11
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

$"??$r@H$01@@YAHAEAY01$$CBU?$pr@$$CBHH@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

