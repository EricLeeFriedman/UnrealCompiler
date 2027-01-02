target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  store i32 4, ptr %m0, align 4
  %t0 = call i32 @"??$c@JH@?$dv@Ua1@@@@SAHAEAUa1@@PEAJ$$QEAH@Z"(ptr %v48, ptr %v49, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$c@J$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAJ@Z"(ptr %v48, ptr %v49)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca i64, align 8
  store i32 4, ptr %m0, align 4
  %t0 = call i32 @"??$c@_JH@?$dx@Ua1@@@@SAHAEAUa1@@PEA_J$$QEAH@Z"(ptr %v63, ptr %v64, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = call i32 @"??$c@H$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAH@Z"(ptr %v63, ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v92 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@H@de@@QEAAHH@Z"(ptr %v92, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@D@bs@@QEAAHD@Z"(ptr %v92, i8 97)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$h@H@de@@QEAAHHH@Z"(ptr %v92, i32 1, i32 1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$h@D@bs@@QEAAHDH@Z"(ptr %v92, i8 97, i32 1)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  store i32 2, ptr %m0, align 4
  store i32 1, ptr %m1, align 4
  %t0 = call i32 @"??$ff@HH@@YAH$$QEAH0@Z"(ptr %m1, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store i32 1, ptr %m2, align 4
  %t2 = call i32 @"??$ff@H@@YAH$$QEAH@Z"(ptr %m2)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 2, ptr %m0, align 4
  %t0 = call i32 @"??$fg@HH@@YAHH$$QEAH@Z"(i32 1, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$fg@H$$V@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v157 = alloca [1 x i8], align 1
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??$f@H@?$e2@J@@SAHAEBJH@Z"(ptr %m0, i32 1)
  %t1 = mul nsw i32 %t0, 1000
  store i32 1, ptr %m1, align 4
  %t2 = call i32 @"??$f@D@?$e1@J@@SAHAEBJD@Z"(ptr %m1, i8 99)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  store i32 1, ptr %m2, align 4
  %t5 = call i32 @"??$g@H@?$e2@J@@QEBAHAEBJH@Z"(ptr %v157, ptr %m2, i32 1)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  store i32 1, ptr %m3, align 4
  %t8 = call i32 @"??$g@D@?$e1@J@@QEBAHAEBJD@Z"(ptr %v157, ptr %m3, i8 99)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$h@$$CBD@?$e1@J@@QEAAHJPEBD@Z"(ptr %v157, i32 1, ptr @.str.0)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$h@H@?$e2@J@@QEAAHJH@Z"(ptr %v157, i32 1, i32 1)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v170 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v170, i64 1
  %t1 = call i32 @"??$g@H@?$e1@UX@?1??c_6@@YAHXZ@@@QEBAHAEBUX@?1??c_6@@YAHXZ@H@Z"(ptr %v170, ptr %m0, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr %v170, i64 1
  %t4 = call i32 @"??$g@H@?$e1@UY@?1??c_6@@YAHXZ@@@QEBAHAEBUY@?1??c_6@@YAHXZ@H@Z"(ptr %t3, ptr %m1, i32 2)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v202 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$ad@H@@YAHU?$f2@H@@H@Z"(i8 %t0, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i8, ptr %m1, align 1
  %t4 = call i32 @"??$ad@D@@YAHU?$f1@H@@D@Z"(i8 %t3, i8 99)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  store i32 1, ptr %m2, align 4
  %t7 = call i32 @"??$ae@H@@YAHAEBHHPEAU?$f2@H@@@Z"(ptr %m2, i32 2, ptr %v202)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v204 = alloca i32, align 4
  store i32 0, ptr %v204, align 4
  %t0 = load i32, ptr %v204, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v204, align 4
  %t4 = load i32, ptr %v204, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v204, align 4
  %t8 = load i32, ptr %v204, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v204, align 4
  %t12 = load i32, ptr %v204, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v204, align 4
  %t16 = load i32, ptr %v204, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v204, align 4
  %t20 = load i32, ptr %v204, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v204, align 4
  %t24 = load i32, ptr %v204, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v204, align 4
  %t28 = load i32, ptr %v204, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v204, align 4
  %t32 = load i32, ptr %v204, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$c@JH@?$dv@Ua1@@@@SAHAEAUa1@@PEAJ$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v206 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  store ptr %a2, ptr %v206, align 8
  ret i32 2
}

$"??$c@JH@?$dv@Ua1@@@@SAHAEAUa1@@PEAJ$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@J$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAJ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  ret i32 1
}

$"??$c@J$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@_JH@?$dx@Ua1@@@@SAHAEAUa1@@PEA_J$$QEAH@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v206 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v206, align 8
  ret i32 2
}

$"??$c@_JH@?$dx@Ua1@@@@SAHAEAUa1@@PEA_J$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@H$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  store ptr %a1, ptr %v18, align 8
  ret i32 1
}

$"??$c@H$$V@?$al@Ua1@@@@SAHAEAUa1@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@de@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  ret i32 2
}

$"??$f@H@de@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@bs@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v68, align 1
  ret i32 1
}

