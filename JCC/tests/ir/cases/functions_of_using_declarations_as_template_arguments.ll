target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Hold@F$1?s@C1@@SAHF@Z@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"()
  %t1 = call i32 @"?go@?$Hold@D$1?s@C3@@SAHD@Z@@SAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ff@$1?o@C1@@SAHH@Z@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr @"?s@C1@@SAHF@Z", ptr %v46, align 8
  store ptr @"?s@C3@@SAHD@Z", ptr %v48, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = trunc i32 1 to i16
  %t2 = call i32 %t0(i16 %t1)
  %t3 = load ptr, ptr %v48, align 8
  %t4 = trunc i32 1 to i8
  %t5 = call i32 %t3(i8 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tt@UC2@@@@YAHXZ"()
  %t1 = call i32 @"??$tt@UC3@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$tt@UC1@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?g@n@@YAHH@Z"(i32 %a0) {
L0:
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v54, align 4
  ret i32 1
}

define dso_local i32 @"?g@n@@YAHD@Z"(i8 %a0) {
L0:
  %v56 = alloca i8, align 1
  store i8 %a0, ptr %v56, align 1
  ret i32 2
}

define dso_local i32 @"?g@w@@YAHF@Z"(i16 %a0) {
L0:
  %v60 = alloca i16, align 2
  store i16 %a0, ptr %v60, align 2
  ret i32 3
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Hold@H$1?g@n@@YAHH@Z@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?go@?$Hold@D$1?g@n@@YAHD@Z@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?go@?$Hold@F$1?g@w@@YAHF@Z@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHXZ"()
  %t1 = call i32 @"?a2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?a4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?a5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?a6@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 6
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?a7@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?a8@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?s@C1@@SAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 23
  ret i32 %t1
}

$"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@F$1?s@C1@@SAHF@Z@@SAHXZ"() comdat {
L0:
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"?s@C1@@SAHF@Z"(i16 %t0)
  %t2 = add nsw i32 %t1, 23
  ret i32 %t2
}

$"?go@?$Hold@F$1?s@C1@@SAHF@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?s@C1@@SAHH@Z"(i32 2)
  ret i32 %t0
}

$"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@D$1?s@C3@@SAHD@Z@@SAHXZ"() comdat {
L0:
  %t0 = trunc i32 1 to i8
  %t1 = call i32 @"?s@C3@@SAHD@Z"(i8 %t0)
  %t2 = add nsw i32 %t1, 23
  ret i32 %t2
}

$"?go@?$Hold@D$1?s@C3@@SAHD@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ff@$1?o@C1@@SAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?o@C1@@SAHH@Z"(i32 2)
  ret i32 %t0
}

$"??$ff@$1?o@C1@@SAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@C1@@SAHF@Z"(i16 %a0) comdat {
L0:
  %v13 = alloca i16, align 2
  store i16 %a0, ptr %v13, align 2
  ret i32 13
}

$"?s@C1@@SAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C3@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v26 = alloca i8, align 1
  store i8 %a0, ptr %v26, align 1
  ret i32 1
}

$"?s@C3@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tt@UC2@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ"()
  %t1 = call i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$tt@UC2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tt@UC3@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ"()
  %t1 = call i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$tt@UC3@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tt@UC1@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?go@?$Hold@H$1?s@C1@@SAHH@Z@@SAHXZ"()
  %t1 = call i32 @"??$ff@$1?s@C1@@SAHH@Z@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$tt@UC1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@H$1?g@n@@YAHH@Z@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"?g@n@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 23
  ret i32 %t1
}

$"?go@?$Hold@H$1?g@n@@YAHH@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@D$1?g@n@@YAHD@Z@@SAHXZ"() comdat {
L0:
  %t0 = trunc i32 1 to i8
  %t1 = call i32 @"?g@n@@YAHD@Z"(i8 %t0)
  %t2 = add nsw i32 %t1, 23
  ret i32 %t2
}

$"?go@?$Hold@D$1?g@n@@YAHD@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Hold@F$1?g@w@@YAHF@Z@@SAHXZ"() comdat {
L0:
  %t0 = trunc i32 1 to i16
  %t1 = call i32 @"?g@w@@YAHF@Z"(i16 %t0)
  %t2 = add nsw i32 %t1, 23
  ret i32 %t2
}

$"?go@?$Hold@F$1?g@w@@YAHF@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@C1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  ret i32 14
}

$"?s@C1@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?o@C1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  ret i32 5
}

$"?o@C1@@SAHH@Z" = comdat any

