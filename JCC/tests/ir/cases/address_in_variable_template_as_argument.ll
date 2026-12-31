target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?om@@3UObj@@A" = dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?arr@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

define dso_local i32 @"?names@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pn@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ"()
  %t1 = call i32 @"??$pn@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$pn@$2U?$ptr_t@H@@PEBH56E?om@@3UObj@@Abeta@@@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$pn@$2U?$ptr_t@H@@PEBH5CE?arr@@3PAHA00@@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ"()
  %t1 = call i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@alpha@@@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$pn@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ"() comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr @.str.0, ptr %v82, align 8
  store i32 0, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v83, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v82, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v82, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 1000003
  store i32 %t10, ptr %v83, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v83, align 4
  ret i32 %t11
}

$"??$pn@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pn@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"() comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr @.str.1, ptr %v82, align 8
  store i32 0, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v83, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v82, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v82, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 1000003
  store i32 %t10, ptr %v83, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v83, align 4
  ret i32 %t11
}

$"??$pn@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pn@$2U?$ptr_t@H@@PEBH56E?om@@3UObj@@Abeta@@@@@@YAHXZ"() comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr @.str.2, ptr %v82, align 8
  store i32 0, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v83, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v82, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v82, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 1000003
  store i32 %t10, ptr %v83, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v83, align 4
  ret i32 %t11
}

$"??$pn@$2U?$ptr_t@H@@PEBH56E?om@@3UObj@@Abeta@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pn@$2U?$ptr_t@H@@PEBH5CE?arr@@3PAHA00@@@@@YAHXZ"() comdat {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  store ptr @.str.3, ptr %v82, align 8
  store i32 0, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v83, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v82, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v82, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 1000003
  store i32 %t10, ptr %v83, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v83, align 4
  ret i32 %t11
}

$"??$pn@$2U?$ptr_t@H@@PEBH5CE?arr@@3PAHA00@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$k@$MPEBH661??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@beta@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@alpha@@@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$k@$2U?$ptr_t@H@@PEBH566E??$fake@UObj@@@@3T?$stor@UObj@@@@Bvalue@@alpha@@@@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [32 x i8] c"int pn() [P = &fake.value.beta]\00", align 1

@.str.1 = private unnamed_addr constant [44 x i8] c"int pn() [P = ptr_t<int>{&fake.value.beta}]\00", align 1

@.str.2 = private unnamed_addr constant [36 x i8] c"int pn() [P = ptr_t<int>{&om.beta}]\00", align 1

@.str.3 = private unnamed_addr constant [35 x i8] c"int pn() [P = ptr_t<int>{&arr[1]}]\00", align 1

