target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store i32 1, ptr %v68, align 4
  %t0 = call i32 @"?go@?$Hold@J$1??$s@HJ@C@@SAHJ@Z@@SAHXZ"()
  store i32 %t0, ptr %v69, align 4
  %t1 = load i32, ptr %v69, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 @"??$given@PEAJ$1??$f@HJ@@YAHPEAJ@Z@@YAHPEAJ@Z"(ptr %v68)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v69, align 4
  %t5 = load i32, ptr %v69, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = call i32 @"??$given@H$1??$f@H@@YAHH@Z@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v69, align 4
  %t9 = load i32, ptr %v69, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = call i32 @"??$any@$MP6AHH@Z1??$f@H@@YAHH@Z@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$typed@P6AHH@Z$1??$f@H@@YAHH@Z@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v69, align 4
  %t15 = load i32, ptr %v69, align 4
  %t16 = mul nsw i32 %t15, 3
  %t17 = call i32 @"??$member@$1??$m@HJ@A@@QEAAHPEAJ@Z@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"?go@?$Hold@J$1??$s@HJ@C@@SAHJ@Z@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$s@HJ@C@@SAHJ@Z"(i32 1)
  %t1 = add nsw i32 %t0, 23
  ret i32 %t1
}

$"?go@?$Hold@J$1??$s@HJ@C@@SAHJ@Z@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@PEAJ$1??$f@HJ@@YAHPEAJ@Z@@YAHPEAJ@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"??$f@HJ@@YAHPEAJ@Z"(ptr %t0)
  ret i32 %t1
}

$"??$given@PEAJ$1??$f@HJ@@YAHPEAJ@Z@@YAHPEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$given@H$1??$f@H@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = call i32 @"??$f@H@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$given@H$1??$f@H@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any@$MP6AHH@Z1??$f@H@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 40
  ret i32 %t1
}

$"??$any@$MP6AHH@Z1??$f@H@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$typed@P6AHH@Z$1??$f@H@@YAHH@Z@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$typed@P6AHH@Z$1??$f@H@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@$1??$m@HJ@A@@QEAAHPEAJ@Z@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca i32, align 4
  store i32 0, ptr %v66, align 4
  %t0 = call i32 @"??$m@HJ@A@@QEAAHPEAJ@Z"(ptr %m0, ptr %v66)
  ret i32 %t0
}

$"??$member@$1??$m@HJ@A@@QEAAHPEAJ@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$s@HJ@C@@SAHJ@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret i32 12
}

$"??$s@HJ@C@@SAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HJ@@YAHPEAJ@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 2
}

$"??$f@HJ@@YAHPEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 1
}

$"??$f@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HJ@A@@QEAAHPEAJ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 7
}

$"??$m@HJ@A@@QEAAHPEAJ@Z" = comdat any

