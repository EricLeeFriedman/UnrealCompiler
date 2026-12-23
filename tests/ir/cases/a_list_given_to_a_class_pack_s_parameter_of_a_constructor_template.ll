target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  store double 0.0, ptr %m0, align 8
  store i32 0, ptr %m1, align 4
  %t0 = call ptr @"??$?0UAl@@@?$S@HN@@QEAA@HAEBUAl@@AEBHAEBN@Z"(ptr %v30, i32 0, ptr %v29, ptr %m1, ptr %m0)
  store i8 99, ptr %m2, align 1
  store double 0.0, ptr %m3, align 8
  store i32 1, ptr %m4, align 4
  %t1 = call ptr @"??$?0UAl@@@?$S@HND@@QEAA@HAEBUAl@@AEBHAEBNAEBD@Z"(ptr %v31, i32 0, ptr %v29, ptr %m4, ptr %m3, ptr %m2)
  store i32 0, ptr %m5, align 4
  %t2 = call ptr @"??$?0UAl@@@?$S@H$$V@@QEAA@HAEBUAl@@AEBH@Z"(ptr %v32, i32 0, ptr %v29, ptr %m5)
  %t3 = load i32, ptr %v30, align 4
  %t4 = load i32, ptr %v31, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v32, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?0UAl@@@?$S@HN@@QEAA@HAEBUAl@@AEBHAEBN@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store ptr %a1, ptr %v21, align 8
  store ptr %a2, ptr %v22, align 8
  store ptr %a3, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UAl@@@?$S@HN@@QEAA@HAEBUAl@@AEBHAEBN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UAl@@@?$S@HND@@QEAA@HAEBUAl@@AEBHAEBNAEBD@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2, ptr %a3, ptr %a4) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store ptr %a1, ptr %v21, align 8
  store ptr %a2, ptr %v22, align 8
  store ptr %a3, ptr %v34, align 8
  store ptr %a4, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UAl@@@?$S@HND@@QEAA@HAEBUAl@@AEBHAEBNAEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UAl@@@?$S@H$$V@@QEAA@HAEBUAl@@AEBH@Z"(ptr %this, i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  store ptr %a1, ptr %v21, align 8
  store ptr %a2, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UAl@@@?$S@H$$V@@QEAA@HAEBUAl@@AEBH@Z" = comdat any

