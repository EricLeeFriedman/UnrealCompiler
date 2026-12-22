target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v73 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v73, align 8
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = load i32, ptr %v76, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v73, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret i1 true
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v73 = alloca i32, align 4
  %v74 = alloca [8 x i8], align 8
  store i32 0, ptr %v73, align 4
  store ptr %v73, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call zeroext i1 @"??$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v74)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v73, align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local zeroext i1 @"??$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v62 = alloca ptr, align 8
  %v65 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = call ptr @"??$forward@AEAV<lambda_1>@?1??run@@YAHXZ@@std@@YAAEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %m0, i64 8, i1 false)
  %t2 = call ptr @"??$move@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAV1?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_N0@Z@@Z"(ptr %v65)
  %t3 = call zeroext i1 @"??$Range@HV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@H@Z"(ptr %t2, i32 2)
  ret i1 %t3
}

$"??$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$forward@AEAV<lambda_1>@?1??run@@YAHXZ@@std@@YAAEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

$"??$forward@AEAV<lambda_1>@?1??run@@YAHXZ@@std@@YAAEAV<lambda_1>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAV1?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_N0@Z@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  ret ptr %t0
}

$"??$move@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAV1?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_N0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Range@HV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v58 = alloca [2 x i32], align 4
  %v59 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  store i32 1, ptr %v58, align 4
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %v59, align 8
  %t1 = load ptr, ptr %v54, align 8
  store i32 0, ptr %m0, align 4
  %t2 = call zeroext i1 @"??$Invoke@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAU?$TView@H@@HAEAH@@YA_NAEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@AEAU?$TView@H@@$$QEAHAEAH@Z"(ptr %t1, ptr %v59, ptr %m0, ptr %v55)
  ret i1 %t2
}

$"??$Range@HV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@H@Z" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v66 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v66, align 8
  store ptr %a0, ptr %v78, align 8
  store i32 %a1, ptr %v68, align 4
  store i32 %a2, ptr %v69, align 4
  store i32 0, ptr %v71, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v71, align 4
  %t1 = load i32, ptr %v69, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v66, align 8
  %t4 = load ptr, ptr %v78, align 8
  %t5 = load i32, ptr %v71, align 4
  %t6 = call ptr @"??A?$TView@H@@QEBAAEAHH@Z"(ptr %t4, i32 %t5)
  %t7 = call ptr @"??$move@AEAH@std@@YA$$QEAHAEAH@Z"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v68, align 4
  %t10 = load i32, ptr %v71, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = call zeroext i1 @"lambda.0"(ptr %t3, i32 %t8, i32 %t11)
  %t13 = xor i1 %t12, true
  br i1 %t13, label %L5, label %L6
L5:
  ret i1 false
L6:
  br label %L3
L3:
  %t14 = load i32, ptr %v71, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v71, align 4
  br label %L1
L4:
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$Invoke@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAU?$TView@H@@HAEAH@@YA_NAEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@AEAU?$TView@H@@$$QEAHAEAH@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v78, align 8
  store ptr %a2, ptr %v79, align 8
  store ptr %a3, ptr %v80, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load ptr, ptr %v78, align 8
  %t2 = load ptr, ptr %v79, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v80, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call zeroext i1 @"lambda.2"(ptr %t0, ptr %t1, i32 %t3, i32 %t5)
  ret i1 %t6
}

$"??$Invoke@AEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV1?1??run@@YAHXZ@@Z@AEAU?$TView@H@@HAEAH@@YA_NAEAV<lambda_1>@?1???$Multi@HAEAV<lambda_1>@?1??run@@YAHXZ@@@YA_NAEAV0?1??run@@YAHXZ@@Z@AEAU?$TView@H@@$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$TView@H@@QEBAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  ret ptr %t5
}

$"??A?$TView@H@@QEBAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAH@std@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  ret ptr %t0
}

$"??$move@AEAH@std@@YA$$QEAHAEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

