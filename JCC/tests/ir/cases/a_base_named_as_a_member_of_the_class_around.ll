target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0DefinitionData@Rec@@QEAA@PEAU1@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 1 to i8
  %t3 = load i8, ptr %t1, align 1
  %t4 = and i8 %t3, -2
  %t5 = and i8 %t2, 1
  %t6 = shl i8 %t5, 0
  %t7 = or i8 %t4, %t6
  store i8 %t7, ptr %t1, align 1
  %t8 = trunc i32 2 to i8
  %t9 = load i8, ptr %t1, align 1
  %t10 = and i8 %t9, -7
  %t11 = and i8 %t8, 3
  %t12 = shl i8 %t11, 1
  %t13 = or i8 %t10, %t12
  store i8 %t13, ptr %t1, align 1
  %t14 = getelementptr inbounds i8, ptr %t1, i64 8
  %t15 = load ptr, ptr %v32, align 8
  store ptr %t15, ptr %t14, align 8
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

define dso_local i32 @"?go@Rec@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca [32 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0LDD@Rec@@QEAA@PEAU1@PEAUInfo@@I@Z"(ptr %v35, ptr %t0, ptr null, i32 7)
  %t2 = load i8, ptr %v35, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = load i8, ptr %v35, align 1
  %t6 = lshr i8 %t5, 1
  %t7 = trunc i8 %t6 to i2
  %t8 = zext i2 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = getelementptr inbounds i8, ptr %v35, i64 16
  %t12 = load i8, ptr %t11, align 1
  %t13 = trunc i8 %t12 to i4
  %t14 = zext i4 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [8 x i8], align 8
  %t0 = call i32 @"?go@Rec@@QEAAHXZ"(ptr %v37)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0LDD@Rec@@QEAA@PEAU1@PEAUInfo@@I@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  store i32 %a2, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0DefinitionData@Rec@@QEAA@PEAU1@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %v29, align 4
  %t6 = trunc i32 %t5 to i8
  %t7 = load i8, ptr %t4, align 1
  %t8 = and i8 %t7, -16
  %t9 = and i8 %t6, 15
  %t10 = shl i8 %t9, 0
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %t4, align 1
  %t12 = getelementptr inbounds i8, ptr %t3, i64 24
  %t13 = load ptr, ptr %v28, align 8
  store ptr %t13, ptr %t12, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = trunc i32 0 to i8
  %t16 = load i8, ptr %t14, align 1
  %t17 = and i8 %t16, -2
  %t18 = and i8 %t15, 1
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %t14, align 1
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0LDD@Rec@@QEAA@PEAU1@PEAUInfo@@I@Z" = comdat any

