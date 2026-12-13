target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f2@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f3@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?f4@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$W@UA@@@@QEAA@XZ"(ptr %v55)
  %t1 = call ptr @"??0?$W@$$CBUB@@@@QEAA@XZ"(ptr %v56)
  %t2 = call ptr @"??0?$W@UB@@@@QEAA@XZ"(ptr %v57)
  %t3 = call ptr @"??0?$W@UA@@@@QEAA@XZ"(ptr %v58)
  %t4 = call i32 @"?f1@@YAHXZ"()
  %t5 = call i32 @"?f2@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?f3@@YAHXZ"()
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?f4@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call zeroext i1 @"??$same@$$CBUB@@@@YA_NPEAUFR@@AEBU?$W@$$CBUB@@@@@Z"(ptr %v55, ptr %v56)
  %t15 = call zeroext i1 @"??$same@UB@@@@YA_NPEAUFR@@AEBU?$W@UB@@@@@Z"(ptr %v55, ptr %v57)
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 %t14 to i32
  %t19 = add nsw i32 %t18, %t17
  %t20 = call zeroext i1 @"??$same@UA@@@@YA_NPEAUFR@@AEBU?$W@UA@@@@@Z"(ptr %v55, ptr %v58)
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 4
  %t23 = add nsw i32 %t19, %t22
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t13, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0?$W@UA@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@UA@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@$$CBUB@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@$$CBUB@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@UB@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@UB@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$same@$$CBUB@@@@YA_NPEAUFR@@AEBU?$W@$$CBUB@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = call zeroext i1 @"??$Same@$$CBUB@@@?$W@UA@@@@QEBA_NAEBU?$W@$$CBUB@@@@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??$same@$$CBUB@@@@YA_NPEAUFR@@AEBU?$W@$$CBUB@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$same@UB@@@@YA_NPEAUFR@@AEBU?$W@UB@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = call zeroext i1 @"??$Same@UB@@@?$W@UA@@@@QEBA_NAEBU?$W@UB@@@@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??$same@UB@@@@YA_NPEAUFR@@AEBU?$W@UB@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$same@UA@@@@YA_NPEAUFR@@AEBU?$W@UA@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %v51, align 8
  %t2 = call zeroext i1 @"?Same@?$W@UA@@@@QEBA_NAEBU1@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??$same@UA@@@@YA_NPEAUFR@@AEBU?$W@UA@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Same@$$CBUB@@@?$W@UA@@@@QEBA_NAEBU?$W@$$CBUB@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = icmp eq i32 %t2, %t5
  ret i1 %t6
}

$"??$Same@$$CBUB@@@?$W@UA@@@@QEBA_NAEBU?$W@$$CBUB@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Same@UB@@@?$W@UA@@@@QEBA_NAEBU?$W@UB@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = icmp eq i32 %t2, %t5
  ret i1 %t6
}

$"??$Same@UB@@@?$W@UA@@@@QEBA_NAEBU?$W@UB@@@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Same@?$W@UA@@@@QEBA_NAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"?Same@?$W@UA@@@@QEBA_NAEBU1@@Z" = comdat any

