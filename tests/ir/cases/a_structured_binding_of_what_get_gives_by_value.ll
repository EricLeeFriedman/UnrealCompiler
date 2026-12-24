target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?trace@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v54 = alloca i64, align 8
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v54, align 8
  call void @"??$get@$0A@@U@@QEBA?AUD@@XZ"(ptr %v55, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v56, align 8
  call void @"??$get@$00@U@@QEBA?AUD@@XZ"(ptr %v55, ptr sret([4 x i8]) align 4 %m1)
  store ptr %m1, ptr %v57, align 8
  %t1 = call i16 @"??$get@$0A@@T@@QEBAFXZ"(ptr %v58)
  %t2 = sext i16 %t1 to i64
  store i64 %t2, ptr %m2, align 8
  store ptr %m2, ptr %v59, align 8
  %t3 = call i16 @"??$get@$00@T@@QEBAFXZ"(ptr %v58)
  %t4 = sext i16 %t3 to i64
  store i64 %t4, ptr %m3, align 8
  store ptr %m3, ptr %v60, align 8
  %t5 = load ptr, ptr %v56, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %v56, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load ptr, ptr %v57, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v59, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = sext i32 10000 to i64
  %t17 = mul nsw i64 %t15, %t16
  %t18 = sext i32 %t13 to i64
  %t19 = add nsw i64 %t18, %t17
  %t20 = load ptr, ptr %v60, align 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = sext i32 100000 to i64
  %t23 = mul nsw i64 %t21, %t22
  %t24 = add nsw i64 %t19, %t23
  store i64 %t24, ptr %v54, align 8
  call void @"??1D@@QEAA@XZ"(ptr %m1)
  call void @"??1D@@QEAA@XZ"(ptr %m0)
  %t25 = load i64, ptr %v54, align 8
  %t26 = sext i32 100 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = load i32, ptr @"?trace@@3HA", align 4
  %t29 = sext i32 %t28 to i64
  %t30 = add nsw i64 %t27, %t29
  %t31 = trunc i64 %t30 to i32
  ret i32 %t31
}

define linkonce_odr dso_local void @"??$get@$0A@@U@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$get@$0A@@U@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local void @"??$get@$00@U@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = add i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$get@$00@U@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local i16 @"??$get@$0A@@T@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i16
  ret i16 %t2
}

$"??$get@$0A@@T@@QEBAFXZ" = comdat any

define linkonce_odr dso_local i16 @"??$get@$00@T@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 1, %t0
  %t2 = trunc i64 %t1 to i16
  ret i16 %t2
}

$"??$get@$00@T@@QEBAFXZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?trace@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?trace@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0D@@QEAA@H@Z" = comdat any

