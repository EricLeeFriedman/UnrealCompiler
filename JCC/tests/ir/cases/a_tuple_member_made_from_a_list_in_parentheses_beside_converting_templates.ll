target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v87 = alloca [16 x i8], align 4
  %v88 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Track@@QEAA@XZ"(ptr %v87)
  store i32 3, ptr %m0, align 4
  store i32 4, ptr %m1, align 4
  %t1 = call ptr @"??$?0HH@?$Tup@HH@@QEAA@$$QEAH0@Z"(ptr %v88, ptr %m0, ptr %m1)
  %t2 = load i32, ptr %v87, align 4
  %t3 = getelementptr inbounds i8, ptr %v87, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr %v87, i64 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t6, %t10
  %t12 = load i32, ptr %v88, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = getelementptr inbounds i8, ptr %v88, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0Track@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sub nsw i32 0, 1
  store i32 %t2, ptr %m0, align 4
  %t3 = sub nsw i32 0, 2
  store i32 %t3, ptr %m1, align 4
  %t4 = call ptr @"??$?0HH@?$Tup@HH@@QEAA@$$QEAH0@Z"(ptr %t1, ptr %m0, ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 5, ptr %m2, align 4
  store i32 6, ptr %m3, align 4
  %t6 = call ptr @"??$?0HH@?$Tup@HH@@QEAA@$$QEAH0@Z"(ptr %t5, ptr %m2, ptr %m3)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Track@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0HH@?$Tup@HH@@QEAA@$$QEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load ptr, ptr %v65, align 8
  %t7 = call ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t5, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?0HH@?$Tup@HH@@QEAA@$$QEAH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  ret ptr %t0
}

$"??$fwd@H@@YA$$QEAHAEAH@Z" = comdat any

