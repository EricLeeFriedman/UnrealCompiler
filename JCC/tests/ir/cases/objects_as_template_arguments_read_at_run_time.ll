target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [12 x i8], align 4
  %t0 = call i32 @"??$first@$2U?$Arr@H$02@@3H03@04@05@@@@@YAHXZ"()
  %t1 = call i64 @"??$both@$2UPair@@H02_J0CI@@@@YA_JXZ"()
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  %t5 = call ptr @"??$address@$2U?$Arr@H$02@@3H03@04@05@@@@@YAPEBHXZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t4, %t7
  %t9 = call ptr @"??$address@$2U?$Arr@H$02@@3H03@04@05@@@@@YAPEBHXZ"()
  %t10 = call ptr @"??$address@$2U?$Arr@H$02@@3H03@04@05@@@@@YAPEBHXZ"()
  %t11 = icmp eq ptr %t9, %t10
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 100000, %L1 ], [ 0, %L2 ]
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$first@$2U?$Arr@H$02@@3H03@04@05@@@@@YAHXZ"() comdat {
L0:
  %t0 = call ptr @"??A?$Arr@H$02@@QEBAAEBHI@Z"(ptr @.str.0, i32 0)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??A?$Arr@H$02@@QEBAAEBHI@Z"(ptr @.str.1, i32 2)
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$first@$2U?$Arr@H$02@@3H03@04@05@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$both@$2UPair@@H02_J0CI@@@@YA_JXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.2, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.3, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = sext i32 %t0 to i64
  %t4 = add nsw i64 %t3, %t2
  ret i64 %t4
}

$"??$both@$2UPair@@H02_J0CI@@@@YA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"??$address@$2U?$Arr@H$02@@3H03@04@05@@@@@YAPEBHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @.str.4, i64 %t1
  ret ptr %t2
}

$"??$address@$2U?$Arr@H$02@@3H03@04@05@@@@@YAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$02@@QEBAAEBHI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@H$02@@QEBAAEBHI@Z" = comdat any

@.str.0 = private unnamed_addr constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@.str.1 = private unnamed_addr constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@.str.2 = private unnamed_addr constant [16 x i8] c"\03\00\00\00\00\00\00\00(\00\00\00\00\00\00\00", align 8

@.str.3 = private unnamed_addr constant [16 x i8] c"\03\00\00\00\00\00\00\00(\00\00\00\00\00\00\00", align 8

@.str.4 = private unnamed_addr constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

