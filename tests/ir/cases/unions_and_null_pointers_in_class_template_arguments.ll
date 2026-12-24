target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$u@$7TV@@i@0A@@@@YAHXZ"()
  %t1 = call i32 @"??$u@$7TV@@i@0A@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$u@$7TV@@i@02@@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$y@$7TY@@s@0A@@@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"??$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$h@$2UH@@7TV@@i@01@H02@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 17
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 19
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$u@$7TV@@i@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$u@$7TV@@i@0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$u@$7TV@@i@0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$u@$7TV@@i@0A@@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr @.str.0, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$u@$7TV@@i@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$u@$7TV@@i@02@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$u@$7TV@@i@02@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$u@$7TV@@i@02@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$u@$7TV@@i@02@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr @.str.1, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$u@$7TV@@i@02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$y@$7TY@@s@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$y@$7TY@@s@0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$y@$7TY@@s@0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$y@$7TY@@s@0A@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$y@$7TY@@s@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @.str.2, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2UH@@7TV@@i@01@H02@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$h@$2UH@@7TV@@i@01@H02@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$h@$2UH@@7TV@@i@01@H02@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$h@$2UH@@7TV@@i@01@H02@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @.str.3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$h@$2UH@@7TV@@i@01@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @.str.4, i64 16
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp eq ptr %t5, null
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  %t9 = getelementptr inbounds i8, ptr @.str.5, i64 40
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 2
  %t14 = add nsw i32 %t8, %t13
  %t15 = load i32, ptr @.str.6, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

$"??$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1???$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr @.str.7, i64 16
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp eq ptr %t5, null
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  %t9 = getelementptr inbounds i8, ptr @.str.8, i64 40
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp eq ptr %t10, null
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 2
  %t14 = add nsw i32 %t8, %t13
  %t15 = load i32, ptr @.str.9, align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

$"??$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"\00\00\00\00", align 4

@.str.1 = private unnamed_addr constant [4 x i8] c"\03\00\00\00", align 4

@.str.2 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 4

@.str.3 = private unnamed_addr constant [8 x i8] c"\02\00\00\00\03\00\00\00", align 4

@.str.4 = private unnamed_addr constant [48 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@.str.5 = private unnamed_addr constant [48 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@.str.6 = private unnamed_addr constant [48 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@.str.7 = private unnamed_addr constant [48 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@.str.8 = private unnamed_addr constant [48 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@.str.9 = private unnamed_addr constant [48 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

$"?n@?1???$u@$7TV@@i@0A@@@@YAHXZ@4HA" = comdat any

@"?n@?1???$u@$7TV@@i@0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$u@$7TV@@i@02@@@YAHXZ@4HA" = comdat any

@"?n@?1???$u@$7TV@@i@02@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$y@$7TY@@s@0A@@@@YAHXZ@4HA" = comdat any

@"?n@?1???$y@$7TY@@s@0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ@4HA" = comdat any

@"?n@?1???$h@$2UH@@7TV@@i@0A@@H0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$h@$2UH@@7TV@@i@01@H02@@@YAHXZ@4HA" = comdat any

@"?n@?1???$h@$2UH@@7TV@@i@01@H02@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA" = comdat any

@"?n@?1???$q@$2UP@@H0A@NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1???$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA" = comdat any

@"?n@?1???$q@$2UP@@H00NBA@PEBD0A@_N0A@PEAH0A@P6AXXZ0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

