target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call ptr @"??0SV@@QEAA@H@Z"(ptr %m1, i32 3)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call zeroext i1 @"??$Matches@USV@@@@YA_NAEBUS@@USV@@@Z"(ptr %m0, i32 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 1, ptr %m3, align 4
  %t3 = call zeroext i1 @"??$?8US@@U0@@@YA_NAEBUS@@0@Z"(ptr %m2, ptr %m3)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 %t2 to i32
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v47, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = add nsw i32 %t8, 8
  store i32 %t9, ptr %v47, align 4
  %t10 = load i32, ptr %v47, align 4
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0SV@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0SV@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Matches@USV@@@@YA_NAEBUS@@USV@@@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v42, align 8
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %v42, align 8
  %t1 = call zeroext i1 @"??$?8US@@USV@@@@YA_NAEBUS@@AEBUSV@@@Z"(ptr %t0, ptr %v43)
  ret i1 %t1
}

$"??$Matches@USV@@@@YA_NAEBUS@@USV@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8US@@U0@@@YA_NAEBUS@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = call zeroext i1 @"?Eq@S@@QEBA_NAEBU1@@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"??$?8US@@U0@@@YA_NAEBUS@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8US@@USV@@@@YA_NAEBUS@@AEBUSV@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load ptr, ptr %v20, align 8
  %t2 = call ptr @"??0SV@@QEAA@AEBUS@@@Z"(ptr %m0, ptr %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call zeroext i1 @"?Eq@SV@@QEBA_NU1@@Z"(ptr %t0, i32 %t3)
  ret i1 %t4
}

$"??$?8US@@USV@@@@YA_NAEBUS@@AEBUSV@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@S@@QEBA_NAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"?Eq@S@@QEBA_NAEBU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0SV@@QEAA@AEBUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0SV@@QEAA@AEBUS@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@SV@@QEBA_NU1@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

$"?Eq@SV@@QEBA_NU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