$"??$f@D@bs@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@de@@QEAAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v87, align 4
  store i32 %a1, ptr %v88, align 4
  ret i32 2
}

$"??$h@H@de@@QEAAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@D@bs@@QEAAHDH@Z"(ptr %this, i8 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca i8, align 1
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v74, align 1
  store i32 %a1, ptr %v75, align 4
  ret i32 1
}

$"??$h@D@bs@@QEAAHDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ff@HH@@YAH$$QEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v206 = alloca ptr, align 8
  %v207 = alloca ptr, align 8
  store ptr %a0, ptr %v206, align 8
  store ptr %a1, ptr %v207, align 8
  ret i32 2
}

$"??$ff@HH@@YAH$$QEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ff@H@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v206 = alloca ptr, align 8
  store ptr %a0, ptr %v206, align 8
  ret i32 1
}

$"??$ff@H@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fg@HH@@YAHH$$QEAH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v110 = alloca i32, align 4
  %v206 = alloca ptr, align 8
  store i32 %a0, ptr %v110, align 4
  store ptr %a1, ptr %v206, align 8
  ret i32 2
}

$"??$fg@HH@@YAHH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fg@H$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v104 = alloca i32, align 4
  store i32 %a0, ptr %v104, align 4
  ret i32 1
}

$"??$fg@H$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@?$e2@J@@SAHAEBJH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  ret i32 2
}

$"??$f@H@?$e2@J@@SAHAEBJH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D@?$e1@J@@SAHAEBJD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v120 = alloca ptr, align 8
  %v121 = alloca i8, align 1
  store ptr %a0, ptr %v120, align 8
  store i8 %a1, ptr %v121, align 1
  ret i32 1
}

$"??$f@D@?$e1@J@@SAHAEBJD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$e2@J@@QEBAHAEBJH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %v148 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v147, align 8
  store i32 %a1, ptr %v148, align 4
  ret i32 2
}

$"??$g@H@?$e2@J@@QEBAHAEBJH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@?$e1@J@@QEBAHAEBJD@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v125, align 8
  store i8 %a1, ptr %v126, align 1
  ret i32 1
}

$"??$g@D@?$e1@J@@QEBAHAEBJD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@$$CBD@?$e1@J@@QEAAHJPEBD@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v130 = alloca i32, align 4
  %v131 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v130, align 4
  store ptr %a1, ptr %v131, align 8
  ret i32 1
}

$"??$h@$$CBD@?$e1@J@@QEAAHJPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@?$e2@J@@QEAAHJH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v152 = alloca i32, align 4
  %v153 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v152, align 4
  store i32 %a1, ptr %v153, align 4
  ret i32 2
}

$"??$h@H@?$e2@J@@QEAAHJH@Z" = comdat any

define internal i32 @"??$g@H@?$e1@UX@?1??c_6@@YAHXZ@@@QEBAHAEBUX@?1??c_6@@YAHXZ@H@Z"(ptr %this, ptr %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v125, align 8
  store i32 %a1, ptr %v126, align 4
  ret i32 1
}

define internal i32 @"??$g@H@?$e1@UY@?1??c_6@@YAHXZ@@@QEBAHAEBUY@?1??c_6@@YAHXZ@H@Z"(ptr %this, ptr %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v125, align 8
  store i32 %a1, ptr %v126, align 4
  ret i32 1
}

define linkonce_odr dso_local i32 @"??$ad@H@@YAHU?$f2@H@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v191 = alloca [1 x i8], align 1
  %v192 = alloca i32, align 4
  store i8 %a0, ptr %v191, align 1
  store i32 %a1, ptr %v192, align 4
  ret i32 2
}

$"??$ad@H@@YAHU?$f2@H@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ad@D@@YAHU?$f1@H@@D@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v176 = alloca [1 x i8], align 1
  %v177 = alloca i8, align 1
  store i8 %a0, ptr %v176, align 1
  store i8 %a1, ptr %v177, align 1
  ret i32 1
}

$"??$ad@D@@YAHU?$f1@H@@D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ae@H@@YAHAEBHHPEAU?$f2@H@@@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v196 = alloca ptr, align 8
  %v197 = alloca i32, align 4
  %v198 = alloca ptr, align 8
  store ptr %a0, ptr %v196, align 8
  store i32 %a1, ptr %v197, align 4
  store ptr %a2, ptr %v198, align 8
  ret i32 2
}

$"??$ae@H@@YAHAEBHHPEAU?$f2@H@@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

