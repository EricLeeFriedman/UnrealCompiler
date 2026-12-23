target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run_chain@@YAHXZ"() {
L0:
  %v50 = alloca [24 x i8], align 8
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %t0 = sext i32 0 to i64
  %t1 = call ptr @"??0?$Storage@_K@@QEAA@_K@Z"(ptr %v50, i64 %t0)
  %t2 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v50, i64 16
  %t4 = call ptr @"??0?$Storage@H@@QEAA@H@Z"(ptr %t3, i32 5)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = sext i32 3 to i64
  %t7 = call i64 @"?add@?$Integral@_K@@QEAA_K_K@Z"(ptr %v50, i64 %t6)
  %t8 = call ptr @"??0?$Storage@H@@QEAA@H@Z"(ptr %v51, i32 40)
  %t9 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 7, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 7, ptr %t10, align 4
  %t11 = trunc i32 2 to i16
  store i16 %t11, ptr %v52, align 2
  %t12 = call i32 @"?load@Det@@QEBAHXZ"(ptr %v50)
  %t13 = load i32, ptr %v51, align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = getelementptr inbounds i8, ptr %v51, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i16, ptr %v52, align 2
  %t20 = sext i16 %t19 to i32
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v50, i64 16
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t22, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca [16 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v62, i64 8
  %t1 = call ptr @"??0?$Storage@H@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = getelementptr inbounds i8, ptr %v62, i64 8
  store ptr @"??_7?$One@H@@6B@", ptr %v62, align 8
  %t3 = getelementptr inbounds i8, ptr %v62, i64 12
  store i32 7, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v62, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v62, i64 12
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v62, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %v62)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  %t16 = call i32 @"?run_chain@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0?$Storage@_K@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v17, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Storage@_K@@QEAA@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Storage@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Storage@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?add@?$Integral@_K@@QEAA_K_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i64, align 8
  %v27 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  store i64 %t1, ptr %v27, align 8
  %t2 = load i64, ptr %v25, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = add i64 %t4, %t2
  store i64 %t5, ptr %t3, align 8
  %t6 = load i64, ptr %v27, align 8
  ret i64 %t6
}

$"?add@?$Integral@_K@@QEAA_K_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?load@Det@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?load@Det@@QEBAHXZ" = comdat any

@"??_7?$One@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@?$One@H@@UEAAHXZ"], comdat, align 8

$"??_7?$One@H@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?get@?$One@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@?$One@H@@UEAAHXZ" = comdat any

