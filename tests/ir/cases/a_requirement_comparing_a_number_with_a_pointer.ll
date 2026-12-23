target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  store ptr @.str.0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 3 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load ptr, ptr %v35, align 8
  %t4 = call ptr @"??$?0PEBDPEBD@View@@QEAA@PEBD0@Z"(ptr %v36, ptr %t3, ptr %t2)
  %t5 = load ptr, ptr %v35, align 8
  %t6 = sext i32 3 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load ptr, ptr %v35, align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  %t12 = load ptr, ptr %v35, align 8
  %t13 = call ptr @"??0View@@QEAA@PEBD_K@Z"(ptr %v37, ptr %t12, i64 %t11)
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 2
  %t16 = zext i1 false to i32
  %t17 = add nsw i32 %t16, %t15
  %t18 = zext i1 true to i32
  %t19 = mul nsw i32 %t18, 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = getelementptr inbounds i8, ptr %v36, i64 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = trunc i64 %t22 to i32
  %t24 = mul nsw i32 %t23, 8
  %t25 = add nsw i32 %t20, %t24
  %t26 = getelementptr inbounds i8, ptr %v37, i64 8
  %t27 = load i64, ptr %t26, align 8
  %t28 = trunc i64 %t27 to i32
  %t29 = mul nsw i32 %t28, 1000
  %t30 = add nsw i32 %t25, %t29
  ret i32 %t30
}

define linkonce_odr dso_local ptr @"??$?0PEBDPEBD@View@@QEAA@PEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = ptrtoint ptr %t5 to i64
  %t8 = sub i64 %t6, %t7
  %t9 = sext i32 100 to i64
  %t10 = add i64 %t8, %t9
  store i64 %t10, ptr %t3, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??$?0PEBDPEBD@View@@QEAA@PEBD0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@PEBD_K@Z"(ptr %this, ptr %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store i64 %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i64, ptr %v26, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0View@@QEAA@PEBD_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"abc=d\00", align 1

