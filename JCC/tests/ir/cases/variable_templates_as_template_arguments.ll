target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"??$vt@D@c4@@3HA" = dso_local global [4 x i8] c"\05\00\00\00", align 4

define dso_local i32 @"?run@c0@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  %t0 = call i32 @"??$r@$1??$vt@H@c0@@3HA@c0@@YAHXZ"()
  store i32 %t0, ptr %v19, align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"??$vt@H@c0@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %t0 = call i32 @"??$r@$1??$vt@H@c1@@3HA@c1@@YAHXZ"()
  store i32 %t0, ptr %v28, align 4
  %t1 = load i32, ptr %v28, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr @"??$vt@H@c1@@3HA", align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$1??$sq@$02@c2@@3HB@c2@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$1??$vt@D@N@c3@@3HA@c3@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$1??$vt@D@c4@@3HA@c4@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$r@$1??$vt@H@c4@@3HA@c4@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$1??$vt@PEAH@c5@@3HA@c5@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@c6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$q@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c7@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  %t0 = call i32 @"??$r@$61??$vs@H@c7@@3US@1@Ab@@@c7@@YAHXZ"()
  store i32 %t0, ptr %v95, align 4
  %t1 = load i32, ptr %v95, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"??$q@$61??$vs@H@c7@@3US@1@Aa@@@c7@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = getelementptr inbounds i8, ptr @"??$vs@H@c7@@3US@0@A", i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@c8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$r@$C1??$va@H@c8@@3PAHA00@@c8@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@c9@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$r@$1??$vt@H@c9@@3HA@c9@@YAAEAHXZ"()
  store i32 5, ptr %t0, align 4
  %t1 = call ptr @"??$r@$1??$vt@D@c9@@3HA@c9@@YAAEAHXZ"()
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"??$vt@H@c9@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr @"??$vt@D@c9@@3HA", align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = call ptr @"??$r@$1??$vt@H@c9@@3HA@c9@@YAAEAHXZ"()
  %t7 = icmp eq ptr %t6, @"??$vt@H@c9@@3HA"
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v117 = alloca i32, align 4
  store i32 0, ptr %v117, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@c0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v117, align 4
  %t4 = load i32, ptr %v117, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"?run@c1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v117, align 4
  %t8 = load i32, ptr %v117, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?run@c2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v117, align 4
  %t12 = load i32, ptr %v117, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?run@c3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v117, align 4
  %t16 = load i32, ptr %v117, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"?run@c4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v117, align 4
  %t20 = load i32, ptr %v117, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?run@c5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v117, align 4
  %t24 = load i32, ptr %v117, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"?run@c6@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v117, align 4
  %t28 = load i32, ptr %v117, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = call i32 @"?run@c7@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v117, align 4
  %t32 = load i32, ptr %v117, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = call i32 @"?run@c8@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v117, align 4
  %t36 = load i32, ptr %v117, align 4
  %t37 = mul nsw i32 %t36, 31
  %t38 = call i32 @"?run@c9@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v117, align 4
  %t40 = load i32, ptr %v117, align 4
  ret i32 %t40
}

define linkonce_odr dso_local i32 @"??$r@$1??$vt@H@c0@@3HA@c0@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@H@c0@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"??$vt@H@c0@@3HA", align 4
  %t2 = load i32, ptr @"??$vt@H@c0@@3HA", align 4
  ret i32 %t2
}

$"??$r@$1??$vt@H@c0@@3HA@c0@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vt@H@c1@@3HA@c1@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@H@c1@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"??$vt@H@c1@@3HA", align 4
  %t2 = load i32, ptr @"??$vt@H@c1@@3HA", align 4
  ret i32 %t2
}

$"??$r@$1??$vt@H@c1@@3HA@c1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$sq@$02@c2@@3HB@c2@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$sq@$02@c2@@3HB", align 4
  ret i32 %t0
}

$"??$r@$1??$sq@$02@c2@@3HB@c2@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vt@D@N@c3@@3HA@c3@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@D@N@c3@@3HA", align 4
  ret i32 %t0
}

$"??$r@$1??$vt@D@N@c3@@3HA@c3@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vt@D@c4@@3HA@c4@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@D@c4@@3HA", align 4
  ret i32 %t0
}

$"??$r@$1??$vt@D@c4@@3HA@c4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vt@H@c4@@3HA@c4@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@H@c4@@3HA", align 4
  ret i32 %t0
}

$"??$r@$1??$vt@H@c4@@3HA@c4@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vt@PEAH@c5@@3HA@c5@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vt@PEAH@c5@@3HA", align 4
  ret i32 %t0
}

$"??$r@$1??$vt@PEAH@c5@@3HA@c5@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"??$vs@H@c6@@3US@0@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vs@H@c6@@3US@0@A", align 4
  ret i32 %t0
}

$"??$q@$1??$vs@H@c6@@3US@1@A@c6@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$61??$vs@H@c7@@3US@1@Ab@@@c7@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"??$vs@H@c7@@3US@0@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"??$r@$61??$vs@H@c7@@3US@1@Ab@@@c7@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$61??$vs@H@c7@@3US@1@Aa@@@c7@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??$vs@H@c7@@3US@0@A", align 4
  ret i32 %t0
}

$"??$q@$61??$vs@H@c7@@3US@1@Aa@@@c7@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$C1??$va@H@c8@@3PAHA00@@c8@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"??$va@H@c8@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$C1??$va@H@c8@@3PAHA00@@c8@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$r@$1??$vt@H@c9@@3HA@c9@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"??$vt@H@c9@@3HA"
}

$"??$r@$1??$vt@H@c9@@3HA@c9@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$r@$1??$vt@D@c9@@3HA@c9@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"??$vt@D@c9@@3HA"
}

$"??$r@$1??$vt@D@c9@@3HA@c9@@YAAEAHXZ" = comdat any

$"??$vt@H@c0@@3HA" = comdat any

@"??$vt@H@c0@@3HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"??$vt@H@c1@@3HA" = comdat any

@"??$vt@H@c1@@3HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"??$vs@H@c7@@3US@0@A" = comdat any

@"??$vs@H@c7@@3US@0@A" = linkonce_odr dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

$"??$vt@H@c9@@3HA" = comdat any

@"??$vt@H@c9@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$vt@D@c9@@3HA" = comdat any

@"??$vt@D@c9@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$tv@N@@3HA" = comdat any

@"??$tv@N@@3HA" = weak_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$sq@$02@c2@@3HB" = comdat any

@"??$sq@$02@c2@@3HB" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

$"??$vt@D@N@c3@@3HA" = comdat any

@"??$vt@D@N@c3@@3HA" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$vt@H@c4@@3HA" = comdat any

@"??$vt@H@c4@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"??$vt@PEAH@c5@@3HA" = comdat any

@"??$vt@PEAH@c5@@3HA" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

$"??$vs@H@c6@@3US@0@A" = comdat any

@"??$vs@H@c6@@3US@0@A" = linkonce_odr dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

$"??$va@H@c8@@3PAHA" = comdat any

@"??$va@H@c8@@3PAHA" = linkonce_odr dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", comdat, align 4

