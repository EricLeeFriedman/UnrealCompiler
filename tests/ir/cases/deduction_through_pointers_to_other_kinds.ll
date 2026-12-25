target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [3 x i32], align 4
  %v54 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 1, i1 false)
  store i32 0, ptr %v55, align 4
  store i32 0, ptr %v56, align 4
  %t0 = call ptr @"??0?$c_s@H@@QEAA@AEBH@Z"(ptr %v57, ptr %v56)
  %t1 = call ptr @"??0?$c_s@H@@QEAA@AEBH@Z"(ptr %v58, ptr %v56)
  %t2 = call ptr @"??0?$c_s@H@@QEAA@AEAH@Z"(ptr %v59, ptr %v55)
  store i32 -1, ptr %v60, align 4
  %t3 = call i32 @"??$c_h@PEQc_b@@H@@YAHAEBQEQc_b@@H@Z"(ptr %v60)
  %t4 = mul nsw i32 %t3, 1000000
  %t5 = call i32 @"??$c_f@$$BY02H@@YAHPEAY02$$CBH@Z"(ptr %v53)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$c_g@U?$c_arr@D$00@@@@YAHPEBU?$c_arr@D$00@@@Z"(ptr %v54)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v57, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v58, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v59, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t15, %t17
  %t19 = trunc i64 4 to i32
  %t20 = mul nsw i32 %t19, 100000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0?$c_s@H@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$c_s@H@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$c_s@H@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$c_s@H@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_h@PEQc_b@@H@@YAHAEBQEQc_b@@H@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 5
}

$"??$c_h@PEQc_b@@H@@YAHAEBQEQc_b@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_f@$$BY02H@@YAHPEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 6
}

$"??$c_f@$$BY02H@@YAHPEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c_g@U?$c_arr@D$00@@@@YAHPEBU?$c_arr@D$00@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 1
}

$"??$c_g@U?$c_arr@D$00@@@@YAHPEBU?$c_arr@D$00@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

