target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?u_a@@YAHUS0@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v79, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v79, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US0@@@T0@@QEAA@US0@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?u_b@@YAHUS1@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v81, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v81, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US1@@@T0@@QEAA@US1@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?u_c@@YAHUS2@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v83, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US2@@@T0@@QEAA@US2@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?u_d@@YAHUS3@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v85, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v85, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US3@@@T0@@QEAA@US3@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?u_e@@YAHUS4@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v87, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v87, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US4@@@T0@@QEAA@US4@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?u_f@@YAHUS0@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v89, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v89, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US0@@@T0@@QEAA@US0@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  store i32 0, ptr %v92, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v92, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??$?0US0@@@T0@@QEAA@US0@@@Z"(ptr %m0, i32 %t0)
  %t2 = call i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  store i32 0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_g@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v94, align 4
  %t4 = load i32, ptr %v94, align 4
  %t5 = and i32 %t4, 2147483647
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??$?0US0@@@T0@@QEAA@US0@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 1000, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0US0@@@T0@@QEAA@US0@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$br@UT0@@@@YAH$$QEAUT0@@@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$br@UT0@@@@YAH$$QEAUT0@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0US1@@@T0@@QEAA@US1@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 1000, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0US1@@@T0@@QEAA@US1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0US2@@@T0@@QEAA@US2@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 1000, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0US2@@@T0@@QEAA@US2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0US3@@@T0@@QEAA@US3@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 1000, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0US3@@@T0@@QEAA@US3@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0US4@@@T0@@QEAA@US4@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 1000, %t2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0US4@@@T0@@QEAA@US4@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

