target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure) {
L0:
  ret i1 false
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v42 = alloca [24 x i8], align 8
  %v43 = alloca [16 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$Solid@H@@QEAA@H@Z"(ptr %v42, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr @"??$?0V<lambda_1>@CancelF@Plain@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@CancelF@Plain@@@Z"(ptr %v43, i8 %t1)
  %t3 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t4 = load i8, ptr %m2, align 1
  %t5 = call ptr @"??$?0V<lambda_1>@Other@Plain@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_1>@Other@Plain@@@Z"(ptr %t3, i8 %t4)
  %t6 = call ptr @"??0?$S2@D@N@@QEAA@XZ"(ptr %v44)
  %t7 = getelementptr inbounds i8, ptr %v42, i64 16
  %t8 = load i32, ptr %t7, align 4
  %t9 = call zeroext i1 @"?ok@?$Fn@$$A6A_NXZ@@QEBA_NXZ"(ptr %v42)
  %t10 = zext i1 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v43, i64 8
  %t13 = call zeroext i1 @"?ok@?$Fn@$$A6AHXZ@@QEBA_NXZ"(ptr %t12)
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  %t16 = call zeroext i1 @"?ok@?$Fn@$$A6A_NXZ@@QEBA_NXZ"(ptr %v44)
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define internal zeroext i1 @"lambda.2"(ptr %closure) {
L0:
  ret i1 false
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  ret i32 1
}

define linkonce_odr dso_local ptr @"??0?$Solid@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0V<lambda_1>@?$Solid@H@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$Solid@H@@@Z"(ptr %t1, i8 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t5 = load i8, ptr %m2, align 1
  %t6 = call ptr @"??$?0V<lambda_2>@?$Solid@H@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_2>@?$Solid@H@@@Z"(ptr %t4, i8 %t5)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 16
  %t8 = load i32, ptr %v28, align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$Solid@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@CancelF@Plain@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@CancelF@Plain@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_1>@CancelF@Plain@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@CancelF@Plain@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@Other@Plain@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_1>@Other@Plain@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_1>@Other@Plain@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_1>@Other@Plain@@@Z" = comdat any

define internal zeroext i1 @"lambda.4"(ptr %closure) {
L0:
  ret i1 true
}

define linkonce_odr dso_local ptr @"??0?$S2@D@N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0V<lambda_1>@?$S2@D@N@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$S2@D@N@@@Z"(ptr %t1, i8 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$S2@D@N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ok@?$Fn@$$A6A_NXZ@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"?ok@?$Fn@$$A6A_NXZ@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?ok@?$Fn@$$A6AHXZ@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"?ok@?$Fn@$$A6AHXZ@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?$Solid@H@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$Solid@H@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_1>@?$Solid@H@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$Solid@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?$Solid@H@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_2>@?$Solid@H@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_2>@?$Solid@H@@@?$Fn@$$A6AHXZ@@QEAA@V<lambda_2>@?$Solid@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?$S2@D@N@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$S2@D@N@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_1>@?$S2@D@N@@@?$Fn@$$A6A_NXZ@@QEAA@V<lambda_1>@?$S2@D@N@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

