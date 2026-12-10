target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [4 x i8], align 1
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Bitmap@E$00@@QEAA@XZ"(ptr %v23)
  store ptr %v23, ptr %v24, align 8
  %t1 = call ptr @"??B?$Bitmap@E$00@@QEAAPEAEXZ"(ptr %v23)
  store ptr %t1, ptr %v25, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = call ptr @"??B?$Bitmap@E$00@@QEBAPEBEXZ"(ptr %t2)
  store ptr %t3, ptr %v26, align 8
  %t4 = load ptr, ptr %v24, align 8
  %t5 = call ptr @"??B?$Bitmap@E$00@@QEBAPEBEXZ"(ptr %t4)
  store ptr %t5, ptr %v27, align 8
  %t6 = load ptr, ptr %v25, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = load ptr, ptr %v26, align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = zext i8 %t13 to i32
  %t15 = mul nsw i32 10, %t14
  %t16 = zext i8 %t9 to i32
  %t17 = add nsw i32 %t16, %t15
  %t18 = load ptr, ptr %v27, align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = zext i8 %t21 to i32
  %t23 = mul nsw i32 100, %t22
  %t24 = add nsw i32 %t17, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0?$Bitmap@E$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 4, 1
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v21, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = trunc i32 %t6 to i8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %v21, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i8 %t7, ptr %t11, align 1
  br label %L3
L3:
  %t12 = load i32, ptr %v21, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v21, align 4
  br label %L1
L4:
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0?$Bitmap@E$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Bitmap@E$00@@QEAAPEAEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$Bitmap@E$00@@QEAAPEAEXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Bitmap@E$00@@QEBAPEBEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"??B?$Bitmap@E$00@@QEBAPEBEXZ" = comdat any

