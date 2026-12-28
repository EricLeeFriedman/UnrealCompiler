target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local ptr @"?plain@@YAPEBDXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"?get@?$B@$2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %m0)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  store i32 0, ptr @"?h@@3IA", align 4
  %t0 = call ptr @"??$pretty@H@@YAPEBDXZ"()
  call void @"?add@@YAXPEBD@Z"(ptr %t0)
  %t1 = call ptr @"??$pretty@D@@YAPEBDXZ"()
  call void @"?add@@YAXPEBD@Z"(ptr %t1)
  %t2 = call ptr @"?plain@@YAPEBDXZ"()
  call void @"?add@@YAXPEBD@Z"(ptr %t2)
  %t3 = load i32, ptr @"?h@@3IA", align 4
  %t4 = urem i32 %t3, 1000000007
  %t5 = call i32 @"?local@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"?get@?$B@$2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"??__N2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@"
}

$"?get@?$B@$2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$pretty@H@@YAPEBDXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"?get@?$B@$2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %m0)
  ret ptr %t0
}

$"??$pretty@H@@YAPEBDXZ" = comdat any

define internal void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr @"?h@@3IA", align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v31, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v31, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr @"?h@@3IA", align 4
  br label %L1
L3:
  ret void
}

define linkonce_odr dso_local ptr @"??$pretty@D@@YAPEBDXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"?get@?$B@$2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %m0)
  ret ptr %t0
}

$"??$pretty@D@@YAPEBDXZ" = comdat any

define internal i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v29 = alloca [4 x i8], align 1
  %t0 = call ptr @"?get@?$B@$2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %m0)
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"?get@?$B@$2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"??__N2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@"
}

$"?get@?$B@$2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$B@$2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"??__N2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@"
}

$"?get@?$B@$2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$B@$2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"??__N2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@"
}

$"?get@?$B@$2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@@QEAAPEBDXZ" = comdat any

$"??__N2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@" = comdat any

@"??__N2U?$A@$05@@3D0HA@@0GM@@0GB@@0GJ@@0GO@@0A@@0A@@@@@" = linkonce_odr dso_local constant [7 x i8] c"plain\00\00", comdat, align 1

$"??__N2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@" = comdat any

@"??__N2U?$A@$0BP@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GJ@@0GO@@0HE@@0FN@@0A@@0A@@@@@" = linkonce_odr dso_local constant [32 x i8] c"const char *pretty() [T = int]\00\00", comdat, align 1

$"??__N2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@" = comdat any

@"??__N2U?$A@$0CA@@@3D0GD@@0GP@@0GO@@0HD@@0HE@@0CA@@0GD@@0GI@@0GB@@0HC@@0CA@@0CK@@0HA@@0HC@@0GF@@0HE@@0HE@@0HJ@@0CI@@0CJ@@0CA@@0FL@@0FE@@0CA@@0DN@@0CA@@0GD@@0GI@@0GB@@0HC@@0FN@@0A@@0A@@@@@" = linkonce_odr dso_local constant [33 x i8] c"const char *pretty() [T = char]\00\00", comdat, align 1

$"??__N2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@" = comdat any

@"??__N2U?$A@$02@@3D0GB@@0GC@@0A@@0A@@@@@" = linkonce_odr dso_local constant [4 x i8] c"ab\00\00", comdat, align 1

