target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 0, ptr %t0, align 4
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"??$put@H@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAH_N$$QEAH@Z"(ptr %v35, i1 zeroext false, ptr %m0)
  store i32 %t1, ptr %v36, align 4
  store i32 40, ptr %m1, align 4
  %t2 = call i32 @"??$put@H@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAH_N$$QEAH@Z"(ptr %v35, i1 zeroext true, ptr %m1)
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v36, align 4
  store i32 500, ptr %m2, align 4
  %t5 = call i32 @"??$put@H@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAH_N$$QEAH@Z"(ptr %v35, i1 zeroext false, ptr %m2)
  %t6 = load i32, ptr %v36, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v36, align 4
  %t8 = load i32, ptr %v36, align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = call i32 @"??$sum@HHH@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAHHHH@Z"(ptr %v35, i32 1, i32 2, i32 3)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = load i32, ptr %v34, align 4
  %t2 = icmp eq i32 %t0, %t1
  ret i1 %t2
}

define internal i32 @"??$put@H@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAH_N$$QEAH@Z"(ptr %this, i1 zeroext %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v38 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v22, align 1
  store ptr %a1, ptr %v38, align 8
  %t1 = load i8, ptr %v22, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call zeroext i1 @"lambda.0"(ptr %t3, i32 1, i32 1)
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  br label %L5
L4:
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call ptr @"??$forwarded@H@@YA$$QEAHAEAH@Z"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v30, align 4
  %t9 = load i32, ptr %v30, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t9
  store i32 %t13, ptr %t11, align 4
  br label %L5
L5:
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  ret i32 %t16
}

define internal i32 @"??$sum@HHH@?$Table@V<lambda_1_>@?1??run@@YAHXZ@@@QEAAHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  store i32 %a2, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"lambda.0"(ptr %t0, i32 2, i32 2)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 200, %L2 ]
  store i32 %t2, ptr %v31, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = load i32, ptr %v38, align 4
  %t5 = add nsw i32 0, %t4
  %t6 = load i32, ptr %v39, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v40, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t3, %t9
  %t11 = trunc i64 3 to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$forwarded@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$forwarded@H@@YA$$QEAHAEAH@Z" = comdat any

