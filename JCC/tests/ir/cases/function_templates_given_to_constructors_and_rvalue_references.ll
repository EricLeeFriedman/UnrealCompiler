target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plus_two@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?same@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  ret i32 %t0
}

define dso_local i32 @"?both@@YAH$$Q6AHH@ZA6AHH@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v45, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local ptr @"?cast@@YA$$Q6AHH@ZXZ"() {
L0:
  ret ptr @"?same@@YAHH@Z"
}

define dso_local i32 @"?pick@@YAHU?$initializer_list@U?$initializer_list@H@std@@@std@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAHU?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [32 x i8], align 8
  %m9 = alloca [12 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 8
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %t0 = call ptr @"??0ByPointer@@QEAA@P6AHH@Z@Z"(ptr %v53, ptr @"??$plus_ten@H@@YAHH@Z")
  %t1 = call ptr @"??0ByReference@@QEAA@A6AHH@Z@Z"(ptr %v54, ptr @"??$plus_ten@H@@YAHH@Z")
  %t2 = call ptr @"??0ByPointer@@QEAA@P6AHH@Z@Z"(ptr %v55, ptr @"??$plus_ten@H@@YAHH@Z")
  %t3 = call ptr @"??0Holder@@QEAA@XZ"(ptr %v56)
  %t4 = load ptr, ptr %v53, align 8
  %t5 = call i32 %t4(i32 1)
  %t6 = load ptr, ptr %v54, align 8
  %t7 = call i32 %t6(i32 2)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v55, align 8
  %t11 = call i32 %t10(i32 3)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v56, align 8
  %t15 = call i32 %t14(i32 4)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v57, align 4
  %t18 = call i32 @"?both@@YAH$$Q6AHH@ZA6AHH@Z@Z"(ptr @"??$plus_ten@H@@YAHH@Z", ptr @"?plus_two@@YAHH@Z")
  %t19 = call i32 @"?plus_two@@YAHH@Z"(i32 1)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?plus_two@@YAHH@Z"(i32 2)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call ptr @"?cast@@YA$$Q6AHH@ZXZ"()
  %t24 = call i32 %t23(i32 5)
  %t25 = add nsw i32 %t22, %t24
  %t26 = load i32, ptr %v57, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v57, align 4
  store i32 1, ptr %m3, align 4
  %t28 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t29, align 4
  store ptr %m3, ptr %m2, align 8
  %t30 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 3, ptr %t30, align 8
  %t31 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 4, ptr %m4, align 4
  store ptr %m4, ptr %t31, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  store i64 1, ptr %t32, align 8
  store ptr %m2, ptr %m1, align 8
  %t33 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t33, align 8
  %t34 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 5, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t35 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t35, align 8
  store ptr %m5, ptr %t34, align 8
  %t36 = getelementptr inbounds i8, ptr %t34, i64 8
  store i64 1, ptr %t36, align 8
  store ptr %m1, ptr %m0, align 8
  %t37 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t37, align 8
  %t38 = call i32 @"?pick@@YAHU?$initializer_list@U?$initializer_list@U?$initializer_list@H@std@@@std@@@std@@@Z"(ptr %m0)
  %t39 = mul nsw i32 %t38, 10000
  store i32 1, ptr %m9, align 4
  %t40 = getelementptr inbounds i8, ptr %m9, i64 4
  store i32 2, ptr %t40, align 4
  %t41 = getelementptr inbounds i8, ptr %m9, i64 8
  store i32 3, ptr %t41, align 4
  store ptr %m9, ptr %m8, align 8
  %t42 = getelementptr inbounds i8, ptr %m8, i64 8
  store i64 3, ptr %t42, align 8
  %t43 = getelementptr inbounds i8, ptr %m8, i64 16
  store i32 4, ptr %m10, align 4
  store ptr %m10, ptr %t43, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 8
  store i64 1, ptr %t44, align 8
  store ptr %m8, ptr %m7, align 8
  %t45 = getelementptr inbounds i8, ptr %m7, i64 8
  store i64 2, ptr %t45, align 8
  %t46 = call i32 @"?pick@@YAHU?$initializer_list@U?$initializer_list@H@std@@@std@@@Z"(ptr %m7)
  %t47 = mul nsw i32 %t46, 100000
  %t48 = add nsw i32 %t39, %t47
  %t49 = load i32, ptr %v57, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v57, align 4
  %t51 = load i32, ptr %v57, align 4
  ret i32 %t51
}

define linkonce_odr dso_local i32 @"??$plus_ten@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"??$plus_ten@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ByPointer@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0ByPointer@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ByReference@@QEAA@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0ByReference@@QEAA@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0ByPointer@@QEAA@P6AHH@Z@Z"(ptr %t1, ptr @"??$plus_ten@H@@YAHH@Z")
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Holder@@QEAA@XZ" = comdat any

