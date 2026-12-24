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
  %t7 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %v52, ptr %v51)
  %t8 = getelementptr inbounds i8, ptr %v52, i64 4
  %t9 = getelementptr inbounds i8, ptr %v51, i64 4
  %t10 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t8, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v52, i64 8
  %t12 = getelementptr inbounds i8, ptr %v51, i64 8
  %t13 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t11, i64 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 4
  %t16 = call ptr @"??$?0UGreedy@@@Greedy@@QEAA@$$QEAU0@@Z"(ptr %t14, ptr %t15)
  %t17 = load i32, ptr %v52, align 4
  %t18 = getelementptr inbounds i8, ptr %v52, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t17, %t20
  %t22 = getelementptr inbounds i8, ptr %v52, i64 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t21, %t27
  store i32 %t28, ptr %v53, align 4
  %t29 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v52, ptr %v51)
  %t30 = getelementptr inbounds i8, ptr %v52, i64 4
  %t31 = getelementptr inbounds i8, ptr %v51, i64 4
  %t32 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t30, ptr %t31)
  %t33 = getelementptr inbounds i8, ptr %v52, i64 8
  %t34 = getelementptr inbounds i8, ptr %v51, i64 8
  %t35 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t33, ptr %t34)
  %t36 = getelementptr inbounds i8, ptr %t33, i64 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 4
  %t38 = call ptr @"??$?4UGreedy@@@Greedy@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t36, ptr %t37)
  %t39 = call ptr @"??0Lvalue@@QEAA@XZ"(ptr %v54)
  %t40 = getelementptr inbounds i8, ptr %v54, i64 4
  %t41 = call ptr @"??0Both@@QEAA@XZ"(ptr %t40)
  %t42 = getelementptr inbounds i8, ptr %v54, i64 8
  %t43 = call ptr @"??0Both@@QEAA@XZ"(ptr %t42)
  %t44 = call ptr @"??0Lvalue@@QEAA@AEAU0@@Z"(ptr %v55, ptr %v54)
  %t45 = getelementptr inbounds i8, ptr %v55, i64 4
  %t46 = getelementptr inbounds i8, ptr %v54, i64 4
  %t47 = call ptr @"??0Both@@QEAA@AEAU0@@Z"(ptr %t45, ptr %t46)
  %t48 = getelementptr inbounds i8, ptr %v55, i64 8
  %t49 = getelementptr inbounds i8, ptr %v54, i64 8
  %t50 = call ptr @"??0Both@@QEAA@AEBU0@@Z"(ptr %t48, ptr %t49)
  %t51 = load i32, ptr %v53, align 4
  %t52 = load i32, ptr %v52, align 4
  %t53 = mul nsw i32 %t52, 1000
  %t54 = add nsw i32 %t51, %t53
  %t55 = getelementptr inbounds i8, ptr %v52, i64 8
  %t56 = sext i32 0 to i64
  %t57 = mul i64 %t56, 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 10000
  %t61 = add nsw i32 %t54, %t60
  %t62 = getelementptr inbounds i8, ptr %v55, i64 4
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 100000
  %t65 = add nsw i32 %t61, %t64
  %t66 = getelementptr inbounds i8, ptr %v55, i64 8
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul nsw i32 %t67, 1000000
  %t69 = add nsw i32 %t65, %t68
  ret i32 %t69
}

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

