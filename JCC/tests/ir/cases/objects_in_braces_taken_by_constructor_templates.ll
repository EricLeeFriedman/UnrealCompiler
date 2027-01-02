target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0S0@@QEAA@H@Z"(ptr @"?s0@@3US0@@A", i32 1)
  ret void
}

@"?s0@@3US0@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0S0@@QEAA@H@Z"(ptr @"?s1@@3US1@@A", i32 1)
  ret void
}

@"?s1@@3US1@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 8, i1 false)
  store ptr @"?s0@@3US0@@A", ptr %v41, align 8
  %t0 = call ptr @"??$?0AEAU?$H@US0@@@@@S0@@QEAA@AEAU?$H@US0@@@@@Z"(ptr %m0, ptr %v41)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v43 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 8, i1 false)
  store ptr @"?s1@@3US1@@A", ptr %v43, align 8
  %t0 = call ptr @"??$?0AEAU?$H@US1@@@@@S0@@QEAA@AEAU?$H@US1@@@@@Z"(ptr %m0, ptr %v43)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 8, i1 false)
  store ptr @"?s0@@3US0@@A", ptr %v45, align 8
  %t0 = call ptr @"??$?0AEAU?$H@US0@@@@@S0@@QEAA@AEAU?$H@US0@@@@@Z"(ptr %m0, ptr %v45)
  %t1 = call i32 @"??$by_const@US0@@@@YAHAEBUS0@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr @"?s1@@3US1@@A", ptr %v47, align 8
  %t0 = call ptr @"??$?0AEAU?$H@US1@@@@@S0@@QEAA@AEAU?$H@US1@@@@@Z"(ptr %m0, ptr %v47)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$by_value@US1@@@@YAHUS1@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v49 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 8, i1 false)
  store ptr @"?s1@@3US1@@A", ptr %v49, align 8
  %t0 = call ptr @"??$?0AEBU?$H@US1@@@@@S0@@QEAA@AEBU?$H@US1@@@@@Z"(ptr %m0, ptr %v49)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  store i32 0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v51, align 4
  %t4 = load i32, ptr %v51, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v51, align 4
  %t8 = load i32, ptr %v51, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v51, align 4
  %t12 = load i32, ptr %v51, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v51, align 4
  %t16 = load i32, ptr %v51, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v51, align 4
  %t20 = load i32, ptr %v51, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??0S0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAU?$H@US0@@@@@S0@@QEAA@AEAU?$H@US0@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 20, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAU?$H@US0@@@@@S0@@QEAA@AEAU?$H@US0@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAU?$H@US1@@@@@S0@@QEAA@AEAU?$H@US1@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 20, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAU?$H@US1@@@@@S0@@QEAA@AEAU?$H@US1@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_const@US0@@@@YAHAEBUS0@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$by_const@US0@@@@YAHAEBUS0@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_value@US1@@@@YAHUS1@@@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  ret i32 %t0
}

$"??$by_value@US1@@@@YAHUS1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBU?$H@US1@@@@@S0@@QEAA@AEBU?$H@US1@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 20, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEBU?$H@US1@@@@@S0@@QEAA@AEBU?$H@US1@@@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

