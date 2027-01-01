target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v57, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v62 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v57, align 8
  store i8 %a0, ptr %v62, align 1
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v64 = alloca i8, align 1
  store i8 %a0, ptr %v64, align 1
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [8 x i8], align 8
  %v61 = alloca [8 x i8], align 4
  store i32 3, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = call ptr @"??0Ends@@QEAA@H@Z"(ptr %v58, i32 %t0)
  store ptr %v57, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 %m0, i64 8, i1 false)
  %t2 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v58)
  %t3 = getelementptr inbounds i8, ptr %v61, i64 4
  %t4 = load i32, ptr %v57, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v61)
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  %t7 = getelementptr inbounds i8, ptr %v61, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t6, ptr align 1 %t7, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v59, i64 8, i1 false)
  %t8 = load i64, ptr %m2, align 8
  %t9 = call i32 @"??$by_name@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(i64 %t8, ptr %m1)
  %t10 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v61)
  %t11 = getelementptr inbounds i8, ptr %m3, i64 4
  %t12 = getelementptr inbounds i8, ptr %v61, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t11, ptr align 1 %t12, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t13 = load i8, ptr %m4, align 1
  %t14 = call i32 @"??$by_name@V<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(i8 %t13, ptr %m3)
  %t15 = add nsw i32 %t9, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %v59, i64 8, i1 false)
  %t16 = load i64, ptr %m6, align 8
  %t17 = call i32 @"??$deduced@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i64 %t16)
  %t18 = add nsw i32 %t15, %t17
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %m8, i64 1, i1 false)
  %t19 = load i8, ptr %m7, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %v59, i64 8, i1 false)
  %t20 = load i64, ptr %m9, align 8
  %t21 = call i32 @"??$local@V<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z"(i64 %t20, i8 %t19)
  %t22 = add nsw i32 %t18, %t21
  %t23 = call i32 @"??$none@$$V@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %m10, ptr %v61)
  %t26 = getelementptr inbounds i8, ptr %m10, i64 4
  %t27 = getelementptr inbounds i8, ptr %v61, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t26, ptr align 1 %t27, i64 4, i1 false)
  %t28 = call i32 @"??$none@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %m10)
  %t29 = add nsw i32 %t24, %t28
  call void @"??1Ends@@QEAA@XZ"(ptr %v61)
  call void @"??1Ends@@QEAA@XZ"(ptr %v58)
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Ends@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Ends@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Ends@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_name@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v66 = alloca [8 x i8], align 8
  %v67 = alloca ptr, align 8
  %v32 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %v66, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  %t1 = load ptr, ptr %v67, align 8
  %t2 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %t4, i64 4, i1 false)
  %t5 = call i32 @"lambda.0"(ptr %v32, i32 1)
  %t6 = getelementptr inbounds i8, ptr %v32, i64 8
  %t7 = call i32 @"lambda.1"(ptr %t6, i8 99)
  %t8 = add nsw i32 %t5, %t7
  %t9 = getelementptr inbounds i8, ptr %v32, i64 8
  call void @"??1Ends@@QEAA@XZ"(ptr %t9)
  call void @"??1Ends@@QEAA@XZ"(ptr %a1)
  ret i32 %t8
}

$"??$by_name@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_name@V<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca ptr, align 8
  %v32 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v66, align 1
  store ptr %a1, ptr %v67, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v67, align 8
  %t1 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %v32, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v32, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = call i32 @"lambda.2"(ptr %v32, i32 1)
  %t5 = call i32 @"lambda.1"(ptr %v32, i8 99)
  %t6 = add nsw i32 %t4, %t5
  call void @"??1Ends@@QEAA@XZ"(ptr %v32)
  call void @"??1Ends@@QEAA@XZ"(ptr %a1)
  ret i32 %t6
}

$"??$by_name@V<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 5
}

define linkonce_odr dso_local i32 @"??$deduced@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca [8 x i8], align 8
  %v37 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %v66, i64 8, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v37, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v37, i64 8
  %t2 = call i32 @"lambda.4"(ptr %t1, ptr @.str.0)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$deduced@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$local@V<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z"(i64 %a0, i8 %a1) comdat {
L0:
  %v66 = alloca [8 x i8], align 8
  %v67 = alloca [1 x i8], align 1
  %v47 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v66, align 8
  store i8 %a1, ptr %v67, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %v66, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 7, ptr %t0, align 4
  %t1 = call i32 @"lambda.0"(ptr %v47, i32 1)
  %t2 = getelementptr inbounds i8, ptr %v47, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$local@V<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$none@$$V@@YAHXZ"() comdat {
L0:
  %v55 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 4, i1 false)
  store i32 4, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  ret i32 %t0
}

$"??$none@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$none@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v66 = alloca ptr, align 8
  %v55 = alloca [12 x i8], align 4
  store ptr %a0, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v66, align 8
  %t1 = call ptr @"??0Ends@@QEAA@AEBU0@@Z"(ptr %v55, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v55, i64 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v55, i64 8
  %t6 = load i32, ptr %t5, align 4
  call void @"??1Ends@@QEAA@XZ"(ptr %v55)
  call void @"??1Ends@@QEAA@XZ"(ptr %a0)
  ret i32 %t6
}

$"??$none@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Ends@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ends@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

