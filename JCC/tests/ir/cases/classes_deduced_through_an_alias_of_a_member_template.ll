target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v64 = alloca [1 x i8], align 1
  store i32 0, ptr %m0, align 4
  store double 0x3FF8000000000000, ptr %m1, align 8
  %t0 = call ptr @"??0?$B@HN@?$A@H@@QEAA@AEBHAEBN@Z"(ptr %v64, ptr %m0, ptr %m1)
  %t1 = zext i1 true to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  store i32 0, ptr %m0, align 4
  store i8 97, ptr %m1, align 1
  %t0 = call ptr @"??0?$B@HD@?$A@H@@QEAA@AEBHAEBD@Z"(ptr %v66, ptr %m0, ptr %m1)
  %t1 = zext i1 true to i64
  %t2 = add i64 1, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v68 = alloca [1 x i8], align 1
  store double 0x3FF8000000000000, ptr %m0, align 8
  store i32 0, ptr %m1, align 4
  %t0 = call ptr @"??0?$B@HN@?$A@H@@QEAA@AEBHAEBN@Z"(ptr %v68, ptr %m1, ptr %m0)
  %t1 = trunc i64 1 to i32
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v70 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$P@H@@QEAA@H@Z"(ptr %v70, i32 3)
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca [8 x i8], align 8
  store i32 0, ptr %v72, align 4
  %t0 = call ptr @"??0?$P@PEAH@@QEAA@PEAH@Z"(ptr %v73, ptr %v72)
  %t1 = trunc i64 8 to i32
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v75 = alloca [1 x i8], align 1
  store i8 99, ptr %m0, align 1
  store i32 0, ptr %m1, align 4
  %t0 = call ptr @"??0?$B@HD@?$A@H@@QEAA@AEBHAEBD@Z"(ptr %v75, ptr %m1, ptr %m0)
  %t1 = trunc i64 1 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca i32, align 4
  store i32 0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v77, align 4
  %t4 = load i32, ptr %v77, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v77, align 4
  %t8 = load i32, ptr %v77, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v77, align 4
  %t12 = load i32, ptr %v77, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v77, align 4
  %t16 = load i32, ptr %v77, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v77, align 4
  %t20 = load i32, ptr %v77, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v77, align 4
  %t24 = load i32, ptr %v77, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0?$B@HN@?$A@H@@QEAA@AEBHAEBN@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$B@HN@?$A@H@@QEAA@AEBHAEBN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$B@HD@?$A@H@@QEAA@AEBHAEBD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$B@HD@?$A@H@@QEAA@AEBHAEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v55, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$P@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@PEAH@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$P@PEAH@@QEAA@PEAH@Z" = comdat any

