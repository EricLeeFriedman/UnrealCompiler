target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v70 = alloca [24 x i8], align 8
  store i32 4, ptr %v70, align 4
  %t0 = getelementptr inbounds i8, ptr %v70, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v70, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z"(ptr %v70)
  store i32 9, ptr %t2, align 4
  %t3 = load i32, ptr %v70, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v72 = alloca [24 x i8], align 8
  store i32 4, ptr %v72, align 4
  %t0 = getelementptr inbounds i8, ptr %v72, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v72, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z"(ptr %v72)
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v74 = alloca [24 x i8], align 8
  store i32 4, ptr %v74, align 4
  %t0 = getelementptr inbounds i8, ptr %v74, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v74, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %v74)
  store i32 9, ptr %t2, align 4
  %t3 = load i32, ptr %v74, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v76 = alloca [24 x i8], align 8
  store i32 4, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v76, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %v76)
  store i32 9, ptr %t2, align 4
  %t3 = load i32, ptr %v76, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v78 = alloca [24 x i8], align 8
  store i32 4, ptr %v78, align 4
  %t0 = getelementptr inbounds i8, ptr %v78, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v78, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$g4@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z"(ptr %v78)
  store i32 9, ptr %t2, align 4
  %t3 = load i32, ptr %v78, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v80 = alloca [24 x i8], align 8
  store i32 4, ptr %v80, align 4
  %t0 = getelementptr inbounds i8, ptr %v80, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v80, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$g5@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z"(ptr %v80)
  store i32 9, ptr %t2, align 4
  %t3 = load i32, ptr %v80, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v82 = alloca [24 x i8], align 8
  store i32 4, ptr %v82, align 4
  %t0 = getelementptr inbounds i8, ptr %v82, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v82, i64 16
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %v82)
  %t3 = sitofp i32 9 to double
  store double %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %v82, i64 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fptosi double %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v84, align 4
  %t4 = load i32, ptr %v84, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v84, align 4
  %t16 = load i32, ptr %v84, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v84, align 4
  %t20 = load i32, ptr %v84, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v84, align 4
  %t24 = load i32, ptr %v84, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v84, align 4
  %t28 = load i32, ptr %v84, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??$pick@$0A@V<lambda_1>@?1???$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %t1)
  ret ptr %t2
}

$"??$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??$pick@$01V<lambda_1>@?1???$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$01Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %t1)
  ret ptr %t2
}

$"??$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??$pick@$0A@V<lambda_1>@?1???$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get2@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %t1)
  ret ptr %t2
}

$"??$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??$pick@$0A@V<lambda_1>@?1???$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get3@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %t1)
  ret ptr %t2
}

$"??$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z" = comdat any

define internal ptr @"lambda.5"(ptr %closure, i8 %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v60 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  store i8 %a0, ptr %v60, align 1
  %t0 = load ptr, ptr %v57, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$g4@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"lambda.5"(ptr %m0, i8 %t1)
  ret ptr %t2
}

$"??$g4@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z" = comdat any

define internal ptr @"lambda.7"(ptr %closure, i8 %a0) {
L0:
  %v63 = alloca ptr, align 8
  %v66 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  store i8 %a0, ptr %v66, align 1
  %t0 = load ptr, ptr %v63, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$g5@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"lambda.7"(ptr %m0, i8 %t1)
  ret ptr %t2
}

$"??$g5@U?$col_@$MPEQuser@@H0A@@@Uuser@@@@YA?A_TAEAUuser@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??$pick@$00V<lambda_1>@?1???$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get@$00Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %t1)
  ret ptr %t2
}

$"??$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z" = comdat any

define internal ptr @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v52 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  store i8 %a0, ptr %v52, align 1
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define internal ptr @"lambda.10"(ptr %closure, i64 %a0, i8 %a1, i8 %a2, i8 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  store i8 %a3, ptr %v87, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"lambda.11"(ptr %t0, i8 %t1)
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$pick@$0A@V<lambda_1>@?1???$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  %t2 = load i8, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v46, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  %t4 = call ptr @"lambda.10"(ptr %v46, i64 %t3, i8 %t2, i8 %t1, i8 %t0)
  ret ptr %t4
}

$"??$pick@$0A@V<lambda_1>@?1???$get@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z" = comdat any

