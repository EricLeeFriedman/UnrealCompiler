target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@@3US@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\03\00\00\00", align 4

@"?u@@3US@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\03\00\00\00", align 4

@"?other@@3AEBUS@@EB" = dso_local constant ptr @"?u@@3US@@B", align 8

@"?v@@3UView@@B" = internal constant <{ ptr, ptr }> <{ ptr @"?t@@3US@@B", ptr getelementptr inbounds (i8, ptr @"?t@@3US@@B", i64 12) }>, align 8

@"?w@@3UView@@B" = internal constant <{ ptr, ptr }> <{ ptr @"?u@@3US@@B", ptr getelementptr inbounds (i8, ptr @"?u@@3US@@B", i64 12) }>, align 8

@"?copy@@3US@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"??$place@$C61?t@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t1 = call ptr @"??$place@$C61?u@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = call ptr @"??$place@$C61?t@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t4 = call ptr @"??$place@$C61?t@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t5 = icmp ne ptr %t3, %t4
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t7 = call ptr @"??$place@$C61?u@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t8 = call ptr @"??$place@$C61?u@@3US@@Ba@@0A@@@@YAPEBXXZ"()
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = call ptr @"??$place@$C61?t@@3US@@Ba@@00@@@YAPEBXXZ"()
  %t11 = call ptr @"??$place@$C61?u@@3US@@Ba@@00@@@YAPEBXXZ"()
  %t12 = icmp eq ptr %t10, %t11
  br label %L6
L6:
  %t13 = phi i1 [ true, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t14 = call ptr @"?of_pointer@@YAPEBHPEBUS@@@Z"(ptr @"?u@@3US@@B")
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr @"?w@@3UView@@B", i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = sub nsw i32 0, 1
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t15, %t22
  ret i32 %t23
}

define internal ptr @"??$place@$C61?t@@3US@@Ba@@0A@@@@YAPEBXXZ"() {
L0:
  ret ptr @"static.42.0"
}

define internal ptr @"??$place@$C61?u@@3US@@Ba@@0A@@@@YAPEBXXZ"() {
L0:
  ret ptr @"static.42.1"
}

define internal ptr @"??$place@$C61?t@@3US@@Ba@@00@@@YAPEBXXZ"() {
L0:
  ret ptr @"static.42.2"
}

define internal ptr @"??$place@$C61?u@@3US@@Ba@@00@@@YAPEBXXZ"() {
L0:
  ret ptr @"static.42.3"
}

define linkonce_odr dso_local ptr @"?of_pointer@@YAPEBHPEBUS@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?of_pointer@@YAPEBHPEBUS@@@Z" = comdat any

@"static.42.0" = internal global i32 0, align 4

@"static.42.1" = internal global i32 0, align 4

@"static.42.2" = internal global i32 0, align 4

@"static.42.3" = internal global i32 0, align 4

