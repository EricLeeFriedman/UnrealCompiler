target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [24 x i8], align 8
  %v51 = alloca [32 x i8], align 8
  %v52 = alloca [40 x i8], align 8
  %v53 = alloca [24 x i8], align 8
  %v54 = alloca [40 x i8], align 8
  %v55 = alloca [152 x i8], align 8
  %v56 = alloca [24 x i8], align 8
  %v57 = alloca i64, align 8
  %t0 = call ptr @"??0Plain@@QEAA@XZ"(ptr %v50, i32 1)
  %t1 = call ptr @"??0Out@@QEAA@XZ"(ptr %v51, i32 1)
  %t2 = call ptr @"??0NoCtor@@QEAA@XZ"(ptr %v52, i32 1)
  %t3 = call ptr @"??0Off@@QEAA@XZ"(ptr %v53, i32 1)
  %t4 = call ptr @"??0Still@@QEAA@XZ"(ptr %v54, i32 1)
  %t5 = call ptr @"??0StringOut@@QEAA@XZ"(ptr %v55, i32 1)
  %t6 = call ptr @"??0After@@QEAA@XZ"(ptr %v56, i32 1)
  %t7 = call i64 @"??$base_at@UPlain@@@@YA_JAEAUPlain@@@Z"(ptr %v50)
  %t8 = call i64 @"??$base_at@UOut@@@@YA_JAEAUOut@@@Z"(ptr %v51)
  %t9 = sext i32 100 to i64
  %t10 = mul nsw i64 %t8, %t9
  %t11 = add nsw i64 %t7, %t10
  %t12 = call i64 @"??$base_at@UNoCtor@@@@YA_JAEAUNoCtor@@@Z"(ptr %v52)
  %t13 = sext i32 10000 to i64
  %t14 = mul nsw i64 %t12, %t13
  %t15 = add nsw i64 %t11, %t14
  %t16 = call i64 @"??$base_at@UOff@@@@YA_JAEAUOff@@@Z"(ptr %v53)
  %t17 = sext i32 1000000 to i64
  %t18 = mul nsw i64 %t16, %t17
  %t19 = add nsw i64 %t15, %t18
  %t20 = call i64 @"??$base_at@UStill@@@@YA_JAEAUStill@@@Z"(ptr %v54)
  %t21 = mul nsw i64 %t20, 100000000
  %t22 = add nsw i64 %t19, %t21
  store i64 %t22, ptr %v57, align 8
  %t23 = sext i32 7 to i64
  %t24 = mul i64 152, %t23
  %t25 = call i64 @"??$base_at@UStringOut@@@@YA_JAEAUStringOut@@@Z"(ptr %v55)
  %t26 = sext i32 3 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = add i64 %t24, %t27
  %t29 = call i64 @"??$base_at@UAfter@@@@YA_JAEAUAfter@@@Z"(ptr %v56)
  %t30 = sext i32 11 to i64
  %t31 = mul nsw i64 %t29, %t30
  %t32 = add i64 %t28, %t31
  %t33 = load i64, ptr %v57, align 8
  %t34 = add i64 %t33, %t32
  store i64 %t34, ptr %v57, align 8
  %t35 = load i64, ptr %v57, align 8
  %t36 = sext i32 2000000011 to i64
  %t37 = srem i64 %t35, %t36
  %t38 = trunc i64 %t37 to i32
  %t39 = load ptr, ptr %v55, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  %t41 = load i32, ptr %t40, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = getelementptr inbounds i8, ptr %v55, i64 %t42
  %t44 = getelementptr inbounds i8, ptr %t43, i64 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t38, %t45
  %t47 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @"??1After@@UEAA@XZ"(ptr %t47)
  %t48 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t48)
  %t49 = getelementptr inbounds i8, ptr %v55, i64 136
  call void @"??1StringOut@@UEAA@XZ"(ptr %t49)
  %t50 = getelementptr inbounds i8, ptr %v55, i64 136
  call void @"??1Ios@@UEAA@XZ"(ptr %t50)
  %t51 = getelementptr inbounds i8, ptr %v54, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t51)
  %t52 = getelementptr inbounds i8, ptr %v53, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t52)
  %t53 = getelementptr inbounds i8, ptr %v52, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t53)
  %t54 = getelementptr inbounds i8, ptr %v51, i64 16
  call void @"??1Out@@UEAA@XZ"(ptr %t54)
  %t55 = getelementptr inbounds i8, ptr %v51, i64 16
  call void @"??1Ios@@UEAA@XZ"(ptr %t55)
  %t56 = getelementptr inbounds i8, ptr %v50, i64 8
  call void @"??1Plain@@UEAA@XZ"(ptr %t56)
  %t57 = getelementptr inbounds i8, ptr %v50, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t57)
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??0NoCtor@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8NoCtor@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7NoCtor@@6B@", ptr %t6, align 8
  %t7 = load ptr, ptr %this, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = add nsw i64 0, %t10
  %t12 = sub i64 %t11, 24
  %t13 = trunc i64 %t12 to i32
  %t14 = getelementptr inbounds i8, ptr %this, i64 %t11
  %t15 = getelementptr i8, ptr %t14, i64 -4
  store i32 %t13, ptr %t15, align 4
  ret ptr %this
}

$"??0NoCtor@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Still@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Still@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Still@@6B@", ptr %t6, align 8
  %t7 = load ptr, ptr %this, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = add nsw i64 0, %t10
  %t12 = sub i64 %t11, 24
  %t13 = trunc i64 %t12 to i32
  %t14 = getelementptr inbounds i8, ptr %this, i64 %t11
  %t15 = getelementptr i8, ptr %t14, i64 -4
  store i32 %t13, ptr %t15, align 4
  ret ptr %this
}

