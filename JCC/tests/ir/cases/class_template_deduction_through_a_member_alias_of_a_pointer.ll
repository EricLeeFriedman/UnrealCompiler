target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [16 x i8], align 8
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$View@DU?$Traits@D@@@@QEAA@QEBD@Z"(ptr %v39, ptr @.str.0)
  %t1 = sext i32 1 to i64
  %t2 = call ptr @"??0?$View@_SU?$Traits@_S@@@@QEAA@QEB_S_K@Z"(ptr %v40, ptr @.str.1, i64 %t1)
  store i32 40, ptr %v41, align 4
  %t3 = call ptr @"??0?$Box@H@@QEAA@PEAH@Z"(ptr %v42, ptr %v41)
  %t4 = getelementptr inbounds i8, ptr %v39, i64 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = getelementptr inbounds i8, ptr %v40, i64 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = sext i32 100 to i64
  %t13 = mul i64 2, %t12
  %t14 = sext i32 %t11 to i64
  %t15 = add i64 %t14, %t13
  %t16 = load ptr, ptr %v42, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = add i64 %t15, %t18
  %t20 = sext i32 251 to i64
  %t21 = urem i64 %t19, %t20
  %t22 = trunc i64 %t21 to i32
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0?$View@DU?$Traits@D@@@@QEAA@QEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = sext i32 0 to i64
  store i64 %t4, ptr %t3, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v22, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = add i64 %t15, 1
  store i64 %t16, ptr %t14, align 8
  br label %L1
L3:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0?$View@DU?$Traits@D@@@@QEAA@QEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@_SU?$Traits@_S@@@@QEAA@QEB_S_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v25, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@_SU?$Traits@_S@@@@QEAA@QEB_S_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@@QEAA@PEAH@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [3 x i16] [i16 104, i16 105, i16 0], align 2

