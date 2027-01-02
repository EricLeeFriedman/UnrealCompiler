target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v63, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca [1 x i8], align 1
  %v66 = alloca [4 x i8], align 4
  %v68 = alloca [1 x i8], align 1
  %v70 = alloca [8 x i8], align 8
  %v71 = alloca [16 x i8], align 8
  %v72 = alloca [8 x i8], align 8
  %v73 = alloca [32 x i8], align 8
  %v74 = alloca [32 x i8], align 8
  %v75 = alloca [40 x i8], align 8
  %v76 = alloca i32, align 4
  %v77 = alloca [6 x i32], align 4
  %v78 = alloca i32, align 4
  store i32 4, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v64, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v63, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v66, ptr align 4 %m1, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v68, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v64, i64 1, i1 false)
  %t1 = load i8, ptr %m3, align 1
  %t2 = call ptr @"??0?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v70, i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v66, i64 4, i1 false)
  %t3 = load i32, ptr %m4, align 4
  %t4 = call ptr @"??0?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v71, i32 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 %v68, i64 1, i1 false)
  %t5 = load i8, ptr %m5, align 1
  %t6 = call ptr @"??0?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %v72, i8 %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v66, i64 4, i1 false)
  %t7 = load i32, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v64, i64 1, i1 false)
  %t8 = load i8, ptr %m7, align 1
  %t9 = call ptr @"??0?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z"(ptr %v73, i8 %t8, i32 %t7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %v68, i64 1, i1 false)
  %t10 = load i8, ptr %m8, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v66, i64 4, i1 false)
  %t11 = load i32, ptr %m9, align 4
  %t12 = call ptr @"??0?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@Z"(ptr %v74, i32 %t11, i8 %t10)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v66, i64 4, i1 false)
  %t13 = load i32, ptr %m10, align 4
  %t14 = call ptr @"??0?$Same@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v75, i32 %t13)
  store i32 0, ptr %v76, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 24, i1 false)
  %t15 = call i32 @"??$casts@U?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %v70, ptr %v70)
  store i32 %t15, ptr %v77, align 4
  %t16 = getelementptr inbounds i8, ptr %v77, i64 4
  %t17 = call i32 @"??$casts@U?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %v71, ptr %v71)
  store i32 %t17, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v77, i64 8
  %t19 = call i32 @"??$casts@U?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@Z"(ptr %v72, ptr %v72)
  store i32 %t19, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %v77, i64 12
  %t21 = call i32 @"??$casts@U?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@Z"(ptr %v73, ptr %v73)
  store i32 %t21, ptr %t20, align 4
  %t22 = getelementptr inbounds i8, ptr %v77, i64 16
  %t23 = call i32 @"??$casts@U?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@Z"(ptr %v74, ptr %v74)
  store i32 %t23, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %v77, i64 20
  %t25 = icmp eq ptr %v75, null
  %t26 = getelementptr inbounds i8, ptr %v75, i64 16
  %t27 = select i1 %t25, ptr null, ptr %t26
  %t28 = call i32 @"??$casts@U?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %t27, ptr %v75)
  store i32 %t28, ptr %t24, align 4
  store ptr %v77, ptr %m11, align 8
  %t29 = getelementptr inbounds i8, ptr %v77, i64 24
  store ptr %t29, ptr %m12, align 8
  br label %L1
L1:
  %t30 = load ptr, ptr %m11, align 8
  %t31 = load ptr, ptr %m12, align 8
  %t32 = icmp ne ptr %t30, %t31
  br i1 %t32, label %L2, label %L4
L2:
  %t33 = load ptr, ptr %m11, align 8
  %t34 = load i32, ptr %t33, align 4
  store i32 %t34, ptr %v78, align 4
  %t35 = load i32, ptr %v76, align 4
  %t36 = mul nsw i32 %t35, 7
  %t37 = load i32, ptr %v78, align 4
  %t38 = add nsw i32 %t36, %t37
  store i32 %t38, ptr %v76, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m11, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  store ptr %t40, ptr %m11, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v76, align 4
  %t42 = and i32 %t41, 16777215
  %t43 = getelementptr inbounds i8, ptr %v75, i64 32
  %t44 = getelementptr inbounds i8, ptr %v75, i64 16
  call void @"??1P@@UEAA@XZ"(ptr %t44)
  %t45 = getelementptr inbounds i8, ptr %t44, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %v75)
  %t46 = getelementptr inbounds i8, ptr %v74, i64 28
  %t47 = getelementptr inbounds i8, ptr %v74, i64 24
  %t48 = getelementptr inbounds i8, ptr %v74, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t48)
  call void @"??1P@@UEAA@XZ"(ptr %v74)
  %t49 = getelementptr inbounds i8, ptr %v73, i64 24
  %t50 = getelementptr inbounds i8, ptr %v73, i64 24
  %t51 = getelementptr inbounds i8, ptr %v73, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t51)
  call void @"??1P@@UEAA@XZ"(ptr %v73)
  call void @"??1P@@UEAA@XZ"(ptr %v72)
  %t52 = getelementptr inbounds i8, ptr %v72, i64 8
  call void @"??1P@@UEAA@XZ"(ptr %v71)
  %t53 = getelementptr inbounds i8, ptr %v71, i64 8
  call void @"??1P@@UEAA@XZ"(ptr %v70)
  %t54 = getelementptr inbounds i8, ptr %v70, i64 8
  ret i32 %t42
}

