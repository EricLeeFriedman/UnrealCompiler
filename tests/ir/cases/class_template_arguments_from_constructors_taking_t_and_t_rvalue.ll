target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i64, align 8
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca [16 x i8], align 8
  store i32 3, ptr %v33, align 4
  %t0 = sext i32 5 to i64
  store i64 %t0, ptr %v34, align 8
  %t1 = call ptr @"??0?$Opt@H@@QEAA@AEBH@Z"(ptr %v35, ptr %v33)
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %m0, align 4
  %t4 = call ptr @"??0?$Opt@H@@QEAA@$$QEAH@Z"(ptr %v36, ptr %m0)
  %t5 = call ptr @"??0?$Opt@_J@@QEAA@AEB_J@Z"(ptr %v37, ptr %v34)
  %t6 = load i32, ptr %v35, align 4
  %t7 = getelementptr inbounds i8, ptr %v35, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v36, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr %v36, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"??$size_of@_J@@YAHAEBU?$Opt@_J@@@Z"(ptr %v37)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i64, ptr %v37, align 8
  %t22 = trunc i64 %t21 to i32
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0?$Opt@H@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@H@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@H@@QEAA@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@H@@QEAA@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@_J@@QEAA@AEB_J@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i64, ptr %t2, align 8
  store i64 %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Opt@_J@@QEAA@AEB_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@_J@@YAHAEBU?$Opt@_J@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$size_of@_J@@YAHAEBU?$Opt@_J@@@Z" = comdat any

