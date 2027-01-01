target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?aci@Z@@2QBHB" = dso_local constant [2 x i32] [i32 1, i32 2], align 4

@"?ai@Z@@2PAHA" = dso_local global [2 x i32] zeroinitializer, align 4

@"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@" = dso_local global ptr null, align 8

@"?i@Z@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?u_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k0@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k1@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k2@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k3@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k4@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k5@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k6@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k7@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k8@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?u_9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k9@UZ@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v173 = alloca i32, align 4
  store i32 0, ptr %v173, align 4
  %t0 = load i32, ptr %v173, align 4
  %t1 = and i32 %t0, 2147483647
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$k0@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$a@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr %t0)
  ret i32 %t1
}

$"??$k0@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k1@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$a@HH$01@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z"(ptr @"?ai@Z@@2PAHA", ptr %t0)
  ret i32 %t1
}

$"??$k1@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k2@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$b@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr %t0)
  ret i32 %t1
}

$"??$k2@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k3@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$c@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr %t0)
  ret i32 %t1
}

$"??$k3@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k4@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$d@$$CBHP8Mem@@EAAHH@Z$01@F@@SAHAEAY01$$CBHPEAP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@")
  ret i32 %t0
}

$"??$k4@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k5@UZ@@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$k5@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k6@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$e@$$BY01HH@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z"(ptr @"?ai@Z@@2PAHA", ptr %t0)
  ret i32 %t1
}

$"??$k6@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k7@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$a@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr @"?m@Mem@@QEAAHH@Z")
  ret i32 %t0
}

$"??$k7@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k8@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$c@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr @"?m@Mem@@QEAAHH@Z")
  ret i32 %t0
}

$"??$k8@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k9@UZ@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pmf@Z@@2P8Mem@@EAAHH@ZEQ2@", align 8
  %t1 = call i32 @"??$f@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr @"?aci@Z@@2QBHB", ptr %t0)
  ret i32 %t1
}

$"??$k9@UZ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v50, align 8
  ret i32 2
}

$"??$a@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a@HH$01@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v48 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v50, align 8
  ret i32 2
}

$"??$a@HH$01@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v63 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  store ptr %a1, ptr %v65, align 8
  ret i32 2
}

$"??$b@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v80, align 8
  ret i32 2
}

$"??$c@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@$$CBHP8Mem@@EAAHH@Z$01@F@@SAHAEAY01$$CBHPEAP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  ret i32 2
}

$"??$d@$$CBHP8Mem@@EAAHH@Z$01@F@@SAHAEAY01$$CBHPEAP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@$$BY01HH@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v105 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  store ptr %a0, ptr %v105, align 8
  store ptr %a1, ptr %v107, align 8
  ret i32 2
}

$"??$e@$$BY01HH@F@@SAHAEAY01HP8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@Mem@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  ret i32 1
}

$"?m@Mem@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v120 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v120, align 8
  store ptr %a1, ptr %v122, align 8
  ret i32 2
}

$"??$f@$$CBHH$01@F@@SAHAEAY01$$CBHP8Mem@@EAAHH@Z@Z" = comdat any