define linkonce_odr dso_local ptr @"??0?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v39, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v39, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %t1, i8 %t2)
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v39 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v39, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t1, i32 %t2)
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v39, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v39, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??0?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %t1, i8 %t2)
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v47, align 1
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Q@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v47, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call ptr @"??0?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %t3, i8 %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v48, i64 4, i1 false)
  %t7 = load i32, ptr %m1, align 4
  %t8 = call ptr @"??0?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t6, i32 %t7)
  store ptr @"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@", ptr %t0, align 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  store i8 %a1, ptr %v48, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Q@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v47, i64 4, i1 false)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call ptr @"??0?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t3, i32 %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 28
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v48, i64 1, i1 false)
  %t7 = load i8, ptr %m1, align 1
  %t8 = call ptr @"??0?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %t6, i8 %t7)
  store ptr @"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@", ptr %t0, align 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@", ptr %t9, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Same@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v55 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Q@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v55, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call ptr @"??0?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t2, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 32
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v55, i64 4, i1 false)
  %t6 = load i32, ptr %m1, align 4
  %t7 = call ptr @"??0?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %t5, i32 %t6)
  store ptr @"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@", ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$Same@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@@YAHPEAUP@@PEAU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$casts@U?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load ptr, ptr %v59, align 8
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$casts@U?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@@YAHPEAUP@@PEAU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??1P@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Q@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Q@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v23, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v23, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@QEAA@V<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v33, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@QEAA@V<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@QEAA@V<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

@"??_7P@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4P@@6B@", ptr @"?go@P@@UEAAHXZ", ptr @"??_GP@@UEAAPEAXI@Z"] }, comdat($"??_7P@@6B@"), align 8

$"??_7P@@6B@" = comdat largest

@"??_7P@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7P@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@", ptr @"?go@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAHXZ", ptr @"??_G?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@"), align 8

$"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@" = comdat largest

@"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@", ptr @"?go@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAHXZ", ptr @"??_G?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@"), align 8

$"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@" = comdat largest

@"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@", ptr @"?go@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAHXZ", ptr @"??_G?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@"), align 8

$"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@" = comdat largest

@"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7Q@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4Q@@6B@", ptr @"??_GQ@@UEAAPEAXI@Z"] }, comdat($"??_7Q@@6B@"), align 8

$"??_7Q@@6B@" = comdat largest

@"??_7Q@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7Q@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@", ptr @"?go@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAHXZ", ptr @"??_G?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@"), align 8

$"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@" = comdat largest

@"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_E?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_G?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_E?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@W7EAAPEAXI@Z" = comdat any

@"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@", ptr @"??_E?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@W7EAAPEAXI@Z"] }, comdat($"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@"), align 8

$"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@" = comdat largest

@"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@", ptr @"?go@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAHXZ", ptr @"??_G?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@"), align 8

$"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@" = comdat largest

@"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_E?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_G?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_E?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@W7EAAPEAXI@Z" = comdat any

@"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@", ptr @"??_E?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@W7EAAPEAXI@Z"] }, comdat($"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@"), align 8

$"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@" = comdat largest

@"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@.rtti", i32 0, i32 0, i32 1)

@"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@", ptr @"??_G?$Same@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"] }, comdat($"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@"), align 8

$"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@" = comdat largest

@"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_E?$Same@V<lambda_2>@?1??run@@YAHXZ@@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_G?$Same@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_E?$Same@V<lambda_2>@?1??run@@YAHXZ@@@WBA@EAAPEAXI@Z" = comdat any

@"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@", ptr @"?go@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAHXZ", ptr @"??_E?$Same@V<lambda_2>@?1??run@@YAHXZ@@@WBA@EAAPEAXI@Z"] }, comdat($"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@"), align 8

$"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@" = comdat largest

@"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GP@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GP@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GQ@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Q@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GQ@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t2)
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 28
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  %t2 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %t2)
  call void @"??1P@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Same@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1P@@UEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @"??1Q@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 40)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Same@V<lambda_2>@?1??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@P@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?go@P@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"??$call@H@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %t1, i32 3)
  ret i32 %t2
}

$"?go@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"??$call@H@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %t1, i32 3)
  ret i32 %t2
}

$"?go@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call i32 @"??$call@H@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %t1, i32 3)
  ret i32 %t2
}

$"?go@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = call i32 @"lambda.0"(ptr %t1, i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = call i32 @"lambda.1"(ptr %t4, i32 2)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@UEAAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?go@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = call i32 @"lambda.1"(ptr %t1, i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 28
  %t5 = call i32 @"lambda.3"(ptr %t4, i32 2)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load i32, ptr %v26, align 4
  %t3 = call i32 @"lambda.0"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"??$call@H@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load i32, ptr %v26, align 4
  %t3 = call i32 @"lambda.1"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"??$call@H@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@H@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 0
  %t2 = load i32, ptr %v26, align 4
  %t3 = call i32 @"lambda.3"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"??$call@H@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@QEAAHH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUP@@@8" = comdat any

