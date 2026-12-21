target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  ret i1 true
}

define internal zeroext i1 @"lambda.1"(ptr %closure) {
L0:
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v72, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v73, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v73, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = icmp sgt i64 %t5, %t6
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  ret i1 %t8
}

define internal zeroext i1 @"lambda.2"(ptr %closure) {
L0:
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

define internal zeroext i1 @"lambda.3"(ptr %closure) {
L0:
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  ret i1 false
L2:
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 8
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i8, align 1
  %v73 = alloca i64, align 8
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 8, i1 false)
  store i32 0, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??4FChoice@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %v70, i32 %t2)
  %t4 = load i32, ptr %v70, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v70, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v71, align 4
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %v72, align 1
  %t10 = sext i32 5 to i64
  store i64 %t10, ptr %v73, align 8
  %t11 = load i8, ptr %v72, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i8
  store i8 %t13, ptr %m3, align 1
  %t14 = getelementptr inbounds i8, ptr %m3, i64 8
  %t15 = load i64, ptr %v73, align 8
  store i64 %t15, ptr %t14, align 8
  %t16 = call ptr @"??$?0V<lambda_2>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m2, ptr %m3)
  %t17 = load i32, ptr %m2, align 4
  %t18 = call ptr @"??4FChoice@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %v70, i32 %t17)
  %t19 = getelementptr inbounds i8, ptr %v70, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = load i32, ptr %v71, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v71, align 4
  %t24 = call ptr @"??0FOne@@QEAA@H@Z"(ptr %v74, i32 3)
  store ptr %v72, ptr %m5, align 8
  %t25 = call ptr @"??$?0V<lambda_3>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %m4, ptr %m5)
  %t26 = load i32, ptr %m4, align 4
  %t27 = call ptr @"??4FOne@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %v74, i32 %t26)
  store i32 0, ptr %m7, align 4
  %t28 = call ptr @"??$?0H@?$Attr@_N@@QEAA@AEBH@Z"(ptr %m6, ptr %m7)
  %t29 = call ptr @"??0FTwo@@QEAA@AEBU?$Attr@_N@@@Z"(ptr %v75, ptr %m6)
  store ptr %v72, ptr %m9, align 8
  %t30 = call ptr @"??$?0V<lambda_4>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %m8, ptr %m9)
  %t31 = load i32, ptr %m8, align 4
  %t32 = call ptr @"??4FTwo@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %v75, i32 %t31)
  %t33 = load i32, ptr %v71, align 4
  %t34 = load i32, ptr %v74, align 4
  %t35 = mul nsw i32 %t34, 100000
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr %v75, align 4
  %t38 = mul nsw i32 %t37, 1000000
  %t39 = add nsw i32 %t36, %t38
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call zeroext i1 @"lambda.0"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4FChoice@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr %v40, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4FChoice@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 16 to i32
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call zeroext i1 @"lambda.1"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_2>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FOne@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v45, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FOne@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_3>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call zeroext i1 @"lambda.2"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_3>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4FOne@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4FOne@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$Attr@_N@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@?$Attr@_N@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FTwo@@QEAA@AEBU?$Attr@_N@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FTwo@@QEAA@AEBU?$Attr@_N@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_4>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  %t3 = load ptr, ptr %v22, align 8
  %t4 = call zeroext i1 @"lambda.3"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0V<lambda_4>@?1??run@@YAHXZ@@?$Fn@$$A6A_NXZ@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4FTwo@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = add nsw i32 2, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4FTwo@@QEAAAEAU0@U?$Fn@$$A6A_NXZ@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

