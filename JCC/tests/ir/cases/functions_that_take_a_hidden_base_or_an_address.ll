target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??W@YAH$$QEAPEBDW4Kind@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  ret i32 20
}

define dso_local i32 @"??V@YAH$$QEAPEBDW4Kind@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  ret i32 21
}

define dso_local i32 @"?c_tied_with_the_built_in@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = call i32 @"??$either@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z"(ptr %m1, ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  store ptr null, ptr %m3, align 8
  %t2 = call i32 @"??$both@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z"(ptr %m3, ptr %m2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_no_bool@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = call i32 @"??$either@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z"(ptr %m1, ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  store ptr null, ptr %m3, align 8
  %t2 = call i32 @"??$both@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z"(ptr %m3, ptr %m2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?takes@@YAHUAny@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  %t0 = load i32, ptr %v60, align 4
  ret i32 %t0
}

define dso_local i32 @"?takes_copied@@YAHUCopied@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  store i32 %a1, ptr %v64, align 4
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_template_takes_a_hidden_base@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$valid@$$CBUFromAny@@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$valid@AEAUFromAny@@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$valid@UFromCopied@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_taken@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v72 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0FromAny@@QEAA@XZ"(ptr %v72)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v72, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 4
  %t2 = call ptr @"??$?0UFromAny@@@Any@@QEAA@UFromAny@@@Z"(ptr %m0, i64 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?takes@@YAHUAny@@H@Z"(i32 %t3, i32 0)
  ret i32 %t4
}

define dso_local i32 @"?two@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?two@@YAHP6AHHH@Z@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = call i32 %t0(i32 1, i32 2)
  %t2 = add nsw i32 %t1, 200
  ret i32 %t2
}

define dso_local i32 @"?c_neither_is_before_the_other@@YAHXZ"() {
L0:
  %t0 = call i32 @"?two@@YAHP6AHHH@Z@Z"(ptr @"??$m@HH@Using@@SAHHH@Z")
  ret i32 %t0
}

define dso_local i32 @"?c_more_specialized@@YAHXZ"() {
L0:
  %v115 = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  store ptr @"??$n@H@Using@@SAHPEAH@Z", ptr %v115, align 8
  store ptr @"??$n@H@Returns@@SAHH@Z", ptr %v117, align 8
  %t0 = load ptr, ptr %v115, align 8
  %t1 = call i32 %t0(ptr null)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v117, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_hidden_by_its_own@@YAHXZ"() {
L0:
  %v120 = alloca ptr, align 8
  store ptr @"??$o@H@Using@@SAHH@Z", ptr %v120, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v122 = alloca i32, align 4
  store i32 0, ptr %v122, align 4
  %t0 = load i32, ptr %v122, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_tied_with_the_built_in@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v122, align 4
  %t4 = load i32, ptr %v122, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_no_bool@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v122, align 4
  %t8 = load i32, ptr %v122, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_template_takes_a_hidden_base@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v122, align 4
  %t12 = load i32, ptr %v122, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_taken@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v122, align 4
  %t16 = load i32, ptr %v122, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_neither_is_before_the_other@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v122, align 4
  %t20 = load i32, ptr %v122, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_more_specialized@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v122, align 4
  %t24 = load i32, ptr %v122, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_hidden_by_its_own@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v122, align 4
  %t28 = load i32, ptr %v122, align 4
  %t29 = and i32 %t28, 2147483647
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??$either@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = sub nsw i32 0, 100
  ret i32 %t0
}

$"??$either@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = sub nsw i32 0, 100
  ret i32 %t0
}

$"??$both@$$TUNumber@@@@YAH$$QEA$$T$$QEAUNumber@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$either@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i32 @"??BOnlyKind@@QEBA?AW4Kind@@XZ"(ptr %t2)
  %t4 = call i32 @"??W@YAH$$QEAPEBDW4Kind@@@Z"(ptr %m0, i32 %t3)
  ret i32 %t4
}

$"??$either@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = call i32 @"??BOnlyKind@@QEBA?AW4Kind@@XZ"(ptr %t2)
  %t4 = call i32 @"??V@YAH$$QEAPEBDW4Kind@@@Z"(ptr %m0, i32 %t3)
  ret i32 %t4
}

$"??$both@$$TUOnlyKind@@@@YAH$$QEA$$T$$QEAUOnlyKind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$valid@$$CBUFromAny@@@@YAHXZ"() comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v69, align 4
  %t2 = load i32, ptr %v69, align 4
  ret i32 %t2
}

$"??$valid@$$CBUFromAny@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$valid@AEAUFromAny@@@@YAHXZ"() comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v69, align 4
  %t2 = load i32, ptr %v69, align 4
  ret i32 %t2
}

$"??$valid@AEAUFromAny@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$valid@UFromCopied@@@@YAHXZ"() comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 0, ptr %v69, align 4
  %t0 = load i32, ptr %v69, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v69, align 4
  %t2 = load i32, ptr %v69, align 4
  ret i32 %t2
}

$"??$valid@UFromCopied@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0FromAny@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$?0H@Any@@QEAA@H@Z"(ptr %t0, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FromAny@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UFromAny@@@Any@@QEAA@UFromAny@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 100 to i64
  %t3 = add i64 8, %t2
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UFromAny@@@Any@@QEAA@UFromAny@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HH@Using@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v124 = alloca i32, align 4
  %v125 = alloca i32, align 4
  store i32 %a0, ptr %v124, align 4
  store i32 %a1, ptr %v125, align 4
  ret i32 12
}

$"??$m@HH@Using@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@H@Using@@SAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v96 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  ret i32 13
}

$"??$n@H@Using@@SAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@H@Returns@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  ret i32 2
}

$"??$n@H@Returns@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$o@H@Using@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v101, align 4
  ret i32 14
}

$"??$o@H@Using@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??BOnlyKind@@QEBA?AW4Kind@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BOnlyKind@@QEBA?AW4Kind@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Any@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 100 to i64
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@Any@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

