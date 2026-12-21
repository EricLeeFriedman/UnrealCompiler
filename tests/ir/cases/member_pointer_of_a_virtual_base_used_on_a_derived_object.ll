target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [24 x i8], align 8
  %v27 = alloca [32 x i8], align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v26, i32 1)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v27, i32 1)
  store ptr %v26, ptr %v28, align 8
  store ptr %v27, ptr %v29, align 8
  store ptr @"?w@V@@QEAAHH@Z", ptr %v31, align 8
  store i32 0, ptr %v32, align 4
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load ptr, ptr %v26, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v26, i64 %t6
  %t8 = call i32 %t2(ptr %t7, i32 1)
  %t9 = load ptr, ptr %v26, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v26, i64 %t12
  %t14 = load i32, ptr %v32, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t8, %t17
  %t19 = load ptr, ptr %v28, align 8
  %t20 = load ptr, ptr %v31, align 8
  %t21 = load ptr, ptr %t19, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %t19, i64 %t24
  %t26 = call i32 %t20(ptr %t25, i32 2)
  %t27 = add nsw i32 %t18, %t26
  %t28 = load ptr, ptr %v28, align 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %t28, i64 %t32
  %t34 = load i32, ptr %v32, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t27, %t37
  %t39 = load ptr, ptr %v31, align 8
  %t40 = load ptr, ptr %v27, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 4
  %t42 = load i32, ptr %t41, align 4
  %t43 = sext i32 %t42 to i64
  %t44 = getelementptr inbounds i8, ptr %v27, i64 %t43
  %t45 = call i32 %t39(ptr %t44, i32 3)
  %t46 = add nsw i32 %t38, %t45
  %t47 = load ptr, ptr %v27, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = sext i32 %t49 to i64
  %t51 = getelementptr inbounds i8, ptr %v27, i64 %t50
  %t52 = load i32, ptr %v32, align 4
  %t53 = sext i32 %t52 to i64
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t46, %t55
  %t57 = load ptr, ptr %v29, align 8
  %t58 = load ptr, ptr %v31, align 8
  %t59 = load ptr, ptr %t57, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 4
  %t61 = load i32, ptr %t60, align 4
  %t62 = sext i32 %t61 to i64
  %t63 = getelementptr inbounds i8, ptr %t57, i64 %t62
  %t64 = call i32 %t58(ptr %t63, i32 4)
  %t65 = add nsw i32 %t56, %t64
  %t66 = load ptr, ptr %v29, align 8
  %t67 = load ptr, ptr %t66, align 8
  %t68 = getelementptr inbounds i8, ptr %t67, i64 4
  %t69 = load i32, ptr %t68, align 4
  %t70 = sext i32 %t69 to i64
  %t71 = getelementptr inbounds i8, ptr %t66, i64 %t70
  %t72 = load i32, ptr %v32, align 4
  %t73 = sext i32 %t72 to i64
  %t74 = getelementptr inbounds i8, ptr %t71, i64 %t73
  %t75 = load i32, ptr %t74, align 4
  %t76 = add nsw i32 %t65, %t75
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8A@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  %t3 = call ptr @"??0V@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0V@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = call ptr @"??0A@@QEAA@XZ"(ptr %t0, i32 0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  store i32 5, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?w@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?w@V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0V@@QEAA@XZ" = comdat any

$"??_8A@@7B@" = comdat any

@"??_8A@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

