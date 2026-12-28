target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  call void @"??1Str@@QEAA@XZ"(ptr %v61)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  ret i32 0
}

define internal float @"lambda.3"(ptr %closure, float %a0) {
L0:
  %v64 = alloca float, align 4
  store float %a0, ptr %v64, align 4
  %t0 = load float, ptr %v64, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, i16 %a0) {
L0:
  %v65 = alloca [2 x i8], align 1
  store i16 %a0, ptr %v65, align 1
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [2 x i8], align 1
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [2 x i8], align 1
  %m12 = alloca [4 x i8], align 4
  %v59 = alloca [1 x i8], align 1
  %v62 = alloca [2 x i8], align 1
  %v66 = alloca i32, align 4
  call void @"??$mk@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??1@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %v59, ptr %m1, ptr %m0)
  call void @"??$mk@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??1@YAHXZ@$$QEAV<lambda_5>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %v62, ptr %m4, ptr %m3, ptr %m2)
  %t0 = call i32 @"lambda.1"(ptr %v59, i32 42)
  %t1 = getelementptr inbounds i8, ptr %v59, i64 1
  %t2 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m5, ptr @.str.0)
  %t3 = load i32, ptr %m5, align 4
  %t4 = call i32 @"lambda.0"(ptr %t1, i32 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t0, %t5
  store i32 %t6, ptr %v66, align 4
  store i32 3, ptr %m6, align 4
  %t7 = getelementptr inbounds i8, ptr %v59, i64 1
  %t8 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m7, ptr @.str.0)
  %t9 = load i32, ptr %m7, align 4
  %t10 = call i32 @"lambda.0"(ptr %t7, i32 %t9)
  store i32 %t10, ptr %m8, align 4
  %t11 = call i32 @"??$cmp@HH@@YAHAEBH0@Z"(ptr %m8, ptr %m6)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = load i32, ptr %v66, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v66, align 4
  %t15 = getelementptr inbounds i8, ptr %v62, i64 2
  %t16 = load i16, ptr %m9, align 1
  %t17 = call i32 @"lambda.5"(ptr %t15, i16 %t16)
  %t18 = mul nsw i32 %t17, 7
  %t19 = call i32 @"lambda.4"(ptr %v62, i32 24)
  %t20 = add nsw i32 %t18, %t19
  %t21 = sub nsw i32 0, 1
  store i32 %t21, ptr %m10, align 4
  %t22 = getelementptr inbounds i8, ptr %v62, i64 2
  %t23 = load i16, ptr %m11, align 1
  %t24 = call i32 @"lambda.5"(ptr %t22, i16 %t23)
  store i32 %t24, ptr %m12, align 4
  %t25 = call i32 @"??$cmp@HH@@YAHAEBH0@Z"(ptr %m12, ptr %m10)
  %t26 = mul nsw i32 %t25, 5000
  %t27 = add nsw i32 %t20, %t26
  %t28 = load i32, ptr %v66, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v66, align 4
  %t30 = load i32, ptr %v66, align 4
  ret i32 %t30
}

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$mk@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??1@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  store ptr %a1, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call ptr @"??$fwd@V<lambda_2>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v68, align 8
  %t3 = call ptr @"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t2)
  %t4 = call ptr @"??0?$V@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??2@YAHXZ@@Z"(ptr %ret, ptr %t3, ptr %t1)
  ret void
}

$"??$mk@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$mk@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??1@YAHXZ@$$QEAV<lambda_5>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %ret, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  store ptr %a1, ptr %v69, align 8
  store ptr %a2, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call ptr @"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v69, align 8
  %t3 = call ptr @"??$fwd@V<lambda_4>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_4>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t2)
  %t4 = load ptr, ptr %v68, align 8
  %t5 = call ptr @"??$fwd@V<lambda_3>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t4)
  %t6 = call ptr @"??0?$V@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??2@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z"(ptr %ret, ptr %t5, ptr %t3, ptr %t1)
  ret void
}

$"??$mk@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@YA?A_T$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??1@YAHXZ@$$QEAV<lambda_5>@?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cmp@HH@@YAHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v55, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  %t5 = zext i1 %t4 to i32
  ret i32 %t5
}

$"??$cmp@HH@@YAHAEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_2>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_2>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??2@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??$fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 1
  %t4 = load ptr, ptr %v68, align 8
  %t5 = call ptr @"??$fwd@V<lambda_2>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t4)
  %t6 = call ptr @"??0?$V@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t3, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$V@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?1??run@@YAHXZ@$$QEAV<lambda_2>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_4>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_4>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_4>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_4>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_3>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_3>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??2@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v68, align 8
  store ptr %a2, ptr %v69, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??$fwd@V<lambda_3>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_3>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 1
  %t4 = load ptr, ptr %v69, align 8
  %t5 = call ptr @"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t4)
  %t6 = load ptr, ptr %v68, align 8
  %t7 = call ptr @"??$fwd@V<lambda_4>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_4>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t6)
  %t8 = call ptr @"??0?$V@V<lambda_4>@?1??run@@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z"(ptr %t3, ptr %t7, ptr %t5)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$V@V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_3>@?1??run@@YAHXZ@$$QEAV<lambda_4>@?1??2@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call ptr @"??$fwd@V<lambda_2>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$V@V<lambda_2>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@V<lambda_4>@?1??run@@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??$fwd@V<lambda_4>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_4>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 1
  %t4 = load ptr, ptr %v68, align 8
  %t5 = call ptr @"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t4)
  %t6 = call ptr @"??0?$V@V<lambda_5>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %t3, ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$V@V<lambda_4>@?1??run@@YAHXZ@V<lambda_5>@?1??2@YAHXZ@@@QEAA@$$QEAV<lambda_4>@?1??run@@YAHXZ@$$QEAV<lambda_5>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$V@V<lambda_5>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = call ptr @"??$fwd@V<lambda_5>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_5>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$V@V<lambda_5>@?1??run@@YAHXZ@$$V@@QEAA@$$QEAV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"foo\00", align 1

