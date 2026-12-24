target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?later@@3HA" = dso_local global i32 9, align 4

define dso_local ptr @"??0Later@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %v53 = alloca ptr, align 8
  store ptr null, ptr %v53, align 8
  %t0 = call ptr @"??0Later@@QEAA@XZ"(ptr %m0)
  %t1 = call i32 @"?get@Later@@QEAAHXZ"(ptr %m0)
  %t2 = call ptr @"??0?$Of@H@@QEAA@XZ"(ptr %m1)
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 10, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??0Inner@Outer@@QEAA@XZ"(ptr %m2)
  %t7 = load i32, ptr %m2, align 4
  %t8 = mul nsw i32 100, %t7
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"??0Wide@@QEAA@XZ"(ptr %m3)
  %t11 = getelementptr inbounds i8, ptr %m3, i64 8
  %t12 = load i64, ptr %t11, align 8
  %t13 = xor i64 0, -1
  %t14 = icmp eq i64 %t12, %t13
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 1000, %t15
  %t17 = add nsw i32 %t9, %t16
  %t18 = call ptr @"??0Listed@@QEAA@XZ"(ptr %m4)
  %t19 = load i32, ptr %m4, align 4
  %t20 = mul nsw i32 10000, %t19
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?get@Later@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Later@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Of@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Of@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Inner@Outer@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Inner@Outer@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 18446744073709551615, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wide@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Listed@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Listed@@QEAA@XZ" = comdat any

