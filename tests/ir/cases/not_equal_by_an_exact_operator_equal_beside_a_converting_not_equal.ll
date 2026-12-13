target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0J@@QEAA@XZ"(ptr %v32)
  store i32 103, ptr %v32, align 4
  store ptr %v32, ptr %v33, align 8
  %t1 = call ptr @"??0J@@QEAA@XZ"(ptr %v34)
  store i32 103, ptr %v34, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call zeroext i1 @"??$?8H@J@@QEBA_NH@Z"(ptr %t2, i32 0)
  %t4 = xor i1 %t3, true
  %t5 = load ptr, ptr %v33, align 8
  %t6 = call zeroext i1 @"??$?8H@J@@QEBA_NH@Z"(ptr %t5, i32 3)
  %t7 = xor i1 %t6, true
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = load ptr, ptr %v33, align 8
  %t13 = call zeroext i1 @"??$?8H@J@@QEBA_NH@Z"(ptr %t12, i32 3)
  %t14 = xor i1 %t13, true
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr %v33, align 8
  %t19 = call zeroext i1 @"??9J@@QEBA_NAEBU0@@Z"(ptr %t18, ptr %v34)
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t17, %t21
  %t23 = call zeroext i1 @"??$?8N@J@@QEBA_NN@Z"(ptr %v32, double 0x4008000000000000)
  %t24 = xor i1 %t23, true
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t22, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0J@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0J@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8H@J@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, 100
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8H@J@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9J@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call zeroext i1 @"??8J@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9J@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8N@J@@QEBA_NN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load double, ptr %v26, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = add nsw i32 %t3, 100
  %t5 = icmp eq i32 %t1, %t4
  ret i1 %t5
}

$"??$?8N@J@@QEBA_NN@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8J@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8J@@QEBA_NAEBU0@@Z" = comdat any

