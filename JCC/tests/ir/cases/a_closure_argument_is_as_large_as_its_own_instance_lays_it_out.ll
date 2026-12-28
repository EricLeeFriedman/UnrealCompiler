target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0holds_none@@QEAA@XZ"(ptr %v46)
  %t1 = call ptr @"??0holds_one@@QEAA@H@Z"(ptr %v47, i32 20)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v46, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v47, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v47, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0holds_none@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z"(ptr %t1, i8 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0holds_none@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0holds_one@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z"(ptr %t1, i8 %t2, ptr %v43)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0holds_one@@QEAA@H@Z" = comdat any

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = call ptr @"??0value@@QEAA@XZ"(ptr %ret)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v19 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v19, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = load i8, ptr %m2, align 1
  %t3 = call ptr @"??$?0V<lambda_1>@?1???$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0$$V@0@QEAA@0@Z@@Z"(ptr %t0, i8 %t2, i32 0, i8 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0value@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v19 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v19, align 1
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v49, align 8
  store ptr %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = load i8, ptr %m2, align 1
  %t4 = call ptr @"??$?0V<lambda_1>@?1???$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0AEAH@0@QEAA@0AEAH@Z@@Z"(ptr %t0, i8 %t3, i32 0, i64 %t2)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0value@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0value@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1???$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0$$V@0@QEAA@0@Z@@Z"(ptr %this, i8 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  store i32 %a1, ptr %v25, align 4
  store i8 %a2, ptr %v26, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v25, align 4
  call void @"lambda.0"(ptr %v26, ptr sret([4 x i8]) align 4 %t1, i32 %t2)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"lambda.0"(ptr %v26, ptr sret([4 x i8]) align 4 %t3, i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?1???$?0$$V@?$pair@Uvalue@@@@QEAA@Uin_place_t@@@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0$$V@0@QEAA@0@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0value@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0value@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1???$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0AEAH@0@QEAA@0AEAH@Z@@Z"(ptr %this, i8 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  %v26 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v24, align 1
  store i32 %a1, ptr %v25, align 4
  store i64 %a2, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v25, align 4
  call void @"lambda.1"(ptr %v26, ptr sret([4 x i8]) align 4 %t1, i32 %t2)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"lambda.1"(ptr %v26, ptr sret([4 x i8]) align 4 %t3, i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?1???$?0AEAH@?$pair@Uvalue@@@@QEAA@Uin_place_t@@AEAH@Z@@?$pair@Uvalue@@@@AEAA@Uin_place_t@@HV<lambda_1>@?1???$?0AEAH@0@QEAA@0AEAH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

