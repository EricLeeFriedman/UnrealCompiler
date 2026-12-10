target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log_v@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v48, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v52 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca [8 x i8], align 8
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  store i32 0, ptr %v45, align 4
  %t0 = call ptr @"??0Ref@@QEAA@PEAH@Z"(ptr %v46, ptr %v45)
  %t1 = call ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v46)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call ptr @"??$add@V<lambda_1>@?0??run@@YAHXZ@@@YAPEAUB@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m0)
  store ptr %t3, ptr %v47, align 8
  call void @"??1Ref@@QEAA@XZ"(ptr %m0)
  %t4 = load ptr, ptr %v47, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4, i32 2)
  store i32 %t8, ptr %v50, align 4
  %t9 = load ptr, ptr %v47, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load ptr, ptr %t9, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 0
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr %t13(ptr %t9, i32 1)
  br label %L2
L2:
  %t15 = load i32, ptr %v50, align 4
  store i32 %t15, ptr @"?log_v@@3HA", align 4
  call void @"??1Ref@@QEAA@XZ"(ptr %v46)
  %t16 = load i32, ptr %v45, align 4
  store i32 %t16, ptr %v51, align 4
  %t17 = call ptr @"??0Ref@@QEAA@PEAH@Z"(ptr %v52, ptr %v45)
  %t18 = call ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v52)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 %m1, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 8, i1 false)
  %t19 = call ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %v54, ptr %v53)
  %t20 = call ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %v55, ptr %v54)
  %t21 = call i32 @"lambda.0"(ptr %v55)
  %t22 = mul nsw i32 %t21, 1000
  %t23 = load i32, ptr @"?log_v@@3HA", align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr @"?log_v@@3HA", align 4
  call void @"??1Ref@@QEAA@XZ"(ptr %v55)
  call void @"??1Ref@@QEAA@XZ"(ptr %v54)
  call void @"??1Ref@@QEAA@XZ"(ptr %v53)
  call void @"??1Ref@@QEAA@XZ"(ptr %v52)
  %t25 = load i32, ptr @"?log_v@@3HA", align 4
  %t26 = load i32, ptr %v51, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v45, align 4
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Ref@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Ref@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$add@V<lambda_1>@?0??run@@YAHXZ@@@YAPEAUB@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t1 = load ptr, ptr %v36, align 8
  %t2 = call ptr @"??0?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %t0, ptr %t1)
  ret ptr %t0
}

$"??$add@V<lambda_1>@?0??run@@YAHXZ@@@YAPEAUB@@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Ref@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, -1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ref@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  store ptr @"??_7?$P@V<lambda_1>@?0??run@@YAHXZ@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load ptr, ptr %v30, align 8
  %t4 = call ptr @"??0Ref@@QEAA@AEBU0@@Z"(ptr %t2, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t2, i64 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t5, ptr align 1 %t6, i64 8, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$P@V<lambda_1>@?0??run@@YAHXZ@@@QEAA@$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?Execute@B@@UEAAHH@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7?$P@V<lambda_1>@?0??run@@YAHXZ@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAPEAXI@Z", ptr @"?Execute@?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAHH@Z"], comdat, align 8

$"??_7?$P@V<lambda_1>@?0??run@@YAHXZ@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Ref@@QEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Execute@B@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i32 0
}

$"?Execute@B@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Execute@?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %v32, align 4
  %t3 = call i32 @"lambda.1"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"?Execute@?$P@V<lambda_1>@?0??run@@YAHXZ@@@UEAAHH@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

