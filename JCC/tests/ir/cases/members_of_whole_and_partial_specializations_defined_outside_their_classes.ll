target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?w@?$V@H@@2HA" = dso_local global [4 x i8] c"\05\00\00\00", align 4

define dso_local i32 @"?f@Plain@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i16 7 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i16 8 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i16 @"??B?$C@H@@QEAAFXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  %t3 = trunc i32 %t2 to i16
  ret i16 %t3
}

define dso_local i32 @"?both@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$w@H@?$V@H@@2HA", align 4
  %t1 = load i32, ptr @"??$w@D@?$V@H@@2HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"??$w@PEAH@?$V@H@@2HA", align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"??$w@PEAD@?$V@H@@2HA", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"??$w@PEAH@?$V@D@@2HA", align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?primary@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@Plain@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?later@?$C@D@@SAHH@Z"(i32 3)
  %t2 = call i32 @"?f@?$C@D@@QEAAHH@Z"(ptr %m1, i32 %t1)
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?partial@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"??$w@F@?$C@PEAD@@2HA", align 4
  %t1 = load i32, ptr @"??$w@PEAF@?$C@PEAD@@2HA", align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i32 1 to i16
  %t5 = call i32 @"?g@?$M@F$06@?$C@PEAD@@QEBAHF@Z"(ptr %m0, i16 %t4)
  %t6 = mul nsw i32 %t5, 5
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"?g@?$M@PEAF$03@?$C@PEAD@@QEBAHPEAF@Z"(ptr %m1, ptr null)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?later@?$C@PEAD@@SAHH@Z"(i32 3)
  %t12 = call i32 @"?f@?$C@PEAD@@QEAAHH@Z"(ptr %m2, i32 %t11)
  %t13 = mul nsw i32 %t12, 11
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define dso_local i32 @"?whole@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v151 = alloca [4 x i8], align 4
  %v152 = alloca i16, align 2
  store i32 4, ptr %v151, align 4
  %t0 = call i16 @"??B?$C@H@@QEAAFXZ"(ptr %v151)
  store i16 %t0, ptr %v152, align 2
  %t1 = load i32, ptr @"??$w@D@?$C@H@@2HA", align 4
  %t2 = load i32, ptr @"??$w@PEAF@?$C@H@@2HA", align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i16, ptr %v152, align 2
  %t6 = call i32 @"??$t@F@?$M@D@?$C@H@@SAHF@Z"(i16 %t5)
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t4, %t7
  %t9 = trunc i32 1 to i16
  %t10 = call i32 @"?g@?$M@F@?$C@H@@QEBAHF@Z"(ptr %m0, i16 %t9)
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i16, ptr %v152, align 2
  %t14 = sext i16 %t13 to i32
  %t15 = mul nsw i32 %t14, 11
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?primary@@YAHXZ"()
  %t1 = call i32 @"?partial@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?whole@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?both@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?later@?$C@D@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 %t0, 6
  ret i32 %t1
}

$"?later@?$C@D@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$C@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = sext i16 7 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v46, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@?$C@D@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$M@F$06@?$C@PEAD@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v81, align 2
  %t0 = mul nsw i32 7, 10
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?g@?$M@F$06@?$C@PEAD@@QEBAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$M@PEAF$03@?$C@PEAD@@QEBAHPEAF@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = mul nsw i32 3, 100
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"?g@?$M@PEAF$03@?$C@PEAD@@QEBAHPEAF@Z" = comdat any

define linkonce_odr dso_local i32 @"?later@?$C@PEAD@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?later@?$C@PEAD@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$C@PEAD@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  ret i32 %t0
}

$"?f@?$C@PEAD@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@F@?$M@D@?$C@H@@SAHF@Z"(i16 %a0) comdat {
L0:
  %v116 = alloca i16, align 2
  store i16 %a0, ptr %v116, align 2
  %t0 = mul nsw i32 2, 100
  %t1 = mul nsw i32 3, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 5
  ret i32 %t3
}

$"??$t@F@?$M@D@?$C@H@@SAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$M@F@?$C@H@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v120, align 2
  %t0 = mul nsw i32 3, 1000
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"?g@?$M@F@?$C@H@@QEBAHF@Z" = comdat any

$"??$w@H@?$V@H@@2HA" = comdat any

@"??$w@H@?$V@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"??$w@D@?$V@H@@2HA" = comdat any

@"??$w@D@?$V@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

$"??$w@PEAH@?$V@H@@2HA" = comdat any

@"??$w@PEAH@?$V@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

$"??$w@PEAD@?$V@H@@2HA" = comdat any

@"??$w@PEAD@?$V@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$w@PEAH@?$V@D@@2HA" = comdat any

@"??$w@PEAH@?$V@D@@2HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$w@F@?$C@PEAD@@2HA" = comdat any

@"??$w@F@?$C@PEAD@@2HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$w@PEAF@?$C@PEAD@@2HA" = comdat any

@"??$w@PEAF@?$C@PEAD@@2HA" = linkonce_odr dso_local global [4 x i8] c"\08\04\00\00", comdat, align 4

$"??$w@D@?$C@H@@2HA" = comdat any

@"??$w@D@?$C@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$w@PEAF@?$C@H@@2HA" = comdat any

@"??$w@PEAF@?$C@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\0F\00\00\00", comdat, align 4

