target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  %t1 = sub nsw i32 %t0, 7
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v84 = alloca [16 x i8], align 8
  %v87 = alloca i32, align 4
  %v89 = alloca [12 x i8], align 4
  %t0 = call i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@@YAHH@Z"(i32 20)
  %t1 = call i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@@YAHH@Z"(i32 20)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$plain@$1?__invoke@V<lambda_1>@?1??run@@YAHXZ@@@@YAHH@Z"(i32 8)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@@YAHH@Z"(i32 4)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v87, align 4
  %t10 = call i32 @"??$pair@$1?__invoke@V<lambda_3>@?1??run@@YAHXZ@@@@YAHHH@Z"(i32 3, i32 4)
  %t11 = call i32 @"??$pair@$1?__invoke@V<lambda_4>@?1??run@@YAHXZ@@@@YAHHH@Z"(i32 3, i32 4)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@1@@H00@@@YAHHH@Z"(i32 1, i32 2)
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@@YAHHH@Z"(i32 1, i32 2)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$inside@H@@YAHH@Z"(i32 1)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"??$inside@D@@YAHD@Z"(i8 1)
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr %v87, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v87, align 4
  store i32 7, ptr %v89, align 4
  %t23 = getelementptr inbounds i8, ptr %v89, i64 4
  store i32 1, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v89, i64 8
  store i32 2, ptr %t24, align 4
  %t25 = load i32, ptr %v87, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = call i32 @"?sum@Derived@@QEAAHXZ"(ptr %v89)
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@", align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = getelementptr inbounds i8, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@", i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@@YAHH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = sub nsw i32 %t0, 9
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@", align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = getelementptr inbounds i8, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@", i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$plain@$1?__invoke@V<lambda_1>@?1??run@@YAHXZ@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = call i32 @"lambda.0.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$plain@$1?__invoke@V<lambda_1>@?1??run@@YAHXZ@@@@YAHH@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = load i32, ptr %v88, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@", align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = getelementptr inbounds i8, ptr @"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@", i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$apply@$2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@@YAHH@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v80 = alloca i32, align 4
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  store i32 %a1, ptr %v81, align 4
  %t0 = load i32, ptr %v80, align 4
  %t1 = load i32, ptr %v81, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$pair@$1?__invoke@V<lambda_3>@?1??run@@YAHXZ@@@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = load i32, ptr %v42, align 4
  %t2 = call i32 @"lambda.3.invoke"(i32 %t1, i32 %t0)
  ret i32 %t2
}

$"??$pair@$1?__invoke@V<lambda_3>@?1??run@@YAHXZ@@@@YAHHH@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = load i32, ptr %v83, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$pair@$1?__invoke@V<lambda_4>@?1??run@@YAHXZ@@@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = load i32, ptr %v42, align 4
  %t2 = call i32 @"lambda.4.invoke"(i32 %t1, i32 %t0)
  ret i32 %t2
}

$"??$pair@$1?__invoke@V<lambda_4>@?1??run@@YAHXZ@@@@YAHHH@Z" = comdat any

define internal zeroext i1 @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@1@@H00@@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr @"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@0@@H00@@", align 8
  %t1 = load i32, ptr %v48, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = call zeroext i1 %t0(i32 %t2, i32 %t1)
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v47, align 4
  br label %L3
L2:
  %t5 = load i32, ptr %v48, align 4
  %t6 = getelementptr inbounds i8, ptr @"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@0@@H00@@", i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t5, %t7
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@1@@H00@@@YAHHH@Z" = comdat any

define internal zeroext i1 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  store i32 %a1, ptr %v86, align 4
  %t0 = load i32, ptr %v85, align 4
  %t1 = load i32, ptr %v86, align 4
  %t2 = icmp sgt i32 %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr @"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@", align 8
  %t1 = load i32, ptr %v48, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = call zeroext i1 %t0(i32 %t2, i32 %t1)
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v47, align 4
  br label %L3
L2:
  %t5 = load i32, ptr %v48, align 4
  %t6 = getelementptr inbounds i8, ptr @"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@", i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t5, %t7
  br label %L3
L3:
  %t9 = phi i32 [ %t4, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

$"??$first@$2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inside@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = call i32 @"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@H@@YAHH@Z@@@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$inside@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$inside@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v52 = alloca i8, align 1
  %v55 = alloca ptr, align 8
  store i8 %a0, ptr %v52, align 1
  %t0 = load i8, ptr %v52, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = call i32 @"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@D@@YAHD@Z@@@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

$"??$inside@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@Derived@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr %v70, align 4
  store i32 3, ptr %v71, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v71, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"?sum@Derived@@QEAAHXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@H@@YAHH@Z@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = call i32 @"lambda.7.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@H@@YAHH@Z@@@@YAHH@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@D@@YAHD@Z@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = call i32 @"lambda.8.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$plain@$1?__invoke@V<lambda_1>@?1???$inside@D@@YAHD@Z@@@@YAHH@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.73.0" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.0.invoke", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@"static.77.1" = internal constant <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

$"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@" = comdat any

@"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_1>@?1??run@@YAHXZ@@H01@@" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.0.invoke", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, comdat, align 8

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

$"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@" = comdat any

@"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_2>@?1??run@@YAHXZ@@H01@@" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.1.invoke", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, comdat, align 8

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

$"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@" = comdat any

@"??__N2UStep@@P6AHH@ZE?__invoke@V<lambda_533_arg>@?A0x74C3D617@@@H02@@" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.2.invoke", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 8

define internal i32 @"lambda.3.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0, i32 %a1)
  ret i32 %r
}

define internal i32 @"lambda.4.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0, i32 %a1)
  ret i32 %r
}

define internal zeroext i1 @"lambda.5.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call zeroext i1 @"lambda.5"(ptr null, i32 %a0, i32 %a1)
  ret i1 %r
}

$"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@0@@H00@@" = comdat any

@"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_1>@less@0@@H00@@" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.5.invoke", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, comdat, align 8

define internal zeroext i1 @"lambda.6.invoke"(i32 %a0, i32 %a1) {
L0:
  %r = call zeroext i1 @"lambda.6"(ptr null, i32 %a0, i32 %a1)
  ret i1 %r
}

$"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@" = comdat any

@"??__N2UOrder@@P6A_NHH@ZE?__invoke@V<lambda_5>@?1??run@@YAHXZ@@H04@@" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @"lambda.6.invoke", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, comdat, align 8

define internal i32 @"lambda.7.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.7"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.8.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.8"(ptr null, i32 %a0)
  ret i32 %r
}