$"??0Still@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Plain@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Ios@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7Plain@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Out@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Out@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7Ios@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7Out@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 16
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0Out@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Off@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Off@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Ios@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7Off@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Off@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0StringOut@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8StringOut@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 136
  store ptr @"??_7Ios@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0Out@@QEAA@XZ"(ptr %t0, i32 0)
  %t5 = load ptr, ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t0, i64 %t8
  store ptr @"??_7StringOut@@6B@", ptr %t9, align 8
  %t10 = load ptr, ptr %t0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = add nsw i64 0, %t13
  %t15 = sub i64 %t14, 136
  %t16 = trunc i64 %t15 to i32
  %t17 = getelementptr inbounds i8, ptr %t0, i64 %t14
  %t18 = getelementptr i8, ptr %t17, i64 -4
  store i32 %t16, ptr %t18, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0StringOut@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0After@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8After@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7Ios@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7After@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0After@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UPlain@@@@YA_JAEAUPlain@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UPlain@@@@YA_JAEAUPlain@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UOut@@@@YA_JAEAUOut@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UOut@@@@YA_JAEAUOut@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UNoCtor@@@@YA_JAEAUNoCtor@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UNoCtor@@@@YA_JAEAUNoCtor@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UOff@@@@YA_JAEAUOff@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UOff@@@@YA_JAEAUOff@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UStill@@@@YA_JAEAUStill@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UStill@@@@YA_JAEAUStill@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UStringOut@@@@YA_JAEAUStringOut@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UStringOut@@@@YA_JAEAUStringOut@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$base_at@UAfter@@@@YA_JAEAUAfter@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %v46, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  ret i64 %t11
}

$"??$base_at@UAfter@@@@YA_JAEAUAfter@@@Z" = comdat any

define linkonce_odr dso_local void @"??1After@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7After@@6B@", ptr %t5, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1After@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Ios@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Ios@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ios@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1StringOut@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -136
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7StringOut@@6B@", ptr %t5, align 8
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add nsw i64 0, %t9
  %t11 = sub i64 %t10, 136
  %t12 = trunc i64 %t11 to i32
  %t13 = getelementptr inbounds i8, ptr %t0, i64 %t10
  %t14 = getelementptr i8, ptr %t13, i64 -4
  store i32 %t12, ptr %t14, align 4
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  call void @"??1Out@@UEAA@XZ"(ptr %t16)
  ret void
}

$"??1StringOut@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Out@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Out@@6B@", ptr %t5, align 8
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = add nsw i64 0, %t9
  %t11 = sub i64 %t10, 16
  %t12 = trunc i64 %t11 to i32
  %t13 = getelementptr inbounds i8, ptr %t0, i64 %t10
  %t14 = getelementptr i8, ptr %t13, i64 -4
  store i32 %t12, ptr %t14, align 4
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Out@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Plain@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Plain@@6B@", ptr %t5, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Plain@@UEAA@XZ" = comdat any

@"??_7Ios@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GIos@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Ios@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_ENoCtor@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GNoCtor@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ENoCtor@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

@"??_7NoCtor@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_ENoCtor@@$4PPPPPPPM@A@EAAPEAXI@Z"], comdat, align 8

$"??_7NoCtor@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EStill@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GStill@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EStill@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

@"??_7Still@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EStill@@$4PPPPPPPM@A@EAAPEAXI@Z"], comdat, align 8

$"??_7Still@@6B@" = comdat any

@"??_7Plain@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GPlain@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Plain@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EOut@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GOut@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EOut@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

@"??_7Out@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EOut@@$4PPPPPPPM@A@EAAPEAXI@Z"], comdat, align 8

$"??_7Out@@6B@" = comdat any

@"??_7Off@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GOff@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Off@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EStringOut@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GStringOut@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EStringOut@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

@"??_7StringOut@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EStringOut@@$4PPPPPPPM@A@EAAPEAXI@Z"], comdat, align 8

$"??_7StringOut@@6B@" = comdat any

@"??_7After@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GAfter@@UEAAPEAXI@Z"], comdat, align 8

$"??_7After@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GIos@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Ios@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIos@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GNoCtor@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GNoCtor@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GStill@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Ios@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GStill@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GPlain@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -8
  %t0 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1Plain@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 24)
  br label %L2
L2:
  ret ptr %start
}

$"??_GPlain@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GOut@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1Out@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1Ios@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GOut@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GOff@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -8
  %t0 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 24)
  br label %L2
L2:
  ret ptr %start
}

$"??_GOff@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GStringOut@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -136
  %t0 = getelementptr inbounds i8, ptr %start, i64 136
  call void @"??1StringOut@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 136
  call void @"??1Ios@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 152)
  br label %L2
L2:
  ret ptr %start
}

$"??_GStringOut@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GAfter@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -8
  %t0 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1After@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1Ios@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 24)
  br label %L2
L2:
  ret ptr %start
}

$"??_GAfter@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8NoCtor@@7B@" = comdat any

@"??_8NoCtor@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Still@@7B@" = comdat any

@"??_8Still@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8Plain@@7B@" = comdat any

@"??_8Plain@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8Out@@7B@" = comdat any

@"??_8Out@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Off@@7B@" = comdat any

@"??_8Off@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8StringOut@@7B@" = comdat any

@"??_8StringOut@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 136], comdat, align 4

$"??_8After@@7B@" = comdat any

@"??_8After@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

