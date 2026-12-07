target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?traits@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 1, %t0
  %t2 = mul nsw i32 1, 100
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v78 = alloca i32, align 4
  %v79 = alloca ptr, align 8
  %v80 = alloca [16 x i8], align 4
  store i32 3, ptr %v78, align 4
  %t0 = call ptr @"??$fwd@AEAH@?$Tr@AEAH@@SAAEAHAEAH@Z"(ptr %v78)
  store ptr %t0, ptr %v79, align 8
  %t1 = load ptr, ptr %v79, align 8
  store i32 9, ptr %t1, align 4
  %t2 = call ptr @"??0?$tup@HHH@@QEAA@HHH@Z"(ptr %v80, i32 1, i32 2, i32 3)
  store i32 5, ptr %m0, align 4
  %t3 = call i32 @"??$twice@H@@YAH$$QEAH@Z"(ptr %m0)
  %t4 = call i32 @"??$f@H@S@@SAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v78, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$sum@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$mixed@HH@@YAHHH@Z"(i32 1, i32 2)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v80, i64 4
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = add nsw i32 %t15, %t19
  %t21 = call i32 @"?traits@@YAHXZ"()
  %t22 = mul nsw i32 %t21, 10000000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$fwd@AEAH@?$Tr@AEAH@@SAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@?$Tr@AEAH@@SAAEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@HHH@@QEAA@HHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v82, align 4
  store i32 %a2, ptr %v83, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v82, align 4
  %t5 = load i32, ptr %v83, align 4
  %t6 = call ptr @"??0?$tup@HH@@QEAA@HH@Z"(ptr %t3, i32 %t4, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$tup@HHH@@QEAA@HHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@H@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$twice@H@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$f@H@S@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  store i32 %a1, ptr %v83, align 4
  store i32 %a2, ptr %v84, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v83, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v84, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$sum@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$mixed@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v36, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$mixed@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@HH@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v82, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v82, align 4
  %t5 = call ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %t3, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$tup@HH@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$tup@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$tup@$$V@@QEAA@XZ" = comdat any

