target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?finished@@3HA" = dso_local global i32 0, align 4

@"?calls@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca [16 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v60, ptr @.str.0, i32 1, ptr %v59)
  %t1 = load i32, ptr @"?calls@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"?finished@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  call void @"??1FBase@@UEAA@XZ"(ptr %v60)
  ret i32 %t4
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v56, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @"lambda.0"(ptr %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store i32 %a1, ptr %v51, align 4
  store ptr %a2, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7FBase@@6B@", ptr %t0, align 8
  store ptr @"??_7?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t3, i64 1, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 9
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 9
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = call ptr @"??0?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@PEAV?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %t7, ptr %t8)
  %t10 = load ptr, ptr %this.addr, align 8
  store ptr %t10, ptr %m0, align 8
  %t11 = load i32, ptr %v51, align 4
  %t12 = load ptr, ptr %v50, align 8
  call void @"??$Init@V<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV1?1??run@@YAHXZ@@Z@@Task@@QEAAXPEB_WH$$QEAV<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@0H$$QEAV1?1??run@@YAHXZ@@Z@@Z"(ptr %t6, ptr %t12, i32 %t11, ptr %m0)
  %t13 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @"??1?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@XZ"(ptr %t13)
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1FBase@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7FBase@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1FBase@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@PEAV?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@PEAV?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Init@V<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV1?1??run@@YAHXZ@@Z@@Task@@QEAAXPEB_WH$$QEAV<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@0H$$QEAV1?1??run@@YAHXZ@@Z@@Z"(ptr %this, ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  store ptr %a2, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  call void @"lambda.1"(ptr %t0)
  ret void
}

$"??$Init@V<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@PEB_WH$$QEAV1?1??run@@YAHXZ@@Z@@Task@@QEAAXPEB_WH$$QEAV<lambda_1>@?1???$?0V<lambda_1>@?1??run@@YAHXZ@@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAA@0H$$QEAV1?1??run@@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@XZ"(ptr %this) comdat {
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
  call void @"?Finish@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAAXXZ"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TDeleter@V?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@$1?Finish@1@QEAAXXZ@LL@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Finish@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?finished@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?finished@@3HA", align 4
  ret void
}

$"?Finish@?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@QEAAXXZ" = comdat any

@"??_7FBase@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GFBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7FBase@@6B@" = comdat any

@"??_7?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_G?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GFBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1FBase@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1FBase@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TPromise@XV<lambda_1>@?1??run@@YAHXZ@@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

