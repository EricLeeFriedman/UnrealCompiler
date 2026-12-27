target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k7@@3HA" = dso_local global i32 7, align 4

@"?n@@3HB" = dso_local constant i32 3, align 4

define dso_local i32 @"?three@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 3, %t0
  ret i32 %t1
}

define dso_local i32 @"?one@@YAHPERS@@QEAHAEAU1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?two@@YAHPERS@@Q6AHH@ZAEAU1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 2)
  ret i32 %t5
}

define dso_local i32 @"?vol@@YAHPESS@@REAHAEAU1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load atomic volatile ptr, ptr %t3 acquire, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?res@@YAHPEQS@@PEIAHAEAU1@@Z"(i32 %a0, ptr %a1) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %v32, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?twice@@YAHPERS@@QEQ1@H@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret i32 5
}

define dso_local i32 @"?by_ref@@YAHU?$I@AEBH$1?n@@3HB@@@Z"(i8 %a0) {
L0:
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  %t0 = call ptr @"?at@?$I@AEBH$1?n@@3HB@@SAPEBHXZ"()
  %t1 = icmp eq ptr %t0, @"?n@@3HB"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?by_value@@YAHU?$J@AEBHH$02$1?n@@3HB@@@Z"(i8 %a0) {
L0:
  %v54 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v54, align 1
  %t0 = call ptr @"?at@?$J@AEBHH$02$1?n@@3HB@@SAPEBHXZ"()
  %t1 = icmp eq ptr %t0, @"?n@@3HB"
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v57 = alloca [40 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 40, i1 false)
  store ptr @"?k7@@3HA", ptr %v57, align 8
  %t0 = getelementptr inbounds i8, ptr %v57, i64 8
  store ptr @"?three@@YAHH@Z", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v57, i64 16
  store ptr @"?k7@@3HA", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"?k7@@3HA", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v57, i64 32
  store i32 1, ptr %t3, align 4
  %t4 = call i32 @"?one@@YAHPERS@@QEAHAEAU1@@Z"(i32 0, ptr %v57)
  %t5 = icmp ne i32 %t4, 7
  br i1 %t5, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t6 = call i32 @"?two@@YAHPERS@@Q6AHH@ZAEAU1@@Z"(i32 8, ptr %v57)
  %t7 = icmp ne i32 %t6, 6
  br i1 %t7, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t8 = call i32 @"?vol@@YAHPESS@@REAHAEAU1@@Z"(i32 16, ptr %v57)
  %t9 = icmp ne i32 %t8, 7
  br i1 %t9, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t10 = call i32 @"?res@@YAHPEQS@@PEIAHAEAU1@@Z"(i32 24, ptr %v57)
  %t11 = icmp ne i32 %t10, 7
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t12 = call i32 @"?twice@@YAHPERS@@QEQ1@H@Z"(i32 -1)
  %t13 = icmp ne i32 %t12, 5
  br i1 %t13, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t14 = load i8, ptr %m0, align 1
  %t15 = call i32 @"?by_ref@@YAHU?$I@AEBH$1?n@@3HB@@@Z"(i8 %t14)
  %t16 = icmp ne i32 %t15, 0
  %t17 = xor i1 %t16, true
  br i1 %t17, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t18 = load i8, ptr %m1, align 1
  %t19 = call i32 @"?by_value@@YAHU?$J@AEBHH$02$1?n@@3HB@@@Z"(i8 %t18)
  %t20 = icmp ne i32 %t19, 0
  %t21 = xor i1 %t20, true
  br i1 %t21, label %L13, label %L14
L13:
  ret i32 7
L14:
  ret i32 0
}

define linkonce_odr dso_local ptr @"?at@?$I@AEBH$1?n@@3HB@@SAPEBHXZ"() comdat {
L0:
  ret ptr @"?n@@3HB"
}

$"?at@?$I@AEBH$1?n@@3HB@@SAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?at@?$J@AEBHH$02$1?n@@3HB@@SAPEBHXZ"() comdat {
L0:
  ret ptr @"?n@@3HB"
}

$"?at@?$J@AEBHH$02$1?n@@3HB@@SAPEBHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