define internal ptr @"lambda.16"(ptr %closure, i8 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v52 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  store i8 %a0, ptr %v52, align 1
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call ptr @"?age@user@@QEBAAEBHXZ"(ptr %t0)
  ret ptr %t1
}

define internal ptr @"lambda.15"(ptr %closure, i64 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"lambda.16"(ptr %t0, i8 %t1)
  ret ptr %t2
}

define internal ptr @"lambda.14"(ptr %closure, i64 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v49, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"lambda.15"(ptr %v49, i64 %t1, i8 %t0)
  ret ptr %t2
}

define internal ptr @"lambda.13"(ptr %closure, i64 %a0, i8 %a1, i8 %a2, i8 %a3) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  store i8 %a3, ptr %v87, align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = load i8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v49, i64 8, i1 false)
  %t2 = load i64, ptr %m2, align 8
  %t3 = call ptr @"lambda.14"(ptr %v49, i64 %t2, i8 %t1, i8 %t0)
  ret ptr %t3
}

define linkonce_odr dso_local ptr @"??$pick@$01V<lambda_1>@?1???$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$01Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  %t2 = load i8, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v46, i64 8, i1 false)
  %t3 = load i64, ptr %m4, align 8
  %t4 = call ptr @"lambda.13"(ptr %v46, i64 %t3, i8 %t2, i8 %t1, i8 %t0)
  ret ptr %t4
}

$"??$pick@$01V<lambda_1>@?1???$get@$01Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@U?$col_@$MP8user@@EBAAEBHXZ1?age@1@QEBAAEBHXZ@@@@SA?A_TV<lambda_1>@?1???$get@$01Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z" = comdat any

define internal ptr @"lambda.19"(ptr %closure, i8 %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  store i8 %a0, ptr %v53, align 1
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define internal ptr @"lambda.18"(ptr %closure, i64 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"lambda.19"(ptr %t0, i8 %t1)
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$pick@$0A@V<lambda_1>@?1???$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get2@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m3, align 8
  %t3 = call ptr @"lambda.18"(ptr %v46, i64 %t2, i8 %t1, i8 %t0)
  ret ptr %t3
}

$"??$pick@$0A@V<lambda_1>@?1???$get2@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get2@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z" = comdat any

define internal ptr @"lambda.22"(ptr %closure, i8 %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v54 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  store i8 %a0, ptr %v54, align 1
  %t0 = load ptr, ptr %v43, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define internal ptr @"lambda.21"(ptr %closure, i64 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"lambda.22"(ptr %t0, i8 %t1)
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$pick@$0A@V<lambda_1>@?1???$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get3@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m3, align 8
  %t3 = call ptr @"lambda.21"(ptr %v46, i64 %t2, i8 %t1, i8 %t0)
  ret ptr %t3
}

$"??$pick@$0A@V<lambda_1>@?1???$get3@$0A@Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get3@$0A@Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z" = comdat any

define internal ptr @"lambda.26"(ptr %closure, i8 %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v52 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  store i8 %a0, ptr %v52, align 1
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 8 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

define internal ptr @"lambda.25"(ptr %closure, i64 %a0, i8 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"lambda.26"(ptr %t0, i8 %t1)
  ret ptr %t2
}

define internal ptr @"lambda.24"(ptr %closure, i64 %a0, i8 %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v28 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  store i64 %a0, ptr %v49, align 8
  store i8 %a1, ptr %v50, align 1
  store i8 %a2, ptr %v86, align 1
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v49, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"lambda.25"(ptr %v49, i64 %t1, i8 %t0)
  ret ptr %t2
}

define linkonce_odr dso_local ptr @"??$pick@$00V<lambda_1>@?1???$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get@$00Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %v28, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i8, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v46, i64 8, i1 false)
  %t2 = load i64, ptr %m3, align 8
  %t3 = call ptr @"lambda.24"(ptr %v46, i64 %t2, i8 %t1, i8 %t0)
  ret ptr %t3
}

$"??$pick@$00V<lambda_1>@?1???$get@$00Uuser@@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TAEAUuser@@@Z@@?$table@U?$col_@$MPEQuser@@H0A@@@U?$col_@$MPEQuser@@N07@@@@SA?A_TV<lambda_1>@?1???$get@$00Uuser@@@0@SA?A_TAEAUuser@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"?age@user@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  ret ptr %t1
}

$"?age@user@@QEBAAEBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

