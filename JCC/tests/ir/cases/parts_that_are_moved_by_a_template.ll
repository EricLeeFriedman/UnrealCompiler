target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [16 x i8], align 4
  %v52 = alloca [16 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [12 x i8], align 4
  %v55 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0Greedy@@QEAA@XZ"(ptr %v51)
  %t1 = getelementptr inbounds i8, ptr %v51, i64 4
  %t2 = call ptr @"??0Greedy@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v51, i64 8
  %t4 = call ptr @"??0Greedy@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call ptr @"??0Greedy@@QEAA@XZ"(ptr %t5)
  %t7 = call ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %v52, ptr %v51)
  %t8 = load i32, ptr %v52, align 4
  %t9 = getelementptr inbounds i8, ptr %v52, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr %v52, i64 8
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  store i32 %t19, ptr %v53, align 4
  %t20 = call ptr @"??4Moved@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v52, ptr %v51)
  %t21 = call ptr @"??0Lvalue@@QEAA@XZ"(ptr %v54)
  %t22 = getelementptr inbounds i8, ptr %v54, i64 4
  %t23 = call ptr @"??0Both@@QEAA@XZ"(ptr %t22)
  %t24 = getelementptr inbounds i8, ptr %v54, i64 8
  %t25 = call ptr @"??0Both@@QEAA@XZ"(ptr %t24)
  %t26 = call ptr @"??0Lvalue@@QEAA@AEAU0@@Z"(ptr %v55, ptr %v54)
  %t27 = getelementptr inbounds i8, ptr %v55, i64 4
  %t28 = getelementptr inbounds i8, ptr %v54, i64 4
  %t29 = call ptr @"??0Both@@QEAA@AEAU0@@Z"(ptr %t27, ptr %t28)
  %t30 = getelementptr inbounds i8, ptr %v55, i64 8
  %t31 = getelementptr inbounds i8, ptr %v54, i64 8
  %t32 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t30, ptr %t31)
  %t33 = load i32, ptr %v53, align 4
  %t34 = load i32, ptr %v52, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t33, %t35
  %t37 = getelementptr inbounds i8, ptr %v52, i64 8
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 10000
  %t43 = add nsw i32 %t36, %t42
  %t44 = getelementptr inbounds i8, ptr %v55, i64 4
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 %t45, 100000
  %t47 = add nsw i32 %t43, %t46
  %t48 = getelementptr inbounds i8, ptr %v55, i64 8
  %t49 = load i32, ptr %t48, align 4
  %t50 = mul nsw i32 %t49, 1000000
  %t51 = add nsw i32 %t47, %t50
  ret i32 %t51
}

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??0Moved@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Moved@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 8
  %t5 = getelementptr inbounds i8, ptr %other, i64 8
  %t6 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??4Moved@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Greedy@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Greedy@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Lvalue@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Lvalue@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Lvalue@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Lvalue@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Both@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Both@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

