target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?captures@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v16, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v17, align 8
  ret i32 7
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v18, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v16, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v18, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v16 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v16, align 8
  ret i32 2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v16 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$call@V<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@@YAHV<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@Z"(i64 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?captures@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %v16 = alloca i32, align 4
  %v17 = alloca double, align 8
  %v18 = alloca i8, align 1
  %v19 = alloca i32, align 4
  store i32 1, ptr %v16, align 4
  store double 0x4004000000000000, ptr %v17, align 8
  %t0 = trunc i32 3 to i8
  store i8 %t0, ptr %v18, align 1
  store ptr %v16, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load double, ptr %v17, align 8
  store double %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call i32 @"??$call@V<lambda_1>@?0??captures@@YAHXZ@@@YAHV<lambda_1>@?0??captures@@YAHXZ@@Z"(ptr %m0)
  store i32 %t3, ptr %v19, align 4
  %t4 = load i8, ptr %v18, align 1
  store i8 %t4, ptr %m3, align 1
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v16, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 16
  %t7 = load double, ptr %v17, align 8
  store double %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 24, i1 false)
  %t8 = call i32 @"??$call@V<lambda_2>@?0??captures@@YAHXZ@@@YAHV<lambda_2>@?0??captures@@YAHXZ@@Z"(ptr %m2)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = load i32, ptr %v19, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v19, align 4
  store ptr %v16, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t12 = load i64, ptr %m4, align 8
  %t13 = call i32 @"??$call@V<lambda_3>@?0??captures@@YAHXZ@@@YAHV<lambda_3>@?0??captures@@YAHXZ@@Z"(i64 %t12)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = load i32, ptr %v19, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v19, align 4
  store ptr %v18, ptr %m7, align 8
  %t17 = getelementptr inbounds i8, ptr %m7, i64 8
  %t18 = load i32, ptr %v16, align 4
  store i32 %t18, ptr %t17, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 16, i1 false)
  %t19 = call i32 @"??$call@V<lambda_4>@?0??captures@@YAHXZ@@@YAHV<lambda_4>@?0??captures@@YAHXZ@@Z"(ptr %m6)
  %t20 = mul nsw i32 %t19, 10000000
  %t21 = load i32, ptr %v19, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v19, align 4
  %t23 = load i32, ptr %v19, align 4
  ret i32 %t23
}

$"?captures@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??captures@@YAHXZ@@@YAHV<lambda_1>@?0??captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  %t2 = trunc i64 16 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@V<lambda_1>@?0??captures@@YAHXZ@@@YAHV<lambda_1>@?0??captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@?0??captures@@YAHXZ@@@YAHV<lambda_2>@?0??captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0)
  %t2 = trunc i64 24 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@V<lambda_2>@?0??captures@@YAHXZ@@@YAHV<lambda_2>@?0??captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@@YAHV<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.3"(ptr %v12)
  %t1 = trunc i64 8 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$call@V<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@@YAHV<lambda_1>@?0???R<lambda_3>@?0??captures@@YAHXZ@QEBA?A?<auto>@@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3>@?0??captures@@YAHXZ@@@YAHV<lambda_3>@?0??captures@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = call i32 @"lambda.2"(ptr %v12)
  %t1 = trunc i64 8 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$call@V<lambda_3>@?0??captures@@YAHXZ@@@YAHV<lambda_3>@?0??captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_4>@?0??captures@@YAHXZ@@@YAHV<lambda_4>@?0??captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = call i32 @"lambda.4"(ptr %t0)
  %t2 = trunc i64 16 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@V<lambda_4>@?0??captures@@YAHXZ@@@YAHV<lambda_4>@?0??captures@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

