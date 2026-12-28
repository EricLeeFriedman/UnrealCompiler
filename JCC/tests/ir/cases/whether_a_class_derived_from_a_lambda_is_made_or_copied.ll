target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v59 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %v58 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  store i32 3, ptr %v58, align 4
  %t0 = call ptr @"??0Heavy@@QEAA@H@Z"(ptr %v59, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t1)
  %t3 = load i32, ptr %v58, align 4
  store i32 %t3, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t4 = load i32, ptr %m2, align 4
  %t5 = call i32 @"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 %t4)
  %t6 = mul nsw i32 %t5, 11
  %t7 = add nsw i32 %t2, %t6
  store ptr %v58, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m5, i64 8, i1 false)
  %t8 = load i64, ptr %m4, align 8
  %t9 = call i32 @"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %t8)
  %t10 = mul nsw i32 %t9, 13
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"??0Heavy@@QEAA@AEBU0@@Z"(ptr %m6, ptr %v59)
  %t13 = call i32 @"??$all@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %m6)
  %t14 = mul nsw i32 %t13, 17
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v60, align 4
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t18, %t17
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 %t20, 4
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 %t23, 8
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v60, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v60, align 4
  %t28 = load i32, ptr %v60, align 4
  %t29 = srem i32 %t28, 100003
  call void @"??1Heavy@@QEAA@XZ"(ptr %v59)
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Heavy@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Heavy@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v42, align 1
  %t0 = call i32 @"??$bits@U?$Plain@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$bits@U?$Kept@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$bits@U?$Any@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$all@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = call i32 @"??$bits@U?$Plain@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$bits@U?$Kept@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$bits@U?$Any@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$all@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v42 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v42, align 8
  %t0 = call i32 @"??$bits@U?$Plain@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$bits@U?$Kept@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$bits@U?$Any@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$all@V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Heavy@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Heavy@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = call i32 @"??$bits@U?$Plain@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$bits@U?$Kept@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 5
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$bits@U?$Any@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 7
  %t7 = add nsw i32 %t4, %t6
  call void @"??1Heavy@@QEAA@XZ"(ptr %a0)
  ret i32 %t7
}

$"??$all@V<lambda_4>@?1??run@@YAHXZ@@@YAHV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Heavy@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Heavy@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Plain@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Plain@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Kept@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Kept@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Any@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Any@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Plain@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Plain@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Kept@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Kept@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Any@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Any@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Plain@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Plain@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Kept@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Kept@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Any@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Any@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Plain@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Plain@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Kept@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Kept@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$bits@U?$Any@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

$"??$bits@U?$Any@V<lambda_4>@?1??run@@YAHXZ@@@@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

