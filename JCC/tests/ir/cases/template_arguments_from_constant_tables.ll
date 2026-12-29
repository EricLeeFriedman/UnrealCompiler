target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3PAHA" = dso_local global [3 x i32] [i32 4, i32 5, i32 6], align 4

@"?single@@3HA" = dso_local global i32 3, align 4

@"?fixed@@3QBHB" = internal constant [3 x i32] [i32 7, i32 8, i32 9], align 4

@"?places@@3QBQEBHB" = internal constant <{ ptr, ptr, ptr, ptr, [8 x i8] }> <{ ptr @"?numbers@@3PAHA", ptr getelementptr (i8, ptr @"?numbers@@3PAHA", i64 4), ptr getelementptr (i8, ptr @"?fixed@@3QBHB", i64 4), ptr @"?single@@3HA", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 16

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 2
}

@"?rows@@3QBURow@@B" = internal constant <{ ptr, ptr, [16 x i8], ptr, ptr }> <{ ptr @"?single@@3HA", ptr @"?one@@YAHXZ", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"lambda.0.invoke", ptr @.str.0 }>, align 16

@"?third@@3UNode@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?second@@3UNode@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?third@@3UNode@@B", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"?first@@3UNode@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?second@@3UNode@@B", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  %t0 = call i32 @"??$which@$1?numbers@@3PAHA@@YAHXZ"()
  %t1 = call i32 @"??$which@$C1?numbers@@3PAHA00@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$which@$C1?fixed@@3QBHB00@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$which@$0A@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$which@$1?single@@3HA@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v51, align 4
  %t13 = load i32, ptr %v51, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = call i32 @"??$refer@$C1?fixed@@3QBHB00@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$refer@$C1?numbers@@3PAHA01@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??$held@$C1?places@@3QBQEBHB02@@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$held@$C1?places@@3QBQEBHB03@@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v51, align 4
  %t26 = load i32, ptr %v51, align 4
  %t27 = mul nsw i32 %t26, 3
  %t28 = call i32 @"??$read@$1?single@@3HA@@YAHXZ"()
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??$read@$0A@@@YAHXZ"()
  %t31 = mul nsw i32 %t30, 10
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"??$call@$1?one@@YAHXZ@@YAHXZ"()
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"??$call@$1?__invoke@V<lambda_1>@rows@?A0x74C3D617@@@@@YAHXZ"()
  %t37 = mul nsw i32 %t36, 1000
  %t38 = add nsw i32 %t35, %t37
  %t39 = call i32 @"??$named@$0A@@@YAHXZ"()
  %t40 = mul nsw i32 %t39, 10000
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v51, align 4
  %t42 = load i32, ptr %v51, align 4
  %t43 = mul nsw i32 %t42, 3
  %t44 = call i32 @"??$sum@$1?first@@3UNode@@B@@YAHXZ"()
  %t45 = add nsw i32 %t43, %t44
  %t46 = call i32 @"??$sum@$1?second@@3UNode@@B@@YAHXZ"()
  %t47 = mul nsw i32 %t46, 10
  %t48 = add nsw i32 %t45, %t47
  %t49 = call i32 @"??$sum@$0A@@@YAHXZ"()
  %t50 = mul nsw i32 %t49, 100
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

define linkonce_odr dso_local i32 @"??$which@$1?numbers@@3PAHA@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$which@$1?numbers@@3PAHA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$C1?numbers@@3PAHA00@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$which@$C1?numbers@@3PAHA00@@@YAHXZ" = comdat any

define internal i32 @"??$which@$C1?fixed@@3QBHB00@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?fixed@@3QBHB", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$which@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$which@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$which@$1?single@@3HA@@YAHXZ" = comdat any

define internal i32 @"??$refer@$C1?fixed@@3QBHB00@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?fixed@@3QBHB", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$refer@$C1?numbers@@3PAHA01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$refer@$C1?numbers@@3PAHA01@@@YAHXZ" = comdat any

define internal i32 @"??$held@$C1?places@@3QBQEBHB02@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?places@@3QBQEBHB", i64 24
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr @"?places@@3QBQEBHB", i64 24
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define internal i32 @"??$held@$C1?places@@3QBQEBHB03@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?places@@3QBQEBHB", i64 32
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr @"?places@@3QBQEBHB", i64 32
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ %t5, %L1 ], [ 0, %L2 ]
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$read@$1?single@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?single@@3HA", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?single@@3HA", align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 9, %L2 ]
  ret i32 %t2
}

$"??$read@$1?single@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr null, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 9, %L2 ]
  ret i32 %t2
}

$"??$read@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$1?one@@YAHXZ@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?one@@YAHXZ"()
  ret i32 %t0
}

$"??$call@$1?one@@YAHXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$1?__invoke@V<lambda_1>@rows@?A0x74C3D617@@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.0.invoke"()
  ret i32 %t0
}

$"??$call@$1?__invoke@V<lambda_1>@rows@?A0x74C3D617@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$named@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 1
L1:
  ret i32 0
}

$"??$named@$0A@@@YAHXZ" = comdat any

define internal i32 @"??$sum@$1?first@@3UNode@@B@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?first@@3UNode@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$sum@$1?second@@3UNode@@B@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"??$sum@$1?second@@3UNode@@B@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?second@@3UNode@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$sum@$1?third@@3UNode@@B@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$sum@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$sum@$0A@@@YAHXZ" = comdat any

define internal i32 @"??$sum@$1?third@@3UNode@@B@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?third@@3UNode@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$sum@$0A@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

define internal i32 @"lambda.0.invoke"() {
L0:
  %r = call i32 @"lambda.0"(ptr null)
  ret i32 %r
}