@"??_R0?AUP@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUP@@\00" }, comdat

$"??_R1A@?0A@EA@P@@8" = comdat any

@"??_R1A@?0A@EA@P@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2P@@8" = comdat any

@"??_R2P@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3P@@8" = comdat any

@"??_R3P@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4P@@6B@" = comdat any

@"??_R4P@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4P@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [41 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [41 x i8] c".?AU?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" = comdat any

@"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" = linkonce_odr global { ptr, ptr, [31 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [31 x i8] c".?AV<lambda_1>@?1??run@@YAHXZ@\00" }, comdat

$"??_R1A@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R2<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R3<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R17?0A@EN@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R17?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@?$Hold@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@" = comdat any

@"??_R4?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Ctl@V<lambda_1>@?1??run@@YAHXZ@@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [41 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [41 x i8] c".?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" = comdat any

@"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" = linkonce_odr global { ptr, ptr, [31 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [31 x i8] c".?AV<lambda_2>@?1??run@@YAHXZ@\00" }, comdat

$"??_R1A@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R2<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R3<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R17?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R17?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@" = comdat any

@"??_R4?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [41 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [41 x i8] c".?AU?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" = comdat any

@"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" = linkonce_odr global { ptr, ptr, [31 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [31 x i8] c".?AV<lambda_3>@?1??run@@YAHXZ@\00" }, comdat

$"??_R1A@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R2<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R3<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R1A@?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R17?0A@EN@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R17?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 8, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@?$Hold@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EN@<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@" = comdat any

@"??_R4?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Ctl@V<lambda_3>@?1??run@@YAHXZ@@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUQ@@@8" = comdat any

@"??_R0?AUQ@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUQ@@\00" }, comdat

$"??_R1A@?0A@EA@Q@@8" = comdat any

@"??_R1A@?0A@EA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2Q@@8" = comdat any

@"??_R2Q@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3Q@@8" = comdat any

@"??_R3Q@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4Q@@6B@" = comdat any

@"??_R4Q@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4Q@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [64 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [64 x i8] c".?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 6, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R17?0A@EA@Q@@8" = comdat any

@"??_R17?0A@EA@Q@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUQ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 8, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1BI@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 24, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" = comdat any

@"??_R1BI@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_1>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 24, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1BI@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 24, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R1BI@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 24, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = comdat any

@"??_R2?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = linkonce_odr constant [8 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@?$Pub@V<lambda_1>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@<lambda_1>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = comdat any

@"??_R3?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 7, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@" = comdat any

@"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BP@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@" = comdat any

@"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 8, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Two@V<lambda_1>@?1??run@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@6BQ@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [64 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [64 x i8] c".?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 6, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [40 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [40 x i8] c".?AU?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BM@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1BM@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 28, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BM@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" = comdat any

@"??_R1BM@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_3>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 28, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = comdat any

@"??_R2?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = linkonce_odr constant [8 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R17?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BM@?0A@EA@?$Pub@V<lambda_3>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BM@?0A@EA@<lambda_3>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = comdat any

@"??_R3?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 7, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@" = comdat any

@"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BP@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@" = comdat any

@"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 8, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Two@V<lambda_2>@?1??run@@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@6BQ@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@8" = comdat any

@"??_R0?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@8" = linkonce_odr global { ptr, ptr, [41 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [41 x i8] c".?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@\00" }, comdat

$"??_R1A@?0A@EA@?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1A@?0A@EA@?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 7, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BA@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1BA@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 16, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1BI@?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 24, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EP@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R1BI@?0A@EP@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 24, i32 -1, i32 0, i32 79, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BA@?0A@EA@P@@8" = comdat any

@"??_R1BA@?0A@EA@P@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUP@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 16, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1CA@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R1CA@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 32, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1CA@?0A@EC@<lambda_2>@?1??run@@YAHXZ@8" = comdat any

@"??_R1CA@?0A@EC@<lambda_2>@?1??run@@YAHXZ@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV<lambda_2>@?1??run@@YAHXZ@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 32, i32 -1, i32 0, i32 66, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R2?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant [9 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@Q@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BA@?0A@EA@?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EN@?$Hold@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EP@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BA@?0A@EA@P@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1CA@?0A@EA@?$Pub@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1CA@?0A@EC@<lambda_2>@?1??run@@YAHXZ@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = comdat any

@"??_R3?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 5, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@" = comdat any

@"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6BQ@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@" = comdat any

@"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 16, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$Same@V<lambda_2>@?1??run@@YAHXZ@@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$Same@V<lambda_2>@?1??run@@YAHXZ@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$Same@V<lambda_2>@?1??run@@YAHXZ@@@6B?$Ctl@V<lambda_2>@?1??run@@YAHXZ@@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

