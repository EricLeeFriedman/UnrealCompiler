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
  %t2 = load i32, ptr %t1, align 1
  %t3 = and i32 %t2, -2
  %t4 = and i32 1, 1
  %t5 = shl i32 %t4, 0
  %t6 = or i32 %t3, %t5
  store i32 %t6, ptr %t1, align 1
  %t7 = load i32, ptr %t1, align 1
  %t8 = and i32 %t7, -7
  %t9 = and i32 2, 3
  %t10 = shl i32 %t9, 1
  %t11 = or i32 %t8, %t10
  store i32 %t11, ptr %t1, align 1
  %t12 = getelementptr inbounds i8, ptr %t1, i64 8
  %t13 = load ptr, ptr %v32, align 8
  store ptr %t13, ptr %t12, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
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
  %t6 = load i32, ptr %t4, align 1
  %t7 = and i32 %t6, -16
  %t8 = and i32 %t5, 15
  %t9 = shl i32 %t8, 0
  %t10 = or i32 %t7, %t9
  store i32 %t10, ptr %t4, align 1
  %t11 = getelementptr inbounds i8, ptr %t3, i64 24
  %t12 = load ptr, ptr %v28, align 8
  store ptr %t12, ptr %t11, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 1
  %t15 = and i32 %t14, -2
  %t16 = and i32 0, 1
  %t17 = shl i32 %t16, 0
  %t18 = or i32 %t15, %t17
  store i32 %t18, ptr %t13, align 1
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0LDD@Rec@@QEAA@PEAU1@PEAUInfo@@I@Z" = comdat any

