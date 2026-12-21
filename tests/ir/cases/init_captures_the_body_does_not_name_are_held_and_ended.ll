target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?refs@@3HA" = dso_local global i32 0, align 4

@"?seen@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v64 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v64, align 8
  %t0 = load i32, ptr @"?refs@@3HA", align 4
  store i32 %t0, ptr @"?seen@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [80 x i8], align 16
  %v65 = alloca i32, align 4
  %t0 = call ptr @"??0R@@QEAA@PEAH@Z"(ptr %v62, ptr @"?refs@@3HA")
  %t1 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v62)
  call void @"??$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v63, ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr @"?refs@@3HA", align 4
  store i32 %t2, ptr %v65, align 4
  %t3 = getelementptr inbounds i8, ptr %v63, i64 64
  %t4 = load ptr, ptr %t3, align 8
  call void %t4(ptr %v63, i1 zeroext true)
  %t5 = getelementptr inbounds i8, ptr %v63, i64 72
  %t6 = load ptr, ptr %t5, align 8
  call void %t6(ptr %v63)
  %t7 = load i32, ptr %v65, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr @"?seen@@3HA", align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr @"?refs@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  call void @"??1R@@QEAA@XZ"(ptr %v62)
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0R@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  br label %L2
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0R@@QEAA@AEBU0@@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, i1 zeroext %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v58, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v59, align 1
  %t1 = load i8, ptr %v59, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v58, align 8
  call void @"lambda.0"(ptr %t3)
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local void @"??$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = call ptr @"??$Fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %t0)
  %t2 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call ptr @"??$?4V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV0?1??run@@YAHXZ@@Z@@Delegate@@QEAAAEAU0@$$QEAV<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Z"(ptr %t3, ptr %m0)
  call void @"??1R@@QEAA@XZ"(ptr %m0)
  ret void
}

$"??$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, -1
  store i32 %t6, ptr %t4, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

$"??$Fwd@V<lambda_1>@?1??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?1??run@@YAHXZ@AEAV0?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v20, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0R@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV0?1??run@@YAHXZ@@Z@@Delegate@@QEAAAEAU0@$$QEAV<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = call ptr @"??0R@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 64
  store ptr @"??$Call@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX_N@Z", ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 72
  store ptr @"??$Kill@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX@Z", ptr %t6, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?4V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV0?1??run@@YAHXZ@@Z@@Delegate@@QEAAAEAU0@$$QEAV<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$Call@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i8, align 1
  store ptr %a0, ptr %v36, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i8, ptr %v37, align 1
  %t3 = trunc i8 %t2 to i1
  call void @"lambda.1"(ptr %t1, i1 zeroext %t3)
  ret void
}

$"??$Call@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX_N@Z" = comdat any

define linkonce_odr dso_local void @"??$Kill@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  call void @"??1R@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??$Kill@V<lambda_1>@?1???$Init@V<lambda_1>@?1??run@@YAHXZ@@Task@@QEAAX$$QEAV1?1??run@@YAHXZ@@Z@@Delegate@@SAXPEAX@Z" = comdat any

