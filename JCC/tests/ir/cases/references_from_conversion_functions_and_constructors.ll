target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0F@@QEAA@HH@Z"(ptr @"?g@@3UF@@A", i32 5, i32 0)
  ret void
}

@"?g@@3UF@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?cr@@YAHAEBUF@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?bv@@YAHUF@@@Z"(i32 %a0) {
L0:
  %v39 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0UH@@@F@@QEAA@$$QEAUH@@@Z"(ptr %m0, ptr %m1)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v43 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m0, ptr %v43)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m1, ptr %v43)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BH2@@QEAA$$QEAUF@@XZ"(ptr %m0)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BH2@@QEAA$$QEAUF@@XZ"(ptr %m1)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BH2@@QEAA$$QEAUF@@XZ"(ptr %v46)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BH2@@QEAA$$QEAUF@@XZ"(ptr %v46)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0AEAUH3@@@F@@QEAA@AEAUH3@@@Z"(ptr %m0, ptr %v48)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BH3@@QEBAAEAUF@@XZ"(ptr %v48)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z"(ptr %m0, ptr %v50)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z"(ptr %m1, ptr %v50)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m0, ptr %v52)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?bv@@YAHUF@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %v54 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BH@@QEBA$$QEAUF@@XZ"(ptr %v54)
  %t1 = call i32 @"?rr@@YAH$$QEAUF@@@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BH@@QEBA$$QEAUF@@XZ"(ptr %v54)
  %t4 = call i32 @"?cr@@YAHAEBUF@@@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v56 = alloca [1 x i8], align 1
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %t0 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m0, ptr %v56)
  store ptr %m0, ptr %v57, align 8
  %t1 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m1, ptr %v56)
  store ptr %m1, ptr %v58, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v58, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %t0 = call ptr @"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z"(ptr %m0, ptr %v60)
  store ptr %m0, ptr %v61, align 8
  %t1 = call ptr @"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z"(ptr %m1, ptr %v60)
  store ptr %m1, ptr %v62, align 8
  %t2 = load ptr, ptr %v61, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v62, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m0, ptr %v64)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local ptr @"?q@@YA$$QEAUF@@UH@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v65 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v65, align 1
  %t0 = call ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %m0, ptr %v65)
  ret ptr %m0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  store i32 0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v68, align 4
  %t4 = load i32, ptr %v68, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v68, align 4
  %t8 = load i32, ptr %v68, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v68, align 4
  %t12 = load i32, ptr %v68, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v68, align 4
  %t16 = load i32, ptr %v68, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v68, align 4
  %t20 = load i32, ptr %v68, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v68, align 4
  %t24 = load i32, ptr %v68, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v68, align 4
  %t28 = load i32, ptr %v68, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v68, align 4
  %t32 = load i32, ptr %v68, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v68, align 4
  %t36 = load i32, ptr %v68, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v68, align 4
  %t40 = load i32, ptr %v68, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v68, align 4
  %t44 = load i32, ptr %v68, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0F@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UH@@@F@@QEAA@$$QEAUH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UH@@@F@@QEAA@$$QEAUH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUH@@@F@@QEAA@AEAUH@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BH2@@QEAA$$QEAUF@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g@@3UF@@A"
}

$"??BH2@@QEAA$$QEAUF@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUH3@@@F@@QEAA@AEAUH3@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUH3@@@F@@QEAA@AEAUH3@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BH3@@QEBAAEAUF@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g@@3UF@@A"
}

$"??BH3@@QEBAAEAUF@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUH4@@@F@@QEAA@AEAUH4@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BH@@QEBA$$QEAUF@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g@@3UF@@A"
}

$"??BH@@QEBA$$QEAUF@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

