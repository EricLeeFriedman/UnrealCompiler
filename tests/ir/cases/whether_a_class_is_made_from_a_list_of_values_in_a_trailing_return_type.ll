target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca i32, align 4
  %t0 = call ptr @"??0B@@QEAA@PEBD@Z"(ptr %v76, ptr @.str.0)
  store i32 0, ptr %v77, align 4
  br i1 true, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v77, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v77, align 4
  br label %L2
L2:
  br i1 false, label %L3, label %L4
L3:
  %t3 = load i32, ptr %v77, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v77, align 4
  br label %L4
L4:
  store i32 3, ptr %m0, align 4
  %t5 = call zeroext i1 @"??$can_instantiate@UA@@H@@YA_N$$QEAH@Z"(ptr %m0)
  br i1 %t5, label %L5, label %L6
L5:
  %t6 = load i32, ptr %v77, align 4
  %t7 = add nsw i32 %t6, 4
  store i32 %t7, ptr %v77, align 4
  br label %L6
L6:
  %t8 = call ptr @"??0B@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.1)
  %t9 = call zeroext i1 @"??$can_instantiate@UA@@UB@@@@YA_N$$QEAUB@@@Z"(ptr %m1)
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = load i32, ptr %v77, align 4
  %t11 = add nsw i32 %t10, 8
  store i32 %t11, ptr %v77, align 4
  br label %L8
L8:
  %t12 = call zeroext i1 @"??$can_instantiate@UB@@AEAY01$$CBD@@YA_NAEAY01$$CBD@Z"(ptr @.str.2)
  br i1 %t12, label %L9, label %L10
L9:
  %t13 = load i32, ptr %v77, align 4
  %t14 = add nsw i32 %t13, 16
  store i32 %t14, ptr %v77, align 4
  br label %L10
L10:
  store ptr %v76, ptr %m2, align 8
  %t15 = call ptr @"??0A@@QEAA@H@Z"(ptr %m3, i32 1)
  %t16 = call zeroext i1 @"??$can_instantiate@UC@@UA@@PEAUB@@@@YA_N$$QEAUA@@$$QEAPEAUB@@@Z"(ptr %m3, ptr %m2)
  br i1 %t16, label %L11, label %L12
L11:
  %t17 = load i32, ptr %v77, align 4
  %t18 = add nsw i32 %t17, 32
  store i32 %t18, ptr %v77, align 4
  br label %L12
L12:
  %t19 = call ptr @"??0A@@QEAA@H@Z"(ptr %m4, i32 1)
  store ptr %v76, ptr %m5, align 8
  %t20 = call zeroext i1 @"??$can_instantiate@UC@@PEAUB@@UA@@@@YA_N$$QEAPEAUB@@$$QEAUA@@@Z"(ptr %m5, ptr %m4)
  br i1 %t20, label %L13, label %L14
L13:
  %t21 = load i32, ptr %v77, align 4
  %t22 = add nsw i32 %t21, 64
  store i32 %t22, ptr %v77, align 4
  br label %L14
L14:
  %t23 = load i32, ptr %v77, align 4
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$can_instantiate@UA@@H@@YA_N$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  ret i1 true
}

$"??$can_instantiate@UA@@H@@YA_N$$QEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$can_instantiate@UA@@UB@@@@YA_N$$QEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  ret i1 false
}

$"??$can_instantiate@UA@@UB@@@@YA_N$$QEAUB@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$can_instantiate@UB@@AEAY01$$CBD@@YA_NAEAY01$$CBD@Z"(ptr %a0) comdat {
L0:
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  ret i1 true
}

$"??$can_instantiate@UB@@AEAY01$$CBD@@YA_NAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v64, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$can_instantiate@UC@@UA@@PEAUB@@@@YA_N$$QEAUA@@$$QEAPEAUB@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  ret i1 true
}

$"??$can_instantiate@UC@@UA@@PEAUB@@@@YA_N$$QEAUA@@$$QEAPEAUB@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$can_instantiate@UC@@PEAUB@@UA@@@@YA_N$$QEAPEAUB@@$$QEAUA@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  ret i1 false
}

$"??$can_instantiate@UC@@PEAUB@@UA@@@@YA_N$$QEAPEAUB@@$$QEAUA@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"s\00", align 1

