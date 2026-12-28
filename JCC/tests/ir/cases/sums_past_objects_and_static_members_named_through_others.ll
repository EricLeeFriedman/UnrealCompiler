target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?om@@3UM@@A" = dso_local global [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 4

@"?n@@3HA" = dso_local global i32 5, align 4

@"?arr@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?same@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = icmp eq ptr %t0, @"?N@C@@2HB"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$d@$C61?om@@3UM@@Ay@@02@$C61?1@3U2@A3@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 16
  %t1 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$d@$C61?om@@3UM@@Ay@@02@$C61?1@3U2@A3@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$C61?om@@3UM@@Ay@@01@$C61?1@3U2@A3@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 12
  %t1 = getelementptr inbounds i8, ptr @"?om@@3UM@@A", i64 4
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$d@$C61?om@@3UM@@Ay@@01@$C61?1@3U2@A3@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$5E?n@@3HA@$1?1@3HA@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?n@@3HA", i64 4
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @"?n@@3HA" to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$d@$5E?n@@3HA@$1?1@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$C1?arr@@3PAHA01@$1?1@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @"?arr@@3PAHA" to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$d@$C1?arr@@3PAHA01@$1?1@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@$C1?arr@@3PAHA02@$1?1@3PAHA@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 12
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @"?arr@@3PAHA" to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$d@$C1?arr@@3PAHA02@$1?1@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$v@$C1?arr@@3PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$v@$C1?arr@@3PAHA00@@@YAHXZ" = comdat any

define internal double @"lambda.0"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

define linkonce_odr dso_local void @"??$mk@N@@YA?A_PN@Z"(ptr sret([8 x i8]) align 8 %ret, double %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca double, align 8
  store double %a0, ptr %v32, align 8
  %t0 = load double, ptr %v32, align 8
  store double %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$mk@N@@YA?A_PN@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??$mk@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$mk@H@@YA?A_PH@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca ptr, align 8
  store i32 0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"??$d@$C61?om@@3UM@@Ay@@02@$C61?1@3U2@A3@0A@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v43, align 4
  %t4 = load i32, ptr %v43, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"??$d@$C61?om@@3UM@@Ay@@01@$C61?1@3U2@A3@0A@@@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v43, align 4
  %t8 = load i32, ptr %v43, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"??$d@$5E?n@@3HA@$1?1@3HA@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v43, align 4
  %t12 = load i32, ptr %v43, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"??$d@$C1?arr@@3PAHA01@$1?1@3PAHA@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v43, align 4
  %t16 = load i32, ptr %v43, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"??$d@$C1?arr@@3PAHA02@$1?1@3PAHA@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v43, align 4
  %t20 = load i32, ptr %v43, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"??$v@$C1?arr@@3PAHA00@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v43, align 4
  %t24 = load i32, ptr %v43, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"??$v@$C1?arr@@3PAHA00@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v43, align 4
  %t28 = load i32, ptr %v43, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = trunc i64 8 to i32
  %t31 = add nsw i32 %t29, %t30
  %t32 = trunc i64 4 to i32
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v43, align 4
  %t34 = load i32, ptr %v43, align 4
  %t35 = mul nsw i32 %t34, 31
  %t36 = call i32 @"??$f@$$V@@YAHXZ"()
  %t37 = add nsw i32 %t35, %t36
  %t38 = call i32 @"??$f@HH@@YAHHH@Z"(i32 1, i32 2)
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v43, align 4
  store ptr @"?N@C@@2HB", ptr %v45, align 8
  %t40 = load i32, ptr %v43, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = call i32 @"?same@@YAHAEBH@Z"(ptr @"?N@C@@2HB")
  %t43 = add nsw i32 %t41, %t42
  %t44 = load i32, ptr @"?g@@3HA", align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr @"?g@@3HA", align 4
  %t46 = call i32 @"?same@@YAHAEBH@Z"(ptr @"?N@C@@2HB")
  %t47 = add nsw i32 %t43, %t46
  %t48 = load ptr, ptr %v45, align 8
  %t49 = icmp eq ptr %t48, @"?N@C@@2HB"
  %t50 = zext i1 %t49 to i32
  %t51 = add nsw i32 %t47, %t50
  %t52 = load i32, ptr @"?g@@3HA", align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr @"?g@@3HA", align 4
  %t54 = load ptr, ptr %v45, align 8
  %t55 = icmp eq ptr @"?N@C@@2HB", %t54
  %t56 = zext i1 %t55 to i32
  %t57 = add nsw i32 %t51, %t56
  store i32 %t57, ptr %v43, align 4
  %t58 = load i32, ptr %v43, align 4
  %t59 = mul nsw i32 %t58, 31
  %t60 = load i32, ptr @"?g@@3HA", align 4
  %t61 = add nsw i32 %t59, %t60
  ret i32 %t61
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$f@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v39)
  ret i32 %t0
}

$"??$f@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v48, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v48, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$f@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v39 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load i32, ptr %v47, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.4"(ptr %v39)
  ret i32 %t3
}

$"??$f@HH@@YAHHH@Z" = comdat any

$"?N@C@@2HB" = comdat any

@"?N@C@@2HB" = linkonce_odr dso_local constant i32 3, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

